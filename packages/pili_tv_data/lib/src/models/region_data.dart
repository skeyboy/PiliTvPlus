import 'package:freezed_annotation/freezed_annotation.dart';

import 'popular_item.dart';

part 'region_data.freezed.dart';
part 'region_data.g.dart';

/// `data` envelope returned by `/x/web-interface/newlist`.
///
/// `page` in that response is an object, not a number, so it is intentionally
/// not mapped: paging state is owned by the caller.
@freezed
abstract class RegionData with _$RegionData {
  const factory RegionData({
    @JsonKey(name: 'archives')
    @Default(<PopularItem>[])
    List<PopularItem> archives,
  }) = _RegionData;

  factory RegionData.fromJson(Map<String, Object?> json) =>
      _$RegionDataFromJson(json);
}
