import 'package:freezed_annotation/freezed_annotation.dart';

part 'play_url_data.freezed.dart';
part 'play_url_data.g.dart';

/// One progressive MP4 segment returned by `/x/player/playurl`.
@freezed
abstract class PlayUrlSegment with _$PlayUrlSegment {
  const factory PlayUrlSegment({
    @Default('') String url,
    @JsonKey(name: 'backup_url') @Default(<String>[]) List<String> backupUrl,
    @Default(0) int length,
    @Default(0) int order,
  }) = _PlayUrlSegment;

  factory PlayUrlSegment.fromJson(Map<String, Object?> json) =>
      _$PlayUrlSegmentFromJson(json);
}

/// One DASH representation returned by `/x/player/playurl` with `fnval=16`.
@freezed
abstract class PlayUrlDashStream with _$PlayUrlDashStream {
  const factory PlayUrlDashStream({
    @Default(0) int id,
    @JsonKey(name: 'base_url', readValue: _readBaseUrl)
    @Default('')
    String baseUrl,
    @JsonKey(name: 'backup_url', readValue: _readBackupUrl)
    @Default(<String>[])
    List<String> backupUrl,
    @Default(0) int bandwidth,
    @JsonKey(name: 'mime_type', readValue: _readMimeType)
    @Default('')
    String mimeType,
    @Default('') String codecs,
    @Default(0) int width,
    @Default(0) int height,
    @JsonKey(name: 'frame_rate', readValue: _readFrameRate)
    @Default('')
    String frameRate,
  }) = _PlayUrlDashStream;

  factory PlayUrlDashStream.fromJson(Map<String, Object?> json) =>
      _$PlayUrlDashStreamFromJson(json);
}

// Bili's playurl payload mirrors every DASH field in both snake_case and
// camelCase; accept either so a backend that only sends one still parses.
Object? _readBaseUrl(Map json, String key) => json[key] ?? json['baseUrl'];
Object? _readBackupUrl(Map json, String key) => json[key] ?? json['backupUrl'];
Object? _readMimeType(Map json, String key) => json[key] ?? json['mimeType'];
Object? _readFrameRate(Map json, String key) => json[key] ?? json['frameRate'];

/// DASH video/audio representation lists for one video part.
@freezed
abstract class PlayUrlDash with _$PlayUrlDash {
  const factory PlayUrlDash({
    @Default(<PlayUrlDashStream>[]) List<PlayUrlDashStream> video,
    @Default(<PlayUrlDashStream>[]) List<PlayUrlDashStream> audio,
  }) = _PlayUrlDash;

  factory PlayUrlDash.fromJson(Map<String, Object?> json) =>
      _$PlayUrlDashFromJson(json);
}

/// `data` payload of `/x/player/playurl`.
///
/// `durl` is populated for progressive MP4 (`fnval=0`); `dash` is populated for
/// separate video/audio streams (`fnval=16`).
@freezed
abstract class PlayUrlData with _$PlayUrlData {
  const factory PlayUrlData({
    @Default(0) int quality,
    @Default(0) int timelength,
    @Default(<PlayUrlSegment>[]) List<PlayUrlSegment> durl,
    PlayUrlDash? dash,
    @JsonKey(name: 'accept_quality') @Default(<int>[]) List<int> acceptQuality,
  }) = _PlayUrlData;

  factory PlayUrlData.fromJson(Map<String, Object?> json) =>
      _$PlayUrlDataFromJson(json);
}
