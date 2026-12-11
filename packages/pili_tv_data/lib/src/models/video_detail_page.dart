import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_detail_page.freezed.dart';
part 'video_detail_page.g.dart';

/// A single part/page of a multi-part video.
@freezed
abstract class VideoDetailPage with _$VideoDetailPage {
  const factory VideoDetailPage({
    @Default(0) int cid,
    @Default(0) int page,
    @Default('') String part,
    @Default(0) int duration,
  }) = _VideoDetailPage;

  factory VideoDetailPage.fromJson(Map<String, Object?> json) =>
      _$VideoDetailPageFromJson(json);
}
