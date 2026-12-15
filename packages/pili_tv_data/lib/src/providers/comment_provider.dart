import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/comment_item.dart';
import '../models/comment_page.dart';
import '../repositories/pili_repository.dart';

part 'comment_provider.g.dart';

/// Comment page stream for a video, keyed by the numeric `aid` from detail.
///
/// Emits a cached page first, then the fresh network page. `aid <= 0` (offline
/// detail fallback) yields an empty, terminal page without hitting the cache
/// or network. Consumers use `AsyncValue.when`, identical for StreamProvider.
///
/// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
/// cached while the user moves between detail sections.
@Riverpod(keepAlive: true)
Stream<CommentPage> comments(Ref ref, int aid) async* {
  if (aid <= 0) {
    yield const CommentPage(
      items: <CommentItem>[],
      next: 0,
      isEnd: true,
      total: 0,
    );
    return;
  }
  yield* getIt<PiliRepository>().watchComments(aid: aid);
}
