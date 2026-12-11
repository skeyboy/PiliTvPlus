import 'package:freezed_annotation/freezed_annotation.dart';

import 'region_data.dart';

part 'region_response.freezed.dart';
part 'region_response.g.dart';

/// Top-level Bilibili web API response envelope for the region feed.
@freezed
abstract class RegionResponse with _$RegionResponse {
  const factory RegionResponse({
    @JsonKey(name: 'code') @Default(0) int code,
    @JsonKey(name: 'message') @Default('') String message,
    @JsonKey(name: 'data') RegionData? data,
  }) = _RegionResponse;

  factory RegionResponse.fromJson(Map<String, Object?> json) =>
      _$RegionResponseFromJson(json);
}
