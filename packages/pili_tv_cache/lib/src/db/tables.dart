import 'package:drift/drift.dart';

/// Normalized video-card table.
///
/// One row per `bvid`. Keeping cards in their own table (instead of embedding
/// them in a JSON feed blob) is what makes incremental updates possible: when
/// a later network page returns the same video with a fresher view count, we
/// upsert this single row by primary key instead of overwriting an entire
/// cached page — so secondary data from other feeds is never clobbered with
/// stale values.
class VideoCards extends Table {
  TextColumn get bvid => text()();
  TextColumn get title => text()();
  TextColumn get coverUrl => text()();
  TextColumn get author => text()();
  TextColumn get badge => text().withDefault(const Constant(''))();
  IntColumn get durationSeconds => integer().withDefault(const Constant(0))();
  IntColumn get viewCount => integer().withDefault(const Constant(0))();
  IntColumn get danmakuCount => integer().withDefault(const Constant(0))();

  /// epoch milliseconds of the last time this row was refreshed.
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {bvid};
}

/// Ordered association between a feed key and its video cards.
///
/// `feedKey` is a stable logical key, e.g. `feed|recommend`, `feed|ranking`,
/// `category|1|0`, `category|1|25`. `position` preserves API order so a cached
/// page can be rebuilt byte-for-byte in the same sequence.
class FeedItems extends Table {
  TextColumn get feedKey => text()();
  IntColumn get page => integer()();
  IntColumn get position => integer()();
  TextColumn get bvid => text().references(VideoCards, #bvid, onDelete: KeyAction.cascade)();

  @override
  Set<Column> get primaryKey => {feedKey, page, position};
}

/// Per-(feedKey,page) metadata: enough to know whether a cached page exists,
/// whether more pages are available and how fresh it is.
class FeedMeta extends Table {
  TextColumn get feedKey => text()();
  IntColumn get page => integer()();
  BoolColumn get hasMore => boolean().withDefault(const Constant(true))();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {feedKey, page};
}

/// Cached video detail payload, stored as JSON of `VideoDetailModel`.
/// Keyed by `bvid` so detail pages survive across restarts.
class VideoDetails extends Table {
  TextColumn get bvid => text()();
  TextColumn get payload => text()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {bvid};
}

/// Paginated comment cache keyed by (aid, next cursor).
class CommentPages extends Table {
  IntColumn get aid => integer()();
  IntColumn get next => integer()();
  TextColumn get payload => text()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {aid, next};
}

/// Generic JSON cache for small list-like payloads that do not need
/// normalization: sidebar categories, second-level regions, related rails.
class JsonEntries extends Table {
  TextColumn get key => text()();
  TextColumn get payload => text()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {key};
}
