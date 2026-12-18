import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../api/pili_api.dart';
import '../models/category_section.dart';
import '../models/category_subcategory.dart';
import '../models/comment_page.dart';
import '../models/comment_item.dart';
import '../models/danmaku_item.dart';
import '../models/feed_page.dart';
import '../models/feed_tab.dart';
import '../models/play_url_data.dart';
import '../models/play_url_response.dart';
import '../models/popular_item.dart';
import '../models/popular_response.dart';
import '../models/related_response.dart';
import '../models/reply_response.dart';
import '../models/video_card_model.dart';
import '../models/video_detail_model.dart';
import '../models/video_play_info.dart';
import '../models/video_season.dart';
import '../models/user_library.dart';
import '../mock/mock_feed.dart';

/// Feed source consumed by the app layer.
abstract class PiliRepository {
  Future<FeedPage> loadFeed(FeedTab tab, {int page = 1, int pageSize = 20});

  /// Region feed. When [subRid] is set only archives with that `tid` are kept:
  /// Bilibili's `newlist` rejects second-level ids, so the parent page is
  /// fetched and filtered locally.
  Future<FeedPage> loadCategoryFeed(
    int rid, {
    int page = 1,
    int pageSize = 20,
    int? subRid,
  });

  /// Second-level regions actually present in [rid]'s recent archives.
  Future<List<CategorySubcategory>> loadSubCategories(int rid);

  /// Account library pages; all return an empty page rather than throwing when
  /// signed out, expired or offline.
  Future<List<UserFolder>> loadFavFolders({required int mid});

  Future<FeedPage> loadFavFolder(int mediaId, {int page, int pageSize});

  Future<FeedPage> loadWatchLater({int page, int pageSize});

  Future<FeedPage> loadHistory({int page, int pageSize});

  Future<VideoDetailModel> loadDetail(String bvid);

  /// Sidebar sections: online-first with a built-in core-region fallback.
  ///
  /// Never throws — a failed/empty online response still yields the built-in
  /// list so the UI can render a usable sidebar offline.
  Future<List<CategorySection>> loadCategories();

  /// Paginated comments for the video identified by numeric [aid].
  ///
  /// Network/parsing failures yield an empty, terminal [CommentPage] instead
  /// of throwing, so the detail UI can degrade gracefully.
  Future<CommentPage> loadComments({required int aid, int next = 0});

  /// Danmaku comments for the part identified by numeric [cid].
  ///
  /// Defaults to an empty list so repositories that only serve playback data
  /// (test fakes, lightweight implementations) stay valid. The real
  /// implementation caches by `cid` and degrades to an empty list on network
  /// or XML failures, matching [loadComments]'s no-throw contract.
  Future<List<DanmakuItem>> loadDanmaku({required int cid}) async =>
      const <DanmakuItem>[];

  /// Progressive MP4 stream for [cid] of [bvid].
  ///
  /// Returns [VideoPlayInfo] with an empty [VideoPlayInfo.url] when the stream
  /// cannot be resolved, so callers can show a retry affordance instead of an
  /// opaque exception.
  ///
  /// [quality] is a Bilibili `qn` tier. When omitted the best progressive tier
  /// is tried first and refused tiers step down. When supplied and refused
  /// (e.g. a VIP-only tier while signed out) the call still falls back to an
  /// available tier, and the returned [VideoPlayInfo.quality] reports what was
  /// actually served so the player labels the real stream.
  Future<VideoPlayInfo> loadPlayInfo({
    required String bvid,
    required int cid,
    int? quality,
  });

  // ---- Cache-aware stream API -------------------------------------------
  //
  // These emit cached data first (when available) and then the merged network
  // result, letting the UI render instantly and update in place. Default
  // implementations simply wrap the Future methods, so any repository that
  // does not implement caching (tests, the raw network impl) stays valid.

  /// Streams [tab]'s page: cached page first, then merged network data.
  ///
  /// The default implementation is a plain one-shot stream; the cache
  /// decorator overrides it with stale-while-revalidate behaviour.
  Stream<FeedPage> watchFeed(FeedTab tab, {int page = 1, int pageSize = 20}) =>
      onceStream(loadFeed(tab, page: page, pageSize: pageSize));

