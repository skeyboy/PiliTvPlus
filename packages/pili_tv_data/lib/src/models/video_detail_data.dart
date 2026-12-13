import 'package:freezed_annotation/freezed_annotation.dart';

import 'video_detail_owner.dart';
import 'video_detail_page.dart';
import 'video_detail_stat.dart';
import 'video_season.dart';

part 'video_detail_data.freezed.dart';
part 'video_detail_data.g.dart';

/// `data` payload of the video detail endpoint.
@freezed
abstract class VideoDetailData with _$VideoDetailData {
  const factory VideoDetailData({
    @Default(0) int aid,
    @Default('') String bvid,
    @Default('') String title,
    @Default('') String pic,
    @Default('') String desc,
    @Default(VideoDetailOwner()) VideoDetailOwner owner,
    @Default(VideoDetailStat()) VideoDetailStat stat,
    @Default(0) int duration,
    @Default(<VideoDetailPage>[]) List<VideoDetailPage> pages,
    /// UP-owner collection this video belongs to; empty when not in one.
    @JsonKey(name: 'ugc_season') @Default(VideoSeason()) VideoSeason season,
  }) = _VideoDetailData;

  factory VideoDetailData.fromJson(Map<String, Object?> json) =>
      _$VideoDetailDataFromJson(json);
}
