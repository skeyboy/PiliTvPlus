import 'package:freezed_annotation/freezed_annotation.dart';

import 'popular_item.dart';

part 'popular_data.freezed.dart';
part 'popular_data.g.dart';

/// `data` envelope shared by popular/ranking/recommend responses.
@freezed
abstract class PopularData with _$PopularData {
  const factory PopularData({
    @JsonKey(name: 'list') @Default(<PopularItem>[]) List<PopularItem> list,
  }) = _PopularData;

  factory PopularData.fromJson(Map<String, Object?> json) =>
      _$PopularDataFromJson(json);
}