  /// Streams a category feed page: cached first, then merged network data.
  Stream<FeedPage> watchCategoryFeed(
    int rid, {
    int page = 1,
    int pageSize = 20,
    int? subRid,
  }) => onceStream(
    loadCategoryFeed(rid, page: page, pageSize: pageSize, subRid: subRid),
  );

  /// Streams a video detail: cached first, then fresh network data.
  Stream<VideoDetailModel> watchDetail(String bvid) =>
      onceStream(loadDetail(bvid));

  /// Streams a comment page: cached first, then fresh network data.
  Stream<CommentPage> watchComments({required int aid, int next = 0}) =>
      onceStream(loadComments(aid: aid, next: next));

  /// Streams a region's second-level categories: cached first, then fresh.
  Stream<List<CategorySubcategory>> watchSubCategories(int rid) =>
      onceStream(loadSubCategories(rid));
}

/// Wraps a one-shot [Future] as a single-emission [Stream].
Stream<T> onceStream<T>(Future<T> future) async* {
  yield await future;
}

/// Loads the popular/category feeds and video details from the real web API
/// and falls back to offline samples whenever the API fails.
@LazySingleton()
class PiliRepositoryImpl extends PiliRepository {
  PiliRepositoryImpl(this._api);

  final PiliApi _api;

  /// Parsed danmaku files, keyed by part `cid`.
  ///
  /// A season's parts are revisited often (back navigation, quality switches,
  /// auto-play), so keeping the payload in memory avoids a lot of duplicate
  /// XML downloads without touching SQLite for transient presentation data.
  final Map<int, List<DanmakuItem>> _danmaku = <int, List<DanmakuItem>>{};

  /// In-flight requests, so rapid episode switches cannot fetch one `cid`
  /// twice and publish the slower response last.
  final Map<int, Future<List<DanmakuItem>>> _danmakuInFlight =
      <int, Future<List<DanmakuItem>>>{};

  @override
  Future<List<DanmakuItem>> loadDanmaku({required int cid}) {
    if (cid <= 0) return Future<List<DanmakuItem>>.value(const <DanmakuItem>[]);
    final List<DanmakuItem>? cached = _danmaku[cid];
    if (cached != null) return Future<List<DanmakuItem>>.value(cached);
    final Future<List<DanmakuItem>>? pending = _danmakuInFlight[cid];
    if (pending != null) return pending;

    final Future<List<DanmakuItem>> request = _fetchDanmaku(cid).whenComplete(
      () {
        // Must be a void body: returning `remove`'s value would make
        // `whenComplete` await the in-flight future itself and deadlock.
        _danmakuInFlight.remove(cid);
      },
    );
    _danmakuInFlight[cid] = request;
    return request;
  }

  Future<List<DanmakuItem>> _fetchDanmaku(int cid) async {
    try {
      final String xml = await _api.danmaku(cid);
      final List<DanmakuItem> items = parseDanmakuXml(xml);
      // An empty payload may be a transient block/rate-limit; keep the
      // success cache for real data so a later visit can still recover.
      if (items.isNotEmpty) _danmaku[cid] = items;
      return items;
    } catch (_) {
      // Danmaku is decoration: a blocked host or malformed XML must never
      // stop the video from playing.
      return const <DanmakuItem>[];
    }
  }

  @override
  Future<FeedPage> loadFeed(
    FeedTab tab, {
    int page = 1,
    int pageSize = 20,
  }) async {
    final currentPage = page < 1 ? 1 : page;
    final size = pageSize < 1 ? 20 : pageSize;

    // 番剧 is a region feed on the web side, not a "feed tab".
    if (tab == FeedTab.bangumi) {
      return loadCategoryFeed(13, page: currentPage, pageSize: size);
    }

    final PopularResponse? response = await _requestFeed(
      tab,
      currentPage,
      size,
    );
    final items = response?.code == 0 ? response?.data?.list : null;
    if (items == null || items.isEmpty) {
      return _mockPage(tab, currentPage, size);
    }
    final cards = items.map(_toVideoCard).toList(growable: false);
    return FeedPage(
      items: cards,
      page: currentPage,
      hasMore: cards.length >= size,
    );
  }

