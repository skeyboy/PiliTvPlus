import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:pili_tv_cache/pili_tv_cache.dart';

import '../models/category_section.dart';
import '../models/category_subcategory.dart';
import '../models/comment_page.dart';
import '../models/danmaku_item.dart';
import '../models/feed_page.dart';
import '../models/feed_tab.dart';
import '../models/user_library.dart';
import '../models/video_card_model.dart';
import '../models/video_detail_model.dart';
import '../models/video_play_info.dart';
import '../repositories/pili_repository.dart'
    show PiliRepository, PiliRepositoryImpl;
import 'cache_mappers.dart';

/// Cache-aware decorator around the network [PiliRepository].
///
/// Implements the stale-while-revalidate contract:
///  1. A `watch*` stream immediately emits cached data (fast cold start).
///  2. It kicks off the network request in parallel.
///  3. When the response arrives it is written to SQLite (write-through), then
///     a merged page is emitted so the UI updates in place.
///
/// The plain Future methods are delegated unchanged; account-library data is
/// intentionally not cached (it is private, cursor-based and session-scoped).
@LazySingleton(as: PiliRepository)
class CachingPiliRepository implements PiliRepository {
  /// DI constructor: takes the concrete network implementation so injectable
  /// does not try to resolve the abstract type this class itself registers as.
  @injectable
  CachingPiliRepository(PiliRepositoryImpl network, this._store)
    : _network = network;

  /// Testing constructor: any [PiliRepository] can stand in as the network.
  CachingPiliRepository.forTesting(this._network, this._store);

  final PiliRepository _network;
  final CacheStore _store;

  // ------------------------------------------------------------------
  // Feed — stale-while-revalidate with per-bvid incremental upsert
  // ------------------------------------------------------------------

  @override
  Stream<FeedPage> watchFeed(FeedTab tab, {int page = 1, int pageSize = 20}) {
    final String key = CacheMappers.feedKey(tab);
    return _feedStream(
      key: key,
      page: page,
      fetch: () => _network.loadFeed(tab, page: page, pageSize: pageSize),
    );
  }

  @override
  Stream<FeedPage> watchCategoryFeed(
    int rid, {
    int page = 1,
    int pageSize = 20,
    int? subRid,
  }) {
    final String key = CacheMappers.categoryKey(rid, subRid);
    return _feedStream(
      key: key,
      page: page,
      fetch: () => _network.loadCategoryFeed(
        rid,
        page: page,
        pageSize: pageSize,
        subRid: subRid,
      ),
    );
  }

  Stream<FeedPage> _feedStream({
    required String key,
    required int page,
    required Future<FeedPage> Function() fetch,
  }) async* {
    final CachedFeedPage? cached = await _store.readFeed(key, page);

    // 1) Cold cache: show what we have immediately.
    if (cached != null && cached.items.isNotEmpty) {
      yield FeedPage(
        items: CacheMappers.cardsFromCached(cached.items),
        page: page,
        hasMore: cached.hasMore,
      );
    }

    // 2) Network: fetch, write through, then emit the merged result.
    try {
      final FeedPage fresh = await fetch();
      final List<CachedVideoCard> freshCards = CacheMappers.cardsToCached(
        fresh.items,
      );
      final List<CachedVideoCard> cachedCards =
          cached?.items ?? const <CachedVideoCard>[];

      // Merge network data over the cached snapshot: duplicate bvid rows take
      // the fresh secondary values, while cached-only videos are preserved so
      // a partially-refused network page never drops visible content.
      final List<CachedVideoCard> mergedCards = CacheMerger.mergeCards(
        cachedCards,
        freshCards,
      );

      // Write-through the merged result (not just the network page) so the
      // next cold load keeps every card. Runs off the UI-critical path; a cache
      // failure must never fail the request itself.
      unawaited(
        _store
            .writeFeed(
              feedKey: key,
              page: page,
              items: mergedCards,
              hasMore: fresh.hasMore,
            )
            .catchError((_) {}),
      );

      final List<VideoCardModel> merged = CacheMappers.cardsFromCached(
        mergedCards,
      );
      yield FeedPage(items: merged, page: fresh.page, hasMore: fresh.hasMore);
    } catch (_) {
      // Network failed. A cached page was already emitted above; if there was
      // no cache at all, emit an empty terminal page so UI state resolves.
      if (cached == null) {
        yield FeedPage(
          items: const <VideoCardModel>[],
          page: page,
          hasMore: false,
        );
      }
    }
  }

  // ------------------------------------------------------------------
  // Detail — cached JSON, network wins
  // ------------------------------------------------------------------

