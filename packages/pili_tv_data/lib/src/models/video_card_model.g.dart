// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_card_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoCardModel _$VideoCardModelFromJson(Map<String, dynamic> json) =>
    _VideoCardModel(
      id: json['id'] as String,
      title: json['title'] as String,
      coverUrl: json['coverUrl'] as String,
      author: json['author'] as String,
      badge: json['badge'] as String? ?? '',
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
      danmakuCount: (json['danmakuCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$VideoCardModelToJson(_VideoCardModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'coverUrl': instance.coverUrl,
      'author': instance.author,
      'badge': instance.badge,
      'durationSeconds': instance.durationSeconds,
      'viewCount': instance.viewCount,
      'danmakuCount': instance.danmakuCount,
    };