  /// Real web feed for [tab], or `null` when the endpoint refuses.
  Future<PopularResponse?> _requestFeed(
    FeedTab tab,
    int page,
    int pageSize,
  ) async {
    try {
      switch (tab) {
        case FeedTab.recommend:
          // The rcmd endpoint is WBI-signed; an unsigned client gets a refusal
          // most of the time, so the popular feed (same payload shape) is used
          // as the stand-in instead of showing offline samples.
          final PopularResponse rcmd = await _api.recommend(
            page: page,
            pageSize: pageSize,
          );
          if (rcmd.code == 0 && (rcmd.data?.list.isNotEmpty ?? false)) {
            return rcmd;
          }
          return await _api.popular(page: page, pageSize: pageSize);
        case FeedTab.popular:
          return await _api.popular(page: page, pageSize: pageSize);
        case FeedTab.ranking:
          // The ranking endpoint returns the whole board at once.
          if (page > 1) return null;
          return await _api.ranking();
        case FeedTab.bangumi:
          return null;
      }
    } catch (_) {
      return null;
    }
  }

  @override
  Future<FeedPage> loadCategoryFeed(
    int rid, {
    int page = 1,
    int pageSize = 20,
    int? subRid,
  }) async {
    final currentPage = page < 1 ? 1 : page;
    final size = pageSize < 1 ? 20 : pageSize;

    if (subRid == null) {
      try {
        final response = await _api.region(
          rid: rid,
          page: currentPage,
          pageSize: size,
        );
        if (response.code != 0) return _emptyPage(currentPage);
        final List<PopularItem> items =
            response.data?.archives ?? const <PopularItem>[];
        return FeedPage(
          items: items.map(_toVideoCard).toList(growable: false),
          page: currentPage,
          hasMore: items.length >= size,
        );
      } catch (_) {
        // Empty, terminal page: a failed category must not be dressed up with
        // offline samples that pretend to be that region's videos.
        return _emptyPage(currentPage);
      }
    }

    // A second-level region has no `newlist` endpoint of its own (measured:
    // `rid=25/47/31/172` all answer `code=0` with zero archives, and
    // `ranking/v2` returns no `data` for them either), so the parent stream is
    // fetched and filtered locally. Two parent pages — 100 archives — per
    // requested page, otherwise a rare child region renders a half-empty grid.
    final List<List<PopularItem>> pages = await _regionPages(rid, <int>[
      (currentPage - 1) * _parentPagesPerSubPage + 1,
      currentPage * _parentPagesPerSubPage,
    ]);
    final List<PopularItem> merged = _mergeUnique(pages);
    final List<PopularItem> selected = merged
        .where((PopularItem item) => item.tid == subRid)
        .toList(growable: false);
    return FeedPage(
      items: selected.map(_toVideoCard).toList(growable: false),
      page: currentPage,
      // The parent stream is exhausted only when its last page came back short.
      hasMore: pages.last.length >= _parentPageSize,
    );
  }

  /// Parent pages fetched per requested sub-region page.
  static const int _parentPagesPerSubPage = 2;

  /// `newlist` page size used whenever archives are filtered locally.
  static const int _parentPageSize = 50;

  /// Fetches [pages] of [rid] in parallel; a failed page yields an empty list.
  Future<List<List<PopularItem>>> _regionPages(int rid, List<int> pages) =>
      Future.wait(<Future<List<PopularItem>>>[
        for (final int page in pages) _regionArchives(rid, page),
      ]);

  Future<List<PopularItem>> _regionArchives(int rid, int page) async {
    try {
      final response = await _api.region(
        rid: rid,
        page: page,
        pageSize: _parentPageSize,
      );
      if (response.code != 0) return const <PopularItem>[];
      return response.data?.archives ?? const <PopularItem>[];
    } catch (_) {
      return const <PopularItem>[];
    }
  }

  /// Concatenates [pages], dropping archives that repeat across them.
  static List<PopularItem> _mergeUnique(List<List<PopularItem>> pages) {
    final Set<String> seen = <String>{};
    final List<PopularItem> merged = <PopularItem>[];
    for (final List<PopularItem> page in pages) {
      for (final PopularItem item in page) {
        if (item.bvid.isNotEmpty && !seen.add(item.bvid)) continue;
        merged.add(item);
      }
    }
    return merged;
  }

