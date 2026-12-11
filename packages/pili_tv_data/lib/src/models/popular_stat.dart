import 'package:freezed_annotation/freezed_annotation.dart';

part 'popular_stat.freezed.dart';
part 'popular_stat.g.dart';

/// Counters of a popular/recording item.
@freezed
abstract class PopularStat with _$PopularStat {
  const factory PopularStat({
    @JsonKey(name: 'view') @Default(0) int view,
    @JsonKey(name: 'danmaku') @Default(0) int danmaku,
    @JsonKey(name: 'reply') @Default(0) int reply,
    @JsonKey(name: 'like') @Default(0) int like,
  }) = _PopularStat;

  factory PopularStat.fromJson(Map<String, Object?> json) =>
      _$PopularStatFromJson(json);
}
