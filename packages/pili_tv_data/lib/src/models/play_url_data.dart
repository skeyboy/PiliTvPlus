import 'package:freezed_annotation/freezed_annotation.dart';

part 'play_url_data.freezed.dart';
part 'play_url_data.g.dart';

/// One progressive MP4 segment returned by `/x/player/playurl`.
@freezed
abstract class PlayUrlSegment with _$PlayUrlSegment {
  const factory PlayUrlSegment({
    @Default('') String url,
    @JsonKey(name: 'backup_url')
    @Default(<String>[])
    List<String> backupUrl,
    @Default(0) int length,
    @Default(0) int order,
  }) = _PlayUrlSegment;

  factory PlayUrlSegment.fromJson(Map<String, Object?> json) =>
      _$PlayUrlSegmentFromJson(json);
}

/// `data` payload of `/x/player/playurl` when requested with `fnval=0`.
@freezed
abstract class PlayUrlData with _$PlayUrlData {
  const factory PlayUrlData({
    @Default(0) int quality,
    @Default(0) int timelength,
    @Default(<PlayUrlSegment>[]) List<PlayUrlSegment> durl,
  }) = _PlayUrlData;

  factory PlayUrlData.fromJson(Map<String, Object?> json) =>
      _$PlayUrlDataFromJson(json);
}
