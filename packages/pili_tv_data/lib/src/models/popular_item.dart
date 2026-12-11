import 'package:freezed_annotation/freezed_annotation.dart';

import 'popular_owner.dart';
import 'popular_stat.dart';

part 'popular_item.freezed.dart';
part 'popular_item.g.dart';

/// One entry of `data.list` returned by the Bilibili web feed endpoints.
@freezed
abstract class PopularItem with _$PopularItem {
  const factory PopularItem({
    @JsonKey(name: 'bvid') @Default('') String bvid,
    @JsonKey(name: 'pic') @Default('') String pic,
    @JsonKey(name: 'title') @Default('') String title,
    @JsonKey(name: 'owner') @Default(PopularOwner()) PopularOwner owner,
    @JsonKey(name: 'stat') @Default(PopularStat()) PopularStat stat,
    @JsonKey(name: 'duration') @Default(0) int duration,
    @JsonKey(name: 'pubdate') @Default(0) int pubdate,
    // Region hint used by the sidebar online category loader.
    @JsonKey(name: 'tid') @Default(0) int tid,
    @JsonKey(name: 'tname') @Default('') String tname,
    // The web API occasionally returns a map like {'content': '...'} here.
    @JsonKey(name: 'rcmd_reason') Object? rcmdReason,
  }) = _PopularItem;

  factory PopularItem.fromJson(Map<String, Object?> json) =>
      _$PopularItemFromJson(json);
}
