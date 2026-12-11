import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'detail_provider.g.dart';

/// Cached detail payload for a single bvid, loaded from the repository
/// registered in the shared get_it container by `configureDataDependencies()`.
///
/// [keepAlive] preserves the previous non-autoDispose behaviour so switching
/// between nested detail sections never re-fetches the payload.
@Riverpod(keepAlive: true)
Future<VideoDetailModel> detail(Ref ref, String bvid) async {
  return getIt<PiliRepository>().loadDetail(bvid);
}
