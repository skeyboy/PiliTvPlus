import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_cache/pili_tv_cache.dart';

import '../lib/src/cache/caching_repository.dart';
import '../lib/src/models/category_section.dart';
import '../lib/src/models/category_subcategory.dart';
import '../lib/src/models/comment_page.dart';
import '../lib/src/models/danmaku_item.dart';
import '../lib/src/models/feed_page.dart';
import '../lib/src/models/feed_tab.dart';
import '../lib/src/models/user_library.dart';
import '../lib/src/models/video_card_model.dart';
import '../lib/src/models/video_detail_model.dart';
import '../lib/src/models/video_play_info.dart';
import '../lib/src/repositories/pili_repository.dart';

VideoCardModel card(String id, {int views = 0}) => VideoCardModel(
  id: id,
  title: 'title-$id',
  coverUrl: 'https://img/$id.png',
  author: 'author-$id',
  viewCount: views,
);

CachedVideoCard cachedCard(String id, {int views = 0}) => CachedVideoCard(
  bvid: id,
  title: 'title-$id',
  coverUrl: 'https://img/$id.png',
  author: 'author-$id',
  viewCount: views,
);

/// Minimal network repository fake. Only [loadFeed] carries data; the mixin
/// supplies the default `watch*` implementations we deliberately override in
/// the decorator under test.
class FakeNetwork implements PiliRepository {
  FakeNetwork({
    this.response,
    this.delay = Duration.zero,
    this.shouldThrow = false,
  });

  final FeedPage? response;
  final Duration delay;
  final bool shouldThrow;
  int calls = 0;

  @override
  Future<FeedPage> loadFeed(
    FeedTab tab, {
    int page = 1,
    int pageSize = 20,
  }) async {
    calls++;
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (shouldThrow) throw StateError('offline');
    return response ?? FeedPage(items: const [], page: page, hasMore: false);
  }

  @override
  Stream<FeedPage> watchFeed(FeedTab tab, {int page = 1, int pageSize = 20}) =>
      onceStream(loadFeed(tab, page: page, pageSize: pageSize));

  @override
  Stream<FeedPage> watchCategoryFeed(
    int rid, {
    int page = 1,
    int pageSize = 20,
    int? subRid,
  }) => onceStream(
    loadCategoryFeed(rid, page: page, pageSize: pageSize, subRid: subRid),
  );

  @override
  Stream<VideoDetailModel> watchDetail(String bvid) =>
      onceStream(loadDetail(bvid));

  @override
  Stream<CommentPage> watchComments({required int aid, int next = 0}) =>
      onceStream(loadComments(aid: aid, next: next));

  @override
  Stream<List<CategorySubcategory>> watchSubCategories(int rid) =>
      onceStream(loadSubCategories(rid));

  @override
  Future<FeedPage> loadCategoryFeed(
    int rid, {
    int page = 1,
    int pageSize = 20,
    int? subRid,
  }) async => loadFeed(FeedTab.popular, page: page, pageSize: pageSize);

  @override
  Future<List<CategorySubcategory>> loadSubCategories(int rid) async =>
      const [];

  @override
  Future<List<UserFolder>> loadFavFolders({required int mid}) async => const [];

  @override
  Future<FeedPage> loadFavFolder(
    int mediaId, {
    int page = 1,
    int pageSize = 20,
  }) async => FeedPage(items: const [], page: page, hasMore: false);

  @override
  Future<FeedPage> loadWatchLater({int page = 1, int pageSize = 20}) async =>
      FeedPage(items: const [], page: page, hasMore: false);

  @override
  Future<FeedPage> loadHistory({int page = 1, int pageSize = 20}) async =>
      FeedPage(items: const [], page: page, hasMore: false);

  @override
  Future<VideoDetailModel> loadDetail(String bvid) async =>
      VideoDetailModel(bvid: bvid, title: 'detail', coverUrl: '', author: '');

  @override
  Future<List<CategorySection>> loadCategories() async => const [];

  @override
  Future<CommentPage> loadComments({required int aid, int next = 0}) async =>
      const CommentPage();

  @override
  Future<List<DanmakuItem>> loadDanmaku({required int cid}) async =>
      const <DanmakuItem>[];

  @override
  Future<VideoPlayInfo> loadPlayInfo({
    required String bvid,
    required int cid,
    int? quality,
  }) async => const VideoPlayInfo(url: '');
}

void main() {
  late AppDatabase db;
  late CacheStore store;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    store = CacheStore(db);
  });

  tearDown(() async {
    await db.close();
  });

  Future<List<FeedPage>> collect(Stream<FeedPage> stream) => stream.toList();

  test('watchFeed emits cached page first, then merged network page', () async {
    final key = CacheKeys.feed(FeedTab.recommend.name);
    // Pre-populate cache with one video that the network response won't have.
    await store.writeFeed(
      feedKey: key,
      page: 1,
      items: [cachedCard('cached-only', views: 7)],
      hasMore: true,
    );

    final network = FakeNetwork(
      response: FeedPage(
        items: [card('fresh', views: 100)],
        page: 1,
        hasMore: false,
      ),
      delay: const Duration(milliseconds: 20),
    );
    final repo = CachingPiliRepository.forTesting(network, store);

    final emissions = await collect(repo.watchFeed(FeedTab.recommend, page: 1));

    expect(emissions.length, 2);
    // 1st emission: pure cached data (instant).
    expect(emissions[0].items.map((e) => e.id), ['cached-only']);
    // 2nd emission: network first, cached-only video appended, duplicate-free.
    expect(emissions[1].items.map((e) => e.id), ['fresh', 'cached-only']);
    expect(emissions[1].hasMore, isFalse);

    // Write-through happened: cache now holds the merged result.
    await Future<void>.delayed(const Duration(milliseconds: 30));
    final cached = await store.readFeed(key, 1);
    expect(cached!.items.map((e) => e.bvid), ['fresh', 'cached-only']);
  });

  test('watchFeed with empty cache emits only the network result', () async {
    final network = FakeNetwork(
      response: FeedPage(items: [card('a'), card('b')], page: 1, hasMore: true),
    );
    final repo = CachingPiliRepository.forTesting(network, store);
    final emissions = await collect(repo.watchFeed(FeedTab.popular, page: 1));

    expect(emissions.length, 1);
    expect(emissions.single.items.map((e) => e.id), ['a', 'b']);
  });

  test('watchFeed falls back to cache when the network fails', () async {
    final key = CacheKeys.feed(FeedTab.ranking.name);
    await store.writeFeed(
      feedKey: key,
      page: 1,
      items: [cachedCard('offline', views: 3)],
      hasMore: true,
    );
    final network = FakeNetwork(shouldThrow: true);
    final repo = CachingPiliRepository.forTesting(network, store);

    final emissions = await collect(repo.watchFeed(FeedTab.ranking, page: 1));

    expect(emissions.length, 1);
    expect(emissions.single.items.map((e) => e.id), ['offline']);
  });

  test(
    'watchFeed with no cache and network failure emits empty page',
    () async {
      final network = FakeNetwork(shouldThrow: true);
      final repo = CachingPiliRepository.forTesting(network, store);
      final emissions = await collect(
        repo.watchFeed(FeedTab.recommend, page: 1),
      );
      expect(emissions.length, 1);
      expect(emissions.single.items, isEmpty);
      expect(emissions.single.hasMore, isFalse);
    },
  );
}