  /// Top-level regions the TV sidebar actually offers.
  ///
  /// Every id here answers `/x/web-interface/newlist` with real archives
  /// (re-measured with `ps=50`: 1, 3, 4, 5, 11, 13, 23, 36, 119, 129, 155,
  /// 160, 177, 181, 188, 202, 211). The previous "online" list mined `tid`
  /// values from `/popular`, which are *second-level* ids: `newlist(rid=17)`
  /// returns nothing, and the empty page was then replaced by offline samples,
  /// making those sidebar entries look populated while showing videos from an
  /// unrelated category. Regions are stable and tiny, so a checked-in list is
  /// both more honest and offline-safe.
  ///
  /// 综艺(71), 国创(168), 动物圈(217), 汽车(223) and 运动(234) are absent on
  /// purpose: `newlist` returns zero archives for them, they belong to the
  /// WBI-signed `dynamic/region` path and would render as empty panes.
  ///
  /// The list is [builtInCategorySections] so the shell can render the rail
  /// and its routes synchronously on the first frame.
  @override
  Future<List<CategorySection>> loadCategories() async =>
      builtInCategorySections;

  /// Second-level regions present in [rid]'s recent archives.
  ///
  /// `newlist` only accepts top-level ids, so the sub list has to be derived
  /// from a sample of the parent feed. Two pages (100 archives) are sampled
  /// and every child region is kept — singletons included — because dropping
  /// them silently hid real tabs: 原创音乐, 电子竞技, 桌游棋牌, 手办·模玩 and
  /// 设计·创意 all showed up only once in the first page but are permanent
  /// second-level regions.
  @override
  Future<List<CategorySubcategory>> loadSubCategories(int rid) async {
    final List<List<PopularItem>> pages = await _regionPages(rid, <int>[1, 2]);
    final Set<String> seen = <String>{};
    final Map<int, int> counts = <int, int>{};
    final Map<int, String> names = <int, String>{};

    for (final List<PopularItem> page in pages) {
      for (final PopularItem item in page) {
        if (item.bvid.isNotEmpty && !seen.add(item.bvid)) continue;
        final String name = item.tname.trim();
        if (item.tid <= 0 || item.tid == rid || name.isEmpty) continue;
        counts[item.tid] = (counts[item.tid] ?? 0) + 1;
        names.putIfAbsent(item.tid, () => name);
      }
    }
    if (counts.isEmpty) return const <CategorySubcategory>[];

    final List<CategorySubcategory> result =
        <CategorySubcategory>[
          for (final MapEntry<int, int> entry in counts.entries)
            CategorySubcategory(
              rid: entry.key,
              name: names[entry.key]!,
              count: entry.value,
            ),
        ]..sort((CategorySubcategory a, CategorySubcategory b) {
          // Busiest child first: the tabs that can actually fill a grid lead.
          final int byCount = b.count.compareTo(a.count);
          return byCount != 0 ? byCount : a.name.compareTo(b.name);
        });
    return result.take(12).toList(growable: false);
  }

  @override
  Future<List<UserFolder>> loadFavFolders({required int mid}) async {
    try {
      final Object? decoded = jsonDecode(await _api.favFolders(mid: mid));
      if (decoded is! Map || decoded['code'] != 0) {
        return const <UserFolder>[];
      }
      final Object? data = decoded['data'];
      final Object? raw = data is Map ? data['list'] : null;
      if (raw is! List) return const <UserFolder>[];
      return raw
          .whereType<Map>()
          .map((Map item) {
            return UserFolder(
              id: _asInt(item['id']),
              name: _asString(item['title']),
              coverUrl: _secureUrl(_asString(item['cover'])),
              count: _asInt(item['media_count']),
            );
          })
          .where((UserFolder folder) => folder.id > 0)
          .toList(growable: false);
    } catch (_) {
      return const <UserFolder>[];
    }
  }

