import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'detail_provider.g.dart';

/// Detail payload stream for a single bvid, loaded from the cache-aware
/// repository registered by `configureDataDependencies()`.
///
/// Emits the cached detail first and then the fresh network detail, so the page
/// renders instantly on a cold start and updates in place. The UI consumes an
/// `AsyncValue` via `when`, which is identical for a StreamProvider.
///
/// [keepAlive] preserves the previous non-autoDispose behaviour so switching
/// between nested detail sections never re-subscribes unnecessarily.
@Riverpod(keepAlive: true)
Stream<VideoDetailModel> detail(Ref ref, String bvid) {
  return getIt<PiliRepository>().watchDetail(bvid);
}
