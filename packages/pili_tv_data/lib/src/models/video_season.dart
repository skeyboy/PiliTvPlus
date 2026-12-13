import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_season.freezed.dart';
part 'video_season.g.dart';

/// One episode of a UP-owner collection (`ugc_season.episodes`).
///
/// An episode is a *separate video* with its own [bvid] and [cid], so picking
/// one switches the detail page to that video (rather than seeking inside a
/// multi-part upload).
@freezed
abstract class VideoSeasonEpisode with _$VideoSeasonEpisode {
  const factory VideoSeasonEpisode({
    @Default('') String bvid,
    @Default(0) int aid,
    @Default(0) int cid,
    @Default('') String title,
    @JsonKey(name: 'cover') @Default('') String coverUrl,
    @JsonKey(name: 'duration') @Default(0) int durationSeconds,
    /// One-based position inside the season, used as the episode number.
    @Default(0) int index,
  }) = _VideoSeasonEpisode;

  factory VideoSeasonEpisode.fromJson(Map<String, Object?> json) =>
      _$VideoSeasonEpisodeFromJson(json);
}

/// A section of a collection. Sections are flattened by the repository: a TV
/// remote wants one flat list of episodes, not nested chapters.
@freezed
abstract class VideoSeasonSection with _$VideoSeasonSection {
  const factory VideoSeasonSection({
    @Default(<VideoSeasonEpisode>[]) List<VideoSeasonEpisode> episodes,
  }) = _VideoSeasonSection;

  factory VideoSeasonSection.fromJson(Map<String, Object?> json) =>
      _$VideoSeasonSectionFromJson(json);
}

/// `data.ugc_season` from `/x/web-interface/view`.
///
/// Absent for regular uploads; present when the video belongs to a UP-owner
/// collection / series. Sections may be empty on some responses, and the
/// repository simply yields no episodes in that case.
@freezed
abstract class VideoSeason with _$VideoSeason {
  const factory VideoSeason({
    @Default(0) int id,
    @Default('') String title,
    @JsonKey(name: 'cover') @Default('') String coverUrl,
    @Default(<VideoSeasonSection>[]) List<VideoSeasonSection> sections,
  }) = _VideoSeason;

  factory VideoSeason.fromJson(Map<String, Object?> json) =>
      _$VideoSeasonFromJson(json);
}