  @override
  Stream<VideoDetailModel> watchDetail(String bvid) async* {
    final CachedJson? cached = await _store.readDetail(CacheKeys.detail(bvid));
    if (cached != null) {
      final VideoDetailModel? parsed = _tryDetail(cached.payload);
      if (parsed != null) yield parsed;
    }

    try {
      final VideoDetailModel fresh = await _network.loadDetail(bvid);
      unawaited(
        _store
            .writeDetail(
              CacheKeys.detail(bvid),
              CacheMappers.detailToJson(fresh),
            )
            .catchError((_) {}),
      );
      yield fresh;
    } catch (_) {
      if (cached == null) rethrow;
    }
  }

  VideoDetailModel? _tryDetail(String payload) {
    try {
      return CacheMappers.detailFromJson(payload);
    } catch (_) {
      return null;
    }
  }

  // ------------------------------------------------------------------
  // Comments — cached JSON per (aid, next)
  // ------------------------------------------------------------------

  @override
  Stream<CommentPage> watchComments({required int aid, int next = 0}) async* {
    final CachedJson? cached = await _store.readCommentPage(aid, next);
    if (cached != null) {
      final CommentPage? parsed = _tryComments(cached.payload);
      if (parsed != null) yield parsed;
    }

    try {
      final CommentPage fresh = await _network.loadComments(
        aid: aid,
        next: next,
      );
      unawaited(
        _store
            .writeCommentPage(aid, next, CacheMappers.commentPageToJson(fresh))
            .catchError((_) {}),
      );
      yield fresh;
    } catch (_) {
      if (cached == null) rethrow;
      // With a cache present, the cached page already satisfies the stream.
    }
  }

  CommentPage? _tryComments(String payload) {
    try {
      return CacheMappers.commentPageFromJson(payload);
    } catch (_) {
      return null;
    }
  }

  // ------------------------------------------------------------------
  // Sub-categories — cached JSON per rid
  // ------------------------------------------------------------------

  @override
  Stream<List<CategorySubcategory>> watchSubCategories(int rid) async* {
    final String key = CacheKeys.subCategories(rid);
    final CachedJson? cached = await _store.readJson(key);
    if (cached != null) {
      final List<CategorySubcategory>? parsed = _trySubCategories(
        cached.payload,
      );
      if (parsed != null && parsed.isNotEmpty) yield parsed;
    }

    try {
      final List<CategorySubcategory> fresh = await _network.loadSubCategories(
        rid,
      );
      if (fresh.isNotEmpty) {
        unawaited(
          _store
              .writeJson(key, CacheMappers.subCategoriesToJson(fresh))
              .catchError((_) {}),
        );
      }
      yield fresh;
    } catch (_) {
      if (cached == null) rethrow;
    }
  }

  List<CategorySubcategory>? _trySubCategories(String payload) {
    try {
      return CacheMappers.subCategoriesFromJson(payload);
    } catch (_) {
      return null;
    }
  }

  // ------------------------------------------------------------------
  // Plain Future API — delegate to the network repository unchanged
  // ------------------------------------------------------------------

  @override
  Future<FeedPage> loadFeed(FeedTab tab, {int page = 1, int pageSize = 20}) =>
      _network.loadFeed(tab, page: page, pageSize: pageSize);

  @override
  Future<FeedPage> loadCategoryFeed(
    int rid, {
    int page = 1,
    int pageSize = 20,
    int? subRid,
  }) => _network.loadCategoryFeed(
    rid,
    page: page,
    pageSize: pageSize,
    subRid: subRid,
  );

  @override
  Future<List<CategorySubcategory>> loadSubCategories(int rid) =>
      _network.loadSubCategories(rid);

  @override
  Future<List<UserFolder>> loadFavFolders({required int mid}) =>
      _network.loadFavFolders(mid: mid);

  @override
  Future<FeedPage> loadFavFolder(
    int mediaId, {
    int page = 1,
    int pageSize = 20,
  }) => _network.loadFavFolder(mediaId, page: page, pageSize: pageSize);

  @override
  Future<FeedPage> loadWatchLater({int page = 1, int pageSize = 20}) =>
      _network.loadWatchLater(page: page, pageSize: pageSize);

  @override
  Future<FeedPage> loadHistory({int page = 1, int pageSize = 20}) =>
      _network.loadHistory(page: page, pageSize: pageSize);

  @override
  Future<VideoDetailModel> loadDetail(String bvid) => _network.loadDetail(bvid);

  @override
  Future<List<CategorySection>> loadCategories() => _network.loadCategories();

  @override
  Future<CommentPage> loadComments({required int aid, int next = 0}) =>
      _network.loadComments(aid: aid, next: next);

  @override
  Future<List<DanmakuItem>> loadDanmaku({required int cid}) =>
      _network.loadDanmaku(cid: cid);

  @override
  Future<VideoPlayInfo> loadPlayInfo({
    required String bvid,
    required int cid,
    int? quality,
  }) => _network.loadPlayInfo(bvid: bvid, cid: cid, quality: quality);
}
