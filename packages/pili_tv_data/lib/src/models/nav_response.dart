import 'package:freezed_annotation/freezed_annotation.dart';

import 'nav_data.dart';

part 'nav_response.freezed.dart';
part 'nav_response.g.dart';

/// Envelope returned by `/x/web-interface/nav`.
@freezed
abstract class NavResponse with _$NavResponse {
  const factory NavResponse({
    @Default(0) int code,
    @Default('') String message,
    NavData? data,
  }) = _NavResponse;

  factory NavResponse.fromJson(Map<String, Object?> json) =>
      _$NavResponseFromJson(json);
}