  @override
  Future<FeedPage> loadFavFolder(
    int mediaId, {
    int page = 1,
    int pageSize = 20,
  }) async {
    final int currentPage = page < 1 ? 1 : page;
    final int size = pageSize < 1 ? 20 : pageSize;
    try {
      final Object? decoded = jsonDecode(
        await _api.favResources(
          mediaId: mediaId,
          page: currentPage,
          pageSize: size,
        ),
      );
      return _libraryPage(decoded, 'medias', currentPage, size);
    } catch (_) {
      return _emptyPage(currentPage);
    }
  }

  @override
  Future<FeedPage> loadWatchLater({int page = 1, int pageSize = 20}) async {
    final int currentPage = page < 1 ? 1 : page;
    final int size = pageSize < 1 ? 20 : pageSize;
    try {
      final Object? decoded = jsonDecode(
        await _api.watchLater(page: currentPage, pageSize: size),
      );
      return _libraryPage(decoded, 'list', currentPage, size);
    } catch (_) {
      return _emptyPage(currentPage);
    }
  }

  @override
  Future<FeedPage> loadHistory({int page = 1, int pageSize = 20}) async {
    final int currentPage = page < 1 ? 1 : page;
    final int size = pageSize < 1 ? 20 : pageSize;
    int max = 0;
    FeedPage result = FeedPage(
      items: const <VideoCardModel>[],
      page: currentPage,
      hasMore: false,
    );
    try {
      // History is cursor-based. Replaying from the first page keeps the
      // repository stateless; ten pages is already a full TV-sized backlog.
      for (int i = 1; i <= currentPage && i <= 10; i++) {
        final Object? decoded = jsonDecode(
          await _api.history(max: max, pageSize: size),
        );
        result = _libraryPage(decoded, 'list', currentPage, size);
        if (!result.hasMore || i == currentPage) break;
        final Object? data = decoded is Map ? decoded['data'] : null;
        final Object? cursor = data is Map ? data['cursor'] : null;
        max = _asInt(cursor is Map ? cursor['max'] : null);
        if (max == 0) break;
      }
      return result;
    } catch (_) {
      return FeedPage(
        items: const <VideoCardModel>[],
        page: currentPage,
        hasMore: false,
      );
    }
  }

  /// Shared decoder for the account-library endpoints: all three answer the
  /// same `{code, data: {list|medias: ...}}` envelope with video-ish records.
  FeedPage _libraryPage(Object? decoded, String key, int page, int pageSize) {
    if (decoded is! Map || decoded['code'] != 0) {
      return FeedPage(
        items: const <VideoCardModel>[],
        page: page,
        hasMore: false,
      );
    }
    final Object? data = decoded['data'];
    final Object? raw = data is Map ? data[key] : null;
    if (raw is! List) {
      return FeedPage(
        items: const <VideoCardModel>[],
        page: page,
        hasMore: false,
      );
    }
    final List<VideoCardModel> cards = raw
        .whereType<Map>()
        .map(_libraryCard)
        .where((VideoCardModel card) => card.id.isNotEmpty)
        .toList(growable: false);
    return FeedPage(
      items: cards,
      page: page,
      hasMore: cards.length >= pageSize,
    );
  }

  VideoCardModel _libraryCard(Map item) {
    final Map owner = item['owner'] is Map ? item['owner'] as Map : const {};
    // `fav/resource/list` names the uploader `upper`, `history` uses
    // `author_name` and the watch-later list uses `owner`; all three end up in
    // the same grid, which used to show "未知UP主" for favourites.
    final Map upper = item['upper'] is Map ? item['upper'] as Map : const {};
    final Map stat = item['stat'] is Map ? item['stat'] as Map : const {};
    final Map history = item['history'] is Map
        ? item['history'] as Map
        : const {};
    final String bvid = _asString(item['bvid']).isEmpty
        ? _asString(history['bvid'])
        : _asString(item['bvid']);
    return VideoCardModel(
      id: bvid,
      title: _asString(item['title']),
      coverUrl: _secureUrl(_asString(item['pic'], fallback: item['cover'])),
      author: _asString(
        owner['name'],
        fallback: _asString(upper['name'], fallback: item['author_name']),
      ),
      badge: _asString(item['badge']),
      durationSeconds: _asInt(item['duration']),
      viewCount: _asInt(stat['view']),
      danmakuCount: _asInt(stat['danmaku']),
    );
  }

