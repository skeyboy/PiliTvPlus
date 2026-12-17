import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';

/// Snapshot of the SQLite content cache shown in the account centre.
final cacheStatsProvider = FutureProvider<CacheStats>(
  (Ref ref) => getIt<CacheStore>().stats(),
);
