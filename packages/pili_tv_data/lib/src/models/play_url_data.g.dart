// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'play_url_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlayUrlSegment _$PlayUrlSegmentFromJson(Map<String, dynamic> json) =>
    _PlayUrlSegment(
      url: json['url'] as String? ?? '',
      backupUrl:
          (json['backup_url'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      length: (json['length'] as num?)?.toInt() ?? 0,
      order: (json['order'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PlayUrlSegmentToJson(_PlayUrlSegment instance) =>
    <String, dynamic>{
      'url': instance.url,
      'backup_url': instance.backupUrl,
      'length': instance.length,
      'order': instance.order,
    };

_PlayUrlDashStream _$PlayUrlDashStreamFromJson(Map<String, dynamic> json) =>
    _PlayUrlDashStream(
      id: (json['id'] as num?)?.toInt() ?? 0,
      baseUrl: _readBaseUrl(json, 'base_url') as String? ?? '',
      backupUrl:
          (_readBackupUrl(json, 'backup_url') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      bandwidth: (json['bandwidth'] as num?)?.toInt() ?? 0,
      mimeType: _readMimeType(json, 'mime_type') as String? ?? '',
      codecs: json['codecs'] as String? ?? '',
      width: (json['width'] as num?)?.toInt() ?? 0,
      height: (json['height'] as num?)?.toInt() ?? 0,
      frameRate: _readFrameRate(json, 'frame_rate') as String? ?? '',
    );

Map<String, dynamic> _$PlayUrlDashStreamToJson(_PlayUrlDashStream instance) =>
    <String, dynamic>{
      'id': instance.id,
      'base_url': instance.baseUrl,
      'backup_url': instance.backupUrl,
      'bandwidth': instance.bandwidth,
      'mime_type': instance.mimeType,
      'codecs': instance.codecs,
      'width': instance.width,
      'height': instance.height,
      'frame_rate': instance.frameRate,
    };

_PlayUrlDash _$PlayUrlDashFromJson(Map<String, dynamic> json) => _PlayUrlDash(
  video:
      (json['video'] as List<dynamic>?)
          ?.map((e) => PlayUrlDashStream.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PlayUrlDashStream>[],
  audio:
      (json['audio'] as List<dynamic>?)
          ?.map((e) => PlayUrlDashStream.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PlayUrlDashStream>[],
);

Map<String, dynamic> _$PlayUrlDashToJson(_PlayUrlDash instance) =>
    <String, dynamic>{'video': instance.video, 'audio': instance.audio};

_PlayUrlData _$PlayUrlDataFromJson(Map<String, dynamic> json) => _PlayUrlData(
  quality: (json['quality'] as num?)?.toInt() ?? 0,
  timelength: (json['timelength'] as num?)?.toInt() ?? 0,
  durl:
      (json['durl'] as List<dynamic>?)
          ?.map((e) => PlayUrlSegment.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PlayUrlSegment>[],
  dash: json['dash'] == null
      ? null
      : PlayUrlDash.fromJson(json['dash'] as Map<String, dynamic>),
  acceptQuality:
      (json['accept_quality'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[],
);

Map<String, dynamic> _$PlayUrlDataToJson(_PlayUrlData instance) =>
    <String, dynamic>{
      'quality': instance.quality,
      'timelength': instance.timelength,
      'durl': instance.durl,
      'dash': instance.dash,
      'accept_quality': instance.acceptQuality,
    };