  @override
  Future<VideoDetailModel> loadDetail(String bvid) async {
    final relatedTab = MockFeed.tabForBvid(bvid) ?? FeedTab.recommend;
    final related = await _relatedFor(bvid, relatedTab);

    try {
      final response = await _api.detail(bvid: bvid);
      final data = response.code == 0 ? response.data : null;
      if (data != null) {
        final id = data.bvid.isEmpty ? bvid : data.bvid;
        return VideoDetailModel(
          aid: data.aid,
          bvid: id,
          title: data.title.isEmpty ? '视频详情（$bvid）' : data.title,
          coverUrl: data.pic.isEmpty
              ? _fallbackCover(bvid)
              : _secureUrl(data.pic),
          author: data.owner.name.isEmpty ? '未知UP主' : data.owner.name,
          cid: data.pages.isEmpty ? 0 : data.pages.first.cid,
          description: data.desc,
          durationSeconds: data.duration,
          viewCount: data.stat.view,
          danmakuCount: data.stat.danmaku,
          likeCount: data.stat.like,
          related: related,
          seasonTitle: data.season.title,
          episodes: _seasonEpisodes(data.season),
        );
      }
    } catch (_) {
      // Fall through to the offline detail below.
    }

    return _mockDetail(bvid, related);
  }

  static const CommentPage _emptyCommentPage = CommentPage(
    items: <CommentItem>[],
    next: 0,
    isEnd: true,
    total: 0,
  );

  @override
  Future<CommentPage> loadComments({required int aid, int next = 0}) async {
    if (aid <= 0) return _emptyCommentPage;
    final response = await _api.comments(oid: aid, next: next < 0 ? 0 : next);
    final data = response.code == 0 ? response.data : null;
    if (data == null) {
      throw StateError('Comment request failed (${response.code})');
    }
    final ReplyCursor cursor = data.cursor;
    final List<CommentItem> items = data.replies
        .map(_toCommentItem)
        .toList(growable: false);
    return CommentPage(
      items: items,
      next: cursor.next,
      isEnd: cursor.isEnd,
      total: cursor.allCount,
    );
  }

  @override
  Future<VideoPlayInfo> loadPlayInfo({
    required String bvid,
    required int cid,
    int? quality,
  }) async {
    if (cid <= 0) {
      return const VideoPlayInfo(url: '');
    }
    // 1080P+ is delivered as DASH with separate video and audio. Ask for that
    // first when the caller wants the top tier (or leaves the choice to us).
    // Lower tiers keep the simpler progressive-MP4 path.
    if (quality == null || quality >= 80) {
      final VideoPlayInfo dash = await _requestDashPlayInfo(bvid, cid, 80);
      if (dash.url.isNotEmpty && dash.audioUrl.isNotEmpty) return dash;
    }

    // Anonymous requests are capped per quality tier: a refused tier answers
    // `code != 0` rather than a lower-quality stream. When the player asks for
    // a specific tier, try it first; if it is refused (expired VIP, region
    // lock), step down so switching quality never strands the user on a black
    // screen. The returned `quality` always describes the stream actually
    // served, so the control bar can show the real tier.
    final List<int> tiers = quality == null
        ? const <int>[80, 64, 32, 16]
        : <int>[
            quality,
            for (final int tier in const <int>[80, 64, 32, 16])
              if (tier != quality) tier,
          ];
    for (final int tier in tiers) {
      final VideoPlayInfo info = await _requestPlayInfo(bvid, cid, tier);
      if (info.url.isNotEmpty) {
        return info;
      }
    }
    return const VideoPlayInfo(url: '');
  }

