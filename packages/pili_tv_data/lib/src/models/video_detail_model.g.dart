// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoDetailModel _$VideoDetailModelFromJson(Map<String, dynamic> json) =>
    _VideoDetailModel(
      aid: (json['aid'] as num?)?.toInt() ?? 0,
      bvid: json['bvid'] as String,
      title: json['title'] as String,
      coverUrl: json['coverUrl'] as String,
      author: json['author'] as String,
      cid: (json['cid'] as num?)?.toInt() ?? 0,
      description: json['description'] as String? ?? '',
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
      danmakuCount: (json['danmakuCount'] as num?)?.toInt() ?? 0,
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
      related:
          (json['related'] as List<dynamic>?)
              ?.map((e) => VideoCardModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <VideoCardModel>[],
      seasonTitle: json['seasonTitle'] as String? ?? '',
      episodes:
          (json['episodes'] as List<dynamic>?)
              ?.map(
                (e) => VideoSeasonEpisode.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <VideoSeasonEpisode>[],
    );

Map<String, dynamic> _$VideoDetailModelToJson(_VideoDetailModel instance) =>
    <String, dynamic>{
      'aid': instance.aid,
      'bvid': instance.bvid,
      'title': instance.title,
      'coverUrl': instance.coverUrl,
      'author': instance.author,
      'cid': instance.cid,
      'description': instance.description,
      'durationSeconds': instance.durationSeconds,
      'viewCount': instance.viewCount,
      'danmakuCount': instance.danmakuCount,
      'likeCount': instance.likeCount,
      'related': instance.related,
      'seasonTitle': instance.seasonTitle,
      'episodes': instance.episodes,
    };
