import 'package:freezed_annotation/freezed_annotation.dart';

import 'popular_data.dart';

part 'popular_response.freezed.dart';
part 'popular_response.g.dart';

/// Top-level Bilibili web API response envelope.
@freezed
abstract class PopularResponse with _$PopularResponse {
  const factory PopularResponse({
    @JsonKey(name: 'code') @Default(0) int code,
    @JsonKey(name: 'message') @Default('') String message,
    @JsonKey(name: 'data') PopularData? data,
  }) = _PopularResponse;

  factory PopularResponse.fromJson(Map<String, Object?> json) =>
      _$PopularResponseFromJson(json);
}
