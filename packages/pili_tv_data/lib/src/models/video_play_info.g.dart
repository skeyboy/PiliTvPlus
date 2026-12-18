// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_play_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoPlayInfo _$VideoPlayInfoFromJson(Map<String, dynamic> json) =>
    _VideoPlayInfo(
      url: json['url'] as String,
      backupUrls:
          (json['backupUrls'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      quality: (json['quality'] as num?)?.toInt() ?? 0,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      audioUrl: json['audioUrl'] as String? ?? '',
      audioBackupUrls:
          (json['audioBackupUrls'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      isDash: json['isDash'] as bool? ?? false,
    );

Map<String, dynamic> _$VideoPlayInfoToJson(_VideoPlayInfo instance) =>
    <String, dynamic>{
      'url': instance.url,
      'backupUrls': instance.backupUrls,
      'quality': instance.quality,
      'durationSeconds': instance.durationSeconds,
      'audioUrl': instance.audioUrl,
      'audioBackupUrls': instance.audioBackupUrls,
      'isDash': instance.isDash,
    };
