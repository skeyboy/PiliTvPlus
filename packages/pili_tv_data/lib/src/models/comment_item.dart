import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_item.freezed.dart';
part 'comment_item.g.dart';

/// UI-facing comment item shown under the video player.
@freezed
abstract class CommentItem with _$CommentItem {
  const factory CommentItem({
    @Default(0) int id,
    @Default('') String author,
    @Default('') String avatarUrl,
    @Default('') String content,
    @Default(0) int likeCount,
    @Default(0) int replyCount,
    @Default(0) int createdAt,
  }) = _CommentItem;

  factory CommentItem.fromJson(Map<String, Object?> json) =>
      _$CommentItemFromJson(json);
}
