import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart' as tables;

part 'app_database.g.dart';

/// Drift database for the offline cache.
///
/// All cache modules talk to this single database. Tables are deliberately
/// small and normalized; see [tables.VideoCards] for why cards are not embedded
/// as JSON.
@DriftDatabase(
  tables: [
    tables.VideoCards,
    tables.FeedItems,
    tables.FeedMeta,
    tables.VideoDetails,
    tables.CommentPages,
    tables.JsonEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// [executor] is injectable so tests can use an in-memory database.
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  /// Bump this whenever a table column is added/removed/renamed. Migration is
  /// handled in [migration]; drift's schema verifier fails loudly in dev if a
  /// change is made without a matching version bump.
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      // Versioned, forward-only migrations. Each schema change gets its own
      // guarded step so a user several versions behind is upgraded in order.
      // Example for a future v2:
      //   if (from < 2) await m.addColumn(videoCards, videoCards.someNewColumn);
      //
      // Currently at schemaVersion 1 — no destructive steps yet. The scaffold
      // below is intentionally a no-op but documents the contract.
      if (from < 1 && to >= 1) {
        // Base schema is created by `onCreate` for fresh installs. Upgrades
        // from a pre-cache install do not exist, so nothing to migrate.
      }
    },
    beforeOpen: (OpeningDetails details) async {
      // PRAGMAs applied on every open (including migrations). WAL balances
      // durability with the frequent small writes the cache performs; the
      // busy timeout avoids "database is locked" when reads race writes.
      await customStatement('PRAGMA journal_mode = WAL');
      await customStatement('PRAGMA busy_timeout = 5000');
    },
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'pili_tv_cache',
      native: const DriftNativeOptions(
        // App support dir is private and survives app updates (unlike the
        // cache dir), which is exactly what a persistent cache wants.
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }

  /// Kept for parity/testing on non-Flutter hosts; unused by the app, which
  /// relies on [driftDatabase] above for the correct per-platform location.
  static QueryExecutor openConnectionForDirectory(Directory directory) {
    return NativeDatabase.createInBackground(
      File(p.join(directory.path, 'pili_tv_cache.sqlite')),
    );
  }
}
