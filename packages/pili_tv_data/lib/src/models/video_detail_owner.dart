import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_detail_owner.freezed.dart';
part 'video_detail_owner.g.dart';

/// Uploader information embedded in a video detail response.
@freezed
abstract class VideoDetailOwner with _$VideoDetailOwner {
  const factory VideoDetailOwner({
    @Default(0) int mid,
    @Default('') String name,
    @Default('') String face,
  }) = _VideoDetailOwner;

  factory VideoDetailOwner.fromJson(Map<String, Object?> json) =>
      _$VideoDetailOwnerFromJson(json);
}
