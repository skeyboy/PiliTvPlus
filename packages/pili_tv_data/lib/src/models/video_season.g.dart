// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_season.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoSeasonEpisode _$VideoSeasonEpisodeFromJson(Map<String, dynamic> json) =>
    _VideoSeasonEpisode(
      bvid: json['bvid'] as String? ?? '',
      aid: (json['aid'] as num?)?.toInt() ?? 0,
      cid: (json['cid'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? '',
      coverUrl: json['cover'] as String? ?? '',
      durationSeconds: (json['duration'] as num?)?.toInt() ?? 0,
      index: (json['index'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$VideoSeasonEpisodeToJson(_VideoSeasonEpisode instance) =>
    <String, dynamic>{
      'bvid': instance.bvid,
      'aid': instance.aid,
      'cid': instance.cid,
      'title': instance.title,
      'cover': instance.coverUrl,
      'duration': instance.durationSeconds,
      'index': instance.index,
    };

_VideoSeasonSection _$VideoSeasonSectionFromJson(Map<String, dynamic> json) =>
    _VideoSeasonSection(
      episodes:
          (json['episodes'] as List<dynamic>?)
              ?.map(
                (e) => VideoSeasonEpisode.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <VideoSeasonEpisode>[],
    );

Map<String, dynamic> _$VideoSeasonSectionToJson(_VideoSeasonSection instance) =>
    <String, dynamic>{'episodes': instance.episodes};

_VideoSeason _$VideoSeasonFromJson(Map<String, dynamic> json) => _VideoSeason(
  id: (json['id'] as num?)?.toInt() ?? 0,
  title: json['title'] as String? ?? '',
  coverUrl: json['cover'] as String? ?? '',
  sections:
      (json['sections'] as List<dynamic>?)
          ?.map((e) => VideoSeasonSection.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VideoSeasonSection>[],
);

Map<String, dynamic> _$VideoSeasonToJson(_VideoSeason instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'cover': instance.coverUrl,
      'sections': instance.sections,
    };