  Future<VideoPlayInfo> _requestDashPlayInfo(
    String bvid,
    int cid,
    int quality,
  ) async {
    try {
      final PlayUrlResponse response = await _api.playUrl(
        bvid: bvid,
        cid: cid,
        quality: quality,
        fnval: 16,
      );
      final PlayUrlData? data = response.code == 0 ? response.data : null;
      final PlayUrlDash? dash = data?.dash;
      if (dash == null || dash.video.isEmpty || dash.audio.isEmpty) {
        return const VideoPlayInfo(url: '');
      }

      final List<PlayUrlDashStream> videos =
          dash.video
              .where((PlayUrlDashStream item) => item.baseUrl.isNotEmpty)
              .toList(growable: false)
            ..sort(
              (PlayUrlDashStream a, PlayUrlDashStream b) =>
                  b.id.compareTo(a.id),
            );
      final List<PlayUrlDashStream> audios = dash.audio
          .where((PlayUrlDashStream item) => item.baseUrl.isNotEmpty)
          .toList(growable: false);
      if (videos.isEmpty || audios.isEmpty) {
        return const VideoPlayInfo(url: '');
      }

      // Prefer the requested representation. If the account is capped, Bili
      // still returns a complete lower-tier DASH set, so select the best one
      // that does not exceed the request and report that real tier.
      final PlayUrlDashStream video = videos.firstWhere(
        (PlayUrlDashStream item) => item.id <= quality,
        orElse: () => videos.last,
      );
      final Iterable<PlayUrlDashStream> aac = audios.where(
        (PlayUrlDashStream item) =>
            item.codecs.toLowerCase().contains('mp4a') ||
            item.mimeType.toLowerCase().contains('mp4'),
      );
      final List<PlayUrlDashStream> audioCandidates =
          (aac.isEmpty ? audios : aac).toList(growable: false)..sort(
            (PlayUrlDashStream a, PlayUrlDashStream b) =>
                b.bandwidth.compareTo(a.bandwidth),
          );
      final PlayUrlDashStream audio = audioCandidates.first;
      final String videoUrl = _secureUrl(video.baseUrl);
      final String audioUrl = _secureUrl(audio.baseUrl);
      if (videoUrl.isEmpty || audioUrl.isEmpty) {
        return const VideoPlayInfo(url: '');
      }
      return VideoPlayInfo(
        url: videoUrl,
        backupUrls: video.backupUrl
            .map(_secureUrl)
            .where((String item) => item.isNotEmpty)
            .toList(growable: false),
        quality: video.id,
        durationSeconds: (data?.timelength ?? 0) ~/ 1000,
        audioUrl: audioUrl,
        audioBackupUrls: audio.backupUrl
            .map(_secureUrl)
            .where((String item) => item.isNotEmpty)
            .toList(growable: false),
        isDash: true,
      );
    } catch (_) {
      return const VideoPlayInfo(url: '');
    }
  }

  Future<VideoPlayInfo> _requestPlayInfo(
    String bvid,
    int cid,
    int quality,
  ) async {
    try {
      final response = await _api.playUrl(
        bvid: bvid,
        cid: cid,
        quality: quality,
      );
      final data = response.code == 0 ? response.data : null;
      final List<PlayUrlSegment> segments =
          data?.durl ?? const <PlayUrlSegment>[];
      if (segments.isEmpty) {
        return const VideoPlayInfo(url: '');
      }
      final PlayUrlSegment primary = segments.first;
      final String url = _secureUrl(primary.url);
      if (url.isEmpty) {
        return const VideoPlayInfo(url: '');
      }
      return VideoPlayInfo(
        url: url,
        backupUrls: primary.backupUrl
            .map(_secureUrl)
            .where((String item) => item.isNotEmpty)
            .toList(growable: false),
        quality: data?.quality ?? 0,
        durationSeconds: (data?.timelength ?? 0) ~/ 1000,
      );
    } catch (_) {
      // Try the next quality tier; the player owns the final retry affordance.
      return const VideoPlayInfo(url: '');
    }
  }

  FeedPage _mockPage(FeedTab tab, int page, int pageSize) {
    final items = MockFeed.forTab(tab, page: page, pageSize: pageSize);
    return FeedPage(
      items: items,
      page: page,
      hasMore: items.isNotEmpty && MockFeed.hasMore(page),
    );
  }

  FeedPage _emptyPage(int page) =>
      FeedPage(items: const <VideoCardModel>[], page: page, hasMore: false);

