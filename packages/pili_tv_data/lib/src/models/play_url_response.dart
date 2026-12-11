import 'package:freezed_annotation/freezed_annotation.dart';

import 'play_url_data.dart';

part 'play_url_response.freezed.dart';
part 'play_url_response.g.dart';

/// Envelope returned by `/x/player/playurl`.
@freezed
abstract class PlayUrlResponse with _$PlayUrlResponse {
  const factory PlayUrlResponse({
    @Default(0) int code,
    @Default('') String message,
    PlayUrlData? data,
  }) = _PlayUrlResponse;

  factory PlayUrlResponse.fromJson(Map<String, Object?> json) =>
      _$PlayUrlResponseFromJson(json);
}
