import 'package:freezed_annotation/freezed_annotation.dart';

part 'reply_response.freezed.dart';
part 'reply_response.g.dart';

/// Response shell for `/x/v2/reply/main`.
@freezed
abstract class ReplyResponse with _$ReplyResponse {
  const factory ReplyResponse({
    @Default(0) int code,
    @Default('') String message,
    ReplyData? data,
  }) = _ReplyResponse;

  factory ReplyResponse.fromJson(Map<String, Object?> json) =>
      _$ReplyResponseFromJson(json);
}

/// `data` payload of `/x/v2/reply/main`.
@freezed
abstract class ReplyData with _$ReplyData {
  const factory ReplyData({
    @Default(ReplyCursor()) ReplyCursor cursor,
    @Default(<ReplyItem>[]) List<ReplyItem> replies,
  }) = _ReplyData;

  factory ReplyData.fromJson(Map<String, Object?> json) =>
      _$ReplyDataFromJson(json);
}

/// Pagination cursor for `/x/v2/reply/main`.
@freezed
abstract class ReplyCursor with _$ReplyCursor {
  const factory ReplyCursor({
    @Default(0) int next,
    @JsonKey(name: 'is_end') @Default(true) bool isEnd,
    @JsonKey(name: 'all_count') @Default(0) int allCount,
  }) = _ReplyCursor;

  factory ReplyCursor.fromJson(Map<String, Object?> json) =>
      _$ReplyCursorFromJson(json);
}

/// Minimal comment payload from a `data.replies[]` item.
@freezed
abstract class ReplyItem with _$ReplyItem {
  const factory ReplyItem({
    @Default(0) int rpid,
    @Default(ReplyMember()) ReplyMember member,
    @Default(ReplyContent()) ReplyContent content,
    @Default(0) int like,
    @Default(0) int rcount,
    @Default(0) int ctime,
  }) = _ReplyItem;

  factory ReplyItem.fromJson(Map<String, Object?> json) =>
      _$ReplyItemFromJson(json);
}

/// Author fields used by [ReplyItem].
@freezed
abstract class ReplyMember with _$ReplyMember {
  const factory ReplyMember({
    @Default('') String uname,
    @Default('') String avatar,
  }) = _ReplyMember;

  factory ReplyMember.fromJson(Map<String, Object?> json) =>
      _$ReplyMemberFromJson(json);
}

/// Text fields used by [ReplyItem].
@freezed
abstract class ReplyContent with _$ReplyContent {
  const factory ReplyContent({
    @Default('') String message,
  }) = _ReplyContent;

  factory ReplyContent.fromJson(Map<String, Object?> json) =>
      _$ReplyContentFromJson(json);
}