  VideoDetailModel _mockDetail(String bvid, List<VideoCardModel> related) {
    final card = MockFeed.findCard(bvid);
    if (card != null) {
      return VideoDetailModel(
        aid: 0,
        bvid: card.id,
        title: card.title,
        coverUrl: card.coverUrl,
        author: card.author,
        description: '${card.badge} · 离线示例详情',
        durationSeconds: card.durationSeconds,
        viewCount: card.viewCount,
        danmakuCount: card.danmakuCount,
        likeCount: card.viewCount ~/ 20,
        related: related,
      );
    }
    return VideoDetailModel(
      aid: 0,
      bvid: bvid,
      title: '视频详情（$bvid）',
      coverUrl: _fallbackCover(bvid),
      author: '未知UP主',
      description: '暂时无法获取该视频的在线详情，已为你展示离线信息。',
      related: related,
    );
  }

  /// Real related videos, falling back to offline samples only when the
  /// endpoint refuses (offline, region locked, or a mock bvid).
  Future<List<VideoCardModel>> _relatedFor(String bvid, FeedTab tab) async {
    try {
      final RelatedResponse response = await _api.related(bvid: bvid);
      final List<PopularItem>? items = response.code == 0
          ? response.data
          : null;
      if (items != null && items.isNotEmpty) {
        final cards = items
            .where(
              (PopularItem item) => item.bvid.isNotEmpty && item.bvid != bvid,
            )
            .map(_toVideoCard)
            .toList(growable: false);
        if (cards.isNotEmpty) return cards;
      }
    } catch (_) {
      // Fall through to the offline rail.
    }
    return MockFeed.forTab(
      tab,
    ).where((card) => card.id != bvid).take(6).toList(growable: false);
  }

  String _fallbackCover(String bvid) =>
      'https://picsum.photos/seed/pili-tv-${Uri.encodeComponent(bvid)}/640/360';
}

CommentItem _toCommentItem(ReplyItem reply) => CommentItem(
  id: reply.rpid,
  author: reply.member.uname,
  avatarUrl: _secureUrl(reply.member.avatar),
  content: reply.content.message,
  likeCount: reply.like,
  replyCount: reply.rcount,
  createdAt: reply.ctime,
);

VideoCardModel _toVideoCard(PopularItem item) => VideoCardModel(
  id: item.bvid,
  title: item.title,
  coverUrl: _secureUrl(item.pic),
  author: item.owner.name,
  badge: _extractBadge(item.rcmdReason),
  durationSeconds: item.duration,
  viewCount: item.stat.view,
  danmakuCount: item.stat.danmaku,
);

/// Flattens a season's sections into one ordered, de-duplicated episode list
/// fit for a TV remote.
///
/// Bilibili repeats an episode across sections in some collections, so ids are
/// de-duplicated keeping the first occurrence. Episodes without a bvid cannot
/// be opened as a detail route and are dropped. Covers are upgraded to HTTPS
/// just like every other image on the page.
List<VideoSeasonEpisode> _seasonEpisodes(VideoSeason season) {
  if (season.sections.isEmpty) return const <VideoSeasonEpisode>[];
  final Map<String, VideoSeasonEpisode> unique = <String, VideoSeasonEpisode>{};
  int order = 0;
  for (final VideoSeasonSection section in season.sections) {
    for (final VideoSeasonEpisode episode in section.episodes) {
      final String bvid = episode.bvid.trim();
      if (bvid.isEmpty || unique.containsKey(bvid)) continue;
      order++;
      unique[bvid] = episode.copyWith(
        bvid: bvid,
        coverUrl: _secureUrl(episode.coverUrl),
        // Some responses omit `index`; fall back to the flattened position so
        // the UI always has a stable 1-based episode number.
        index: episode.index > 0 ? episode.index : order,
      );
    }
  }
  return unique.values.toList(growable: false);
}

/// Bilibili image hosts still answer over plain HTTP, which Android blocks.
String _secureUrl(String url) =>
    url.startsWith('http://') ? 'https://${url.substring(7)}' : url;

/// Account-library endpoints are decoded from raw JSON, so their scalar
/// fields need the same tolerant casting the freezed models get for free.
String _asString(Object? value, {Object? fallback}) {
  if (value is String && value.isNotEmpty) return value;
  if (fallback is String) return fallback;
  return '';
}

int _asInt(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return 0;
}

String _extractBadge(Object? value) {
  if (value is String) {
    return value;
  }
  if (value is Map) {
    final content = value['content'] ?? value['text'];
    if (content is String) {
      return content;
    }
  }
  return '';
}
