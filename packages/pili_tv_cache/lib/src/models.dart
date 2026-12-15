/// Plain cache-layer value objects.
///
/// They intentionally avoid importing `pili_tv_data` so the cache module stays
/// a leaf dependency. The data layer maps its Freezed models to/from these.

/// Serializable shape of a video card. Mirrors `VideoCardModel` field-for-field
/// but lives in the cache module to keep the dependency graph acyclic.
class CachedVideoCard {
  const CachedVideoCard({
    required this.bvid,
    required this.title,
    required this.coverUrl,
    required this.author,
    this.badge = '',
    this.durationSeconds = 0,
    this.viewCount = 0,
    this.danmakuCount = 0,
  });

  final String bvid;
  final String title;
  final String coverUrl;
  final String author;
  final String badge;
  final int durationSeconds;
  final int viewCount;
  final int danmakuCount;
}

/// A cached feed page: ordered cards plus paging metadata.
class CachedFeedPage {
  const CachedFeedPage({
    required this.items,
    required this.page,
    required this.hasMore,
    required this.updatedAt,
  });

  final List<CachedVideoCard> items;
  final int page;
  final bool hasMore;
  final DateTime updatedAt;

  bool get isEmpty => items.isEmpty;
}

/// Generic cached JSON payload (detail / comments / arbitrary lists).
class CachedJson {
  const CachedJson({required this.payload, required this.updatedAt});

  final String payload;
  final DateTime updatedAt;
}

/// Stable logical cache keys shared by the store and its callers.
abstract final class CacheKeys {
  static String feed(String tabName) => 'feed|$tabName';

  static String category(int rid, int? subRid) =>
      'category|$rid|${subRid ?? 0}';

  static String subCategories(int rid) => 'subcategories|$rid';

  static String categories() => 'categories';

  static String detail(String bvid) => 'detail|$bvid';

  static String related(String bvid) => 'related|$bvid';
}
