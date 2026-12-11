import 'package:freezed_annotation/freezed_annotation.dart';

import 'popular_item.dart';

part 'related_response.freezed.dart';
part 'related_response.g.dart';

/// Envelope returned by `/x/web-interface/archive/related`.
///
/// Unlike the feed endpoints, `data` is the list itself rather than an object
/// wrapping a `list` field.
@freezed
abstract class RelatedResponse with _$RelatedResponse {
  const factory RelatedResponse({
    @Default(0) int code,
    @Default('') String message,
    @Default(<PopularItem>[]) List<PopularItem> data,
  }) = _RelatedResponse;

  factory RelatedResponse.fromJson(Map<String, Object?> json) =>
      _$RelatedResponseFromJson(json);
}
