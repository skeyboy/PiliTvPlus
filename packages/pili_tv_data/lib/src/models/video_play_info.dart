import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_play_info.freezed.dart';
part 'video_play_info.g.dart';

/// UI-facing playback payload: one primary stream URL plus CDN mirrors.
///
/// The player only needs a progressive MP4 URL, so quality descriptors and the
/// DASH manifest are flattened away here.
@freezed
abstract class VideoPlayInfo with _$VideoPlayInfo {
  const factory VideoPlayInfo({
    required String url,
    @Default(<String>[]) List<String> backupUrls,
    @Default(0) int quality,
    @Default(0) int durationSeconds,
  }) = _VideoPlayInfo;

  factory VideoPlayInfo.fromJson(Map<String, Object?> json) =>
      _$VideoPlayInfoFromJson(json);
}
