import 'package:freezed_annotation/freezed_annotation.dart';

import 'video_card_model.dart';

part 'feed_page.freezed.dart';
part 'feed_page.g.dart';

/// One page of feed cards returned by the repository.
@freezed
abstract class FeedPage with _$FeedPage {
  const factory FeedPage({
    required List<VideoCardModel> items,
    required int page,
    required bool hasMore,
  }) = _FeedPage;

  factory FeedPage.fromJson(Map<String, Object?> json) =>
      _$FeedPageFromJson(json);
}
