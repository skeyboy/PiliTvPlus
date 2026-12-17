import 'package:drift/drift.dart';

import 'db/app_database.dart';
import 'models.dart';

/// Snapshot shown by the TV account centre's cache-management section.
class CacheStats {
  const CacheStats({
    this.feedPages = 0,
    this.videos = 0,
    this.details = 0,
    this.commentPages = 0,
    this.jsonEntries = 0,
    this.lastUpdated,
  });

  final int feedPages;
  final int videos;
  final int details;
  final int commentPages;
  final int jsonEntries;
  final DateTime? lastUpdated;

  int get totalEntries =>
      feedPages + videos + details + commentPages + jsonEntries;
}

/// High-level, normalized cache access used by the data layer.
///
/// Every write is transactional: a feed page is never left half-written, and
/// repeated videos are upserted by `bvid` so their secondary fields (views,
/// danmaku, ...) are refreshed in place instead of being lost to a stale
/// whole-page overwrite.
class CacheStore {
  CacheStore(this._db);

  final AppDatabase _db;

  // ------------------------------------------------------------------
  // Feed pages
  // ------------------------------------------------------------------

  /// Reads one cached feed page with its cards in API order.
  Future<CachedFeedPage?> readFeed(String feedKey, int page) async {
    final FeedMetaData? meta =
        await (_db.select(_db.feedMeta)
              ..where((t) => t.feedKey.equals(feedKey) & t.page.equals(page)))
            .getSingleOrNull();
    if (meta == null) return null;

    final query =
        _db.select(_db.feedItems).join([
            innerJoin(
              _db.videoCards,
              _db.videoCards.bvid.equalsExp(_db.feedItems.bvid),
            ),
          ])
          ..where(
            _db.feedItems.feedKey.equals(feedKey) &
                _db.feedItems.page.equals(page),
          )
          ..orderBy([OrderingTerm.asc(_db.feedItems.position)]);

    final List<TypedResult> rows = await query.get();
    final List<CachedVideoCard> cards = <CachedVideoCard>[
      for (final TypedResult row in rows)
        _cardFromRow(row.readTable(_db.videoCards)),
    ];

    return CachedFeedPage(
      items: cards,
      page: page,
      hasMore: meta.hasMore,
      updatedAt: DateTime.fromMillisecondsSinceEpoch(meta.updatedAt),
    );
  }

  /// Writes one feed page. Cards are upserted by `bvid`, then the page's
  /// ordered association is replaced atomically.
  Future<void> writeFeed({
    required String feedKey,
    required int page,
    required List<CachedVideoCard> items,
    required bool hasMore,
    DateTime? now,
  }) async {
    final int timestamp = (now ?? DateTime.now()).millisecondsSinceEpoch;
    await _db.transaction(() async {
      await _upsertCards(items, timestamp);

      await (_db.delete(
        _db.feedItems,
      )..where((t) => t.feedKey.equals(feedKey) & t.page.equals(page))).go();

      if (items.isNotEmpty) {
        await _db.batch(
          (batch) => batch.insertAll(_db.feedItems, <FeedItemsCompanion>[
            for (int i = 0; i < items.length; i++)
              FeedItemsCompanion.insert(
                feedKey: feedKey,
                page: page,
                position: i,
                bvid: items[i].bvid,
              ),
          ]),
        );
      }

      await _db
          .into(_db.feedMeta)
          .insertOnConflictUpdate(
            FeedMetaCompanion.insert(
              feedKey: feedKey,
              page: page,
              hasMore: Value(hasMore),
              updatedAt: timestamp,
            ),
          );
    });
  }

