import 'package:freezed_annotation/freezed_annotation.dart';

import 'nav_stat.dart';

part 'nav_stat_response.freezed.dart';
part 'nav_stat_response.g.dart';

/// Envelope returned by `/x/web-interface/nav/stat`.
@freezed
abstract class NavStatResponse with _$NavStatResponse {
  const factory NavStatResponse({
    @Default(0) int code,
    @Default('') String message,
    NavStat? data,
  }) = _NavStatResponse;

  factory NavStatResponse.fromJson(Map<String, Object?> json) =>
      _$NavStatResponseFromJson(json);
}
