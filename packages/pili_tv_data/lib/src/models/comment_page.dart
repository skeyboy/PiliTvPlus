import 'package:freezed_annotation/freezed_annotation.dart';

import 'comment_item.dart';

part 'comment_page.freezed.dart';
part 'comment_page.g.dart';

/// One page of comments plus the cursor needed to fetch the next page.
@freezed
abstract class CommentPage with _$CommentPage {
  const factory CommentPage({
    @Default(<CommentItem>[]) List<CommentItem> items,
    @Default(0) int next,
    @Default(true) bool isEnd,
    @Default(0) int total,
  }) = _CommentPage;

  factory CommentPage.fromJson(Map<String, Object?> json) =>
      _$CommentPageFromJson(json);
}
