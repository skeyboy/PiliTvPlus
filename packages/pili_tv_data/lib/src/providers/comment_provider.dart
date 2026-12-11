import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/comment_item.dart';
import '../models/comment_page.dart';
import '../repositories/pili_repository.dart';

part 'comment_provider.g.dart';

/// Comment page for a video, keyed by the numeric `aid` from video detail.
///
/// The repository never throws; watchers only need to handle the `AsyncValue`
/// loading state. `aid <= 0` (offline detail fallback) yields an empty,
/// terminal page without hitting the network.
///
/// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
/// cached while the user moves between detail sections.
@Riverpod(keepAlive: true)
Future<CommentPage> comments(Ref ref, int aid) async {
  if (aid <= 0) {
    return const CommentPage(
      items: <CommentItem>[],
      next: 0,
      isEnd: true,
      total: 0,
    );
  }
  return getIt<PiliRepository>().loadComments(aid: aid);
}
