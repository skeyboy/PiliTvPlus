import 'package:injectable/injectable.dart';

import '../api/pili_api.dart';
import '../models/category_section.dart';
import '../models/comment_page.dart';
import '../models/comment_item.dart';
import '../models/feed_page.dart';
import '../models/feed_tab.dart';
import '../models/play_url_data.dart';
import '../models/popular_item.dart';
import '../models/popular_response.dart';
import '../models/related_response.dart';
import '../models/reply_response.dart';
import '../models/video_card_model.dart';
import '../models/video_detail_model.dart';
import '../models/video_play_info.dart';
import '../mock/mock_feed.dart';

/// Feed source consumed by the app layer.
abstract class PiliRepository {
  Future<FeedPage> loadFeed(FeedTab tab, {int page = 1, int pageSize = 20});

  Future<FeedPage> loadCategoryFeed(int rid, {int page = 1, int pageSize = 20});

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

  /// Progressive MP4 stream for [cid] of [bvid].
  ///
  /// Returns [VideoPlayInfo] with an empty [VideoPlayInfo.url] when the stream
  /// cannot be resolved, so callers can show a retry affordance instead of an
  /// opaque exception.
  Future<VideoPlayInfo> loadPlayInfo({required String bvid, required int cid});
}

/// Loads the popular/category feeds and video details from the real web API
/// and falls back to offline samples whenever the API fails.
@LazySingleton(as: PiliRepository)
class PiliRepositoryImpl implements PiliRepository {
  const PiliRepositoryImpl(this._api);

  final PiliApi _api;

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
  }) async {
    final currentPage = page < 1 ? 1 : page;
    final size = pageSize < 1 ? 20 : pageSize;

    try {
      final response = await _api.region(
        rid: rid,
        page: currentPage,
        pageSize: size,
      );
      final items = response.code == 0 ? response.data?.archives : null;
      if (items == null || items.isEmpty) {
        return _mockCategoryPage(rid, currentPage, size);
      }
      final cards = items.map(_toVideoCard).toList(growable: false);
      return FeedPage(
        items: cards,
        page: currentPage,
        hasMore: cards.length >= size,
      );
    } catch (_) {
      // Never surface network/parsing errors to the UI.
      return _mockCategoryPage(rid, currentPage, size);
    }
  }

  /// Core regions always present, even when the online endpoint refuses.
  static const List<CategorySection> _builtInCategories = <CategorySection>[
    CategorySection(rid: 13, name: '番剧', sortOrder: 0),
    CategorySection(rid: 168, name: '国创原创', sortOrder: 1),
    CategorySection(rid: 1, name: '动画', sortOrder: 2),
    CategorySection(rid: 23, name: '电影', sortOrder: 3),
    CategorySection(rid: 11, name: '电视剧', sortOrder: 4),
    CategorySection(rid: 177, name: '纪录片', sortOrder: 5),
    CategorySection(rid: 4, name: '游戏', sortOrder: 6),
    CategorySection(rid: 36, name: '知识', sortOrder: 7),
  ];

  /// Maximum number of sidebar sections (8 built-ins + 4 online extras).
  static const int _maxCategories = 12;

  @override
  Future<List<CategorySection>> loadCategories() async {
    final List<CategorySection> online = await _requestCategories();
    return _mergeCategories(online);
  }

  /// Fetches online category hints; returns an empty list on any failure.
  Future<List<CategorySection>> _requestCategories() async {
    try {
      final response = await _api.categories(page: 1, pageSize: 50);
      if (response.code != 0) return const <CategorySection>[];
      final List<PopularItem> items =
          response.data?.list ?? const <PopularItem>[];
      final Map<int, CategorySection> byRid = <int, CategorySection>{};
      for (final PopularItem item in items) {
        final String name = item.tname.trim();
        if (item.tid <= 0 || name.isEmpty) continue;
        byRid.putIfAbsent(
          item.tid,
          () => CategorySection(rid: item.tid, name: name),
        );
      }
      return byRid.values.toList(growable: false);
    } catch (_) {
      // Never surface network/parsing errors to the UI.
      return const <CategorySection>[];
    }
  }

  /// Merges [online] with the built-in list: built-ins keep their positions,
  /// online names override built-in names, extra online entries are appended.
  List<CategorySection> _mergeCategories(List<CategorySection> online) {
    final Map<int, CategorySection> onlineByRid = <int, CategorySection>{};
    for (final CategorySection section in online) {
      onlineByRid[section.rid] = section;
    }

    final List<CategorySection> merged = <CategorySection>[];
    for (final CategorySection builtIn in _builtInCategories) {
      final CategorySection? onlineMatch = onlineByRid.remove(builtIn.rid);
      merged.add(
        onlineMatch == null
            ? builtIn
            : CategorySection(
                rid: builtIn.rid,
                name: onlineMatch.name,
                sortOrder: builtIn.sortOrder,
              ),
      );
    }

    final List<CategorySection> extras = onlineByRid.values.toList()
      ..sort((CategorySection a, CategorySection b) => a.rid.compareTo(b.rid));
    for (int i = 0; i < extras.length && merged.length < _maxCategories; i++) {
      merged.add(
        CategorySection(
          rid: extras[i].rid,
          name: extras[i].name,
          sortOrder: _builtInCategories.length + i,
        ),
      );
    }
    return merged.take(_maxCategories).toList(growable: false);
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
  }) async {
    if (cid <= 0) {
      return const VideoPlayInfo(url: '');
    }
    // Anonymous requests are capped per quality tier: ask for the best first
    // and step down, because a refused tier answers `code != 0` rather than a
    // lower-quality stream.
    for (final int quality in const <int>[64, 32, 16]) {
      final VideoPlayInfo info = await _requestPlayInfo(bvid, cid, quality);
      if (info.url.isNotEmpty) {
        return info;
      }
    }
    return const VideoPlayInfo(url: '');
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

  FeedPage _mockCategoryPage(int rid, int page, int pageSize) {
    final items = MockFeed.forCategory(rid, page: page, pageSize: pageSize);
    return FeedPage(
      items: items,
      page: page,
      hasMore: items.isNotEmpty && MockFeed.hasMore(page),
    );
  }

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

/// Bilibili image hosts still answer over plain HTTP, which Android blocks.
String _secureUrl(String url) =>
    url.startsWith('http://') ? 'https://${url.substring(7)}' : url;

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
