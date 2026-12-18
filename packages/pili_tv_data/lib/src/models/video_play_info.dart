import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_play_info.freezed.dart';
part 'video_play_info.g.dart';

/// UI-facing playback payload.
///
/// Progressive MP4 uses [url]. DASH uses [url] for the video-only stream and
/// [audioUrl] for its separate audio track; the player keeps both on one clock.
@freezed
abstract class VideoPlayInfo with _$VideoPlayInfo {
  const factory VideoPlayInfo({
    required String url,
    @Default(<String>[]) List<String> backupUrls,
    @Default(0) int quality,
    @Default(0) int durationSeconds,
    @Default('') String audioUrl,
    @Default(<String>[]) List<String> audioBackupUrls,
    @Default(false) bool isDash,
  }) = _VideoPlayInfo;

  factory VideoPlayInfo.fromJson(Map<String, Object?> json) =>
      _$VideoPlayInfoFromJson(json);
}
