import 'package:freezed_annotation/freezed_annotation.dart';

import 'video_detail_data.dart';

part 'video_detail_response.freezed.dart';
part 'video_detail_response.g.dart';

/// Envelope returned by `/x/web-interface/view`.
@freezed
abstract class VideoDetailResponse with _$VideoDetailResponse {
  const factory VideoDetailResponse({
    @Default(0) int code,
    @Default('') String message,
    VideoDetailData? data,
  }) = _VideoDetailResponse;

  factory VideoDetailResponse.fromJson(Map<String, Object?> json) =>
      _$VideoDetailResponseFromJson(json);
}
