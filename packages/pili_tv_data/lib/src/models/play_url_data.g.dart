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

_PlayUrlData _$PlayUrlDataFromJson(Map<String, dynamic> json) => _PlayUrlData(
  quality: (json['quality'] as num?)?.toInt() ?? 0,
  timelength: (json['timelength'] as num?)?.toInt() ?? 0,
  durl:
      (json['durl'] as List<dynamic>?)
          ?.map((e) => PlayUrlSegment.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PlayUrlSegment>[],
);

Map<String, dynamic> _$PlayUrlDataToJson(_PlayUrlData instance) =>
    <String, dynamic>{
      'quality': instance.quality,
      'timelength': instance.timelength,
      'durl': instance.durl,
    };
