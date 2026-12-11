import 'package:freezed_annotation/freezed_annotation.dart';

part 'nav_stat.freezed.dart';
part 'nav_stat.g.dart';

/// Relationship counters of `/x/web-interface/nav/stat`.
@freezed
abstract class NavStat with _$NavStat {
  const factory NavStat({
    @Default(0) int following,
    @Default(0) int follower,
    @JsonKey(name: 'dynamic_count') @Default(0) int dynamicCount,
  }) = _NavStat;

  factory NavStat.fromJson(Map<String, Object?> json) =>
      _$NavStatFromJson(json);
}
