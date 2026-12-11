import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_detail_stat.freezed.dart';
part 'video_detail_stat.g.dart';

/// Counters embedded in a video detail response.
@freezed
abstract class VideoDetailStat with _$VideoDetailStat {
  const factory VideoDetailStat({
    @Default(0) int view,
    @Default(0) int danmaku,
    @Default(0) int reply,
    @Default(0) int like,
    @Default(0) int coin,
    @Default(0) int favorite,
    @Default(0) int share,
  }) = _VideoDetailStat;

  factory VideoDetailStat.fromJson(Map<String, Object?> json) =>
      _$VideoDetailStatFromJson(json);
}
