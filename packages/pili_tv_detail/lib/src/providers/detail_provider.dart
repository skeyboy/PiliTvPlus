library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';

/// Cached detail payload for a single bvid, loaded from the repository
/// registered in the shared get_it container by `configureDataDependencies()`.
final detailProvider = FutureProvider.family<VideoDetailModel, String>((
  Ref ref,
  String bvid,
) async {
  return getIt<PiliRepository>().loadDetail(bvid);
});
