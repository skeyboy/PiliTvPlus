import 'package:freezed_annotation/freezed_annotation.dart';

import 'video_card_model.dart';
import 'video_season.dart';

part 'video_detail_model.freezed.dart';
part 'video_detail_model.g.dart';

/// UI-facing video detail model consumed by the detail page.
@freezed
abstract class VideoDetailModel with _$VideoDetailModel {
  const factory VideoDetailModel({
    @Default(0) int aid,
    required String bvid,
    required String title,
    required String coverUrl,
    required String author,

    /// First part id — the handle the playurl endpoint needs to resolve a
    /// stream. `0` means the detail could not be resolved online.
    @Default(0) int cid,
    @Default('') String description,
    @Default(0) int durationSeconds,
    @Default(0) int viewCount,
    @Default(0) int danmakuCount,
    @Default(0) int likeCount,
    @Default(<VideoCardModel>[]) List<VideoCardModel> related,

    /// UP-owner collection this video belongs to, flattened into episodes.
    /// Empty when the upload is not part of a season.
    @Default('') String seasonTitle,
    @Default(<VideoSeasonEpisode>[]) List<VideoSeasonEpisode> episodes,
  }) = _VideoDetailModel;

  factory VideoDetailModel.fromJson(Map<String, Object?> json) =>
      _$VideoDetailModelFromJson(json);
}