  /// Returns the freshest `updatedAt` across all cached pages of a feed key,
  /// or `null` when nothing is cached. Handy for TTL decisions.
  Future<DateTime?> feedLastUpdated(String feedKey) async {
    final FeedMetaData? meta =
        await (_db.select(_db.feedMeta)
              ..where((t) => t.feedKey.equals(feedKey))
              ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])
              ..limit(1))
            .getSingleOrNull();
    return meta == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(meta.updatedAt);
  }

  // ------------------------------------------------------------------
  // Video details
  // ------------------------------------------------------------------

  Future<CachedJson?> readDetail(String bvid) async {
    final VideoDetail? row = await (_db.select(
      _db.videoDetails,
    )..where((t) => t.bvid.equals(bvid))).getSingleOrNull();
    return row == null
        ? null
        : CachedJson(
            payload: row.payload,
            updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
          );
  }

  Future<void> writeDetail(String bvid, String payload, {DateTime? now}) async {
    await _db
        .into(_db.videoDetails)
        .insertOnConflictUpdate(
          VideoDetailsCompanion.insert(
            bvid: bvid,
            payload: payload,
            updatedAt: (now ?? DateTime.now()).millisecondsSinceEpoch,
          ),
        );
  }

  // ------------------------------------------------------------------
  // Comment pages
  // ------------------------------------------------------------------

  Future<CachedJson?> readCommentPage(int aid, int next) async {
    final CommentPage? row = await (_db.select(
      _db.commentPages,
    )..where((t) => t.aid.equals(aid) & t.next.equals(next))).getSingleOrNull();
    return row == null
        ? null
        : CachedJson(
            payload: row.payload,
            updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
          );
  }

  Future<void> writeCommentPage(
    int aid,
    int next,
    String payload, {
    DateTime? now,
  }) async {
    await _db
        .into(_db.commentPages)
        .insertOnConflictUpdate(
          CommentPagesCompanion.insert(
            aid: aid,
            next: next,
            payload: payload,
            updatedAt: (now ?? DateTime.now()).millisecondsSinceEpoch,
          ),
        );
  }

  // ------------------------------------------------------------------
  // Generic JSON entries (categories, subcategories, related rails, ...)
  // ------------------------------------------------------------------

  Future<CachedJson?> readJson(String key) async {
    final JsonEntry? row = await (_db.select(
      _db.jsonEntries,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row == null
        ? null
        : CachedJson(
            payload: row.payload,
            updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
          );
  }

  Future<void> writeJson(String key, String payload, {DateTime? now}) async {
    await _db
        .into(_db.jsonEntries)
        .insertOnConflictUpdate(
          JsonEntriesCompanion.insert(
            key: key,
            payload: payload,
            updatedAt: (now ?? DateTime.now()).millisecondsSinceEpoch,
          ),
        );
  }

  // ------------------------------------------------------------------
  // Maintenance
  // ------------------------------------------------------------------

  /// Row counts and freshest write across every cache table.
  Future<CacheStats> stats() async {
    final QueryRow row = await _db.customSelect('''
SELECT
  (SELECT COUNT(*) FROM feed_meta) AS feed_pages,
  (SELECT COUNT(*) FROM video_cards) AS videos,
  (SELECT COUNT(*) FROM video_details) AS details,
  (SELECT COUNT(*) FROM comment_pages) AS comment_pages,
  (SELECT COUNT(*) FROM json_entries) AS json_entries,
  (
    SELECT MAX(updated_at) FROM (
      SELECT updated_at FROM feed_meta
      UNION ALL SELECT updated_at FROM video_cards
      UNION ALL SELECT updated_at FROM video_details
      UNION ALL SELECT updated_at FROM comment_pages
      UNION ALL SELECT updated_at FROM json_entries
    )
  ) AS latest
''').getSingle();
    final int? latest = row.readNullable<int>('latest');
    return CacheStats(
      feedPages: row.read<int>('feed_pages'),
      videos: row.read<int>('videos'),
      details: row.read<int>('details'),
      commentPages: row.read<int>('comment_pages'),
      jsonEntries: row.read<int>('json_entries'),
      lastUpdated: latest == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(latest),
    );
  }

  /// Deletes every cached row. Kept for settings / logout flows and tests.
  Future<void> clear() async {
    await _db.transaction(() async {
      await _db.delete(_db.feedItems).go();
      await _db.delete(_db.feedMeta).go();
      await _db.delete(_db.videoCards).go();
      await _db.delete(_db.videoDetails).go();
      await _db.delete(_db.commentPages).go();
      await _db.delete(_db.jsonEntries).go();
    });
  }

  // ------------------------------------------------------------------
  // Internals
  // ------------------------------------------------------------------

  Future<void> _upsertCards(List<CachedVideoCard> items, int timestamp) async {
    if (items.isEmpty) return;
    await _db.batch(
      (batch) =>
          batch.insertAllOnConflictUpdate(_db.videoCards, <VideoCardsCompanion>[
            for (final CachedVideoCard card in items)
              VideoCardsCompanion.insert(
                bvid: card.bvid,
                title: card.title,
                coverUrl: card.coverUrl,
                author: card.author,
                badge: Value(card.badge),
                durationSeconds: Value(card.durationSeconds),
                viewCount: Value(card.viewCount),
                danmakuCount: Value(card.danmakuCount),
                updatedAt: timestamp,
              ),
          ]),
    );
  }

  CachedVideoCard _cardFromRow(VideoCard row) => CachedVideoCard(
    bvid: row.bvid,
    title: row.title,
    coverUrl: row.coverUrl,
    author: row.author,
    badge: row.badge,
    durationSeconds: row.durationSeconds,
    viewCount: row.viewCount,
    danmakuCount: row.danmakuCount,
  );
}

/// Pure merge helpers. Kept free of database / model dependencies so they can
/// be unit-tested in isolation and reused by repository streams.
abstract final class CacheMerger {
  /// Merges a cached page with a freshly fetched network page.
  ///
  /// - Network items come first, in network order, using fresh field values.
  /// - Cached-only videos are appended afterwards so a shorter/refused network
  ///   page never makes already-visible content vanish.
  /// - Duplicate `bvid`s are collapsed; the network copy wins.
  static List<CachedVideoCard> mergeCards(
    List<CachedVideoCard> cached,
    List<CachedVideoCard> network,
  ) {
    final Set<String> seen = <String>{};
    final List<CachedVideoCard> merged = <CachedVideoCard>[];
    for (final CachedVideoCard card in network) {
      if (card.bvid.isEmpty || !seen.add(card.bvid)) continue;
      merged.add(card);
    }
    for (final CachedVideoCard card in cached) {
      if (card.bvid.isEmpty || !seen.add(card.bvid)) continue;
      merged.add(card);
    }
    return merged;
  }

  /// Whether cached data is still fresh enough to be shown without a network
  /// refresh. `null` (nothing cached) is always stale.
  static bool isFresh(DateTime? updatedAt, Duration ttl, {DateTime? now}) {
    if (updatedAt == null) return false;
    final DateTime at = now ?? DateTime.now();
    return at.difference(updatedAt) <= ttl && !at.isBefore(updatedAt);
  }
}
