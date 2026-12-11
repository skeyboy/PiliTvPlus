// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popular_stat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PopularStat _$PopularStatFromJson(Map<String, dynamic> json) => _PopularStat(
  view: (json['view'] as num?)?.toInt() ?? 0,
  danmaku: (json['danmaku'] as num?)?.toInt() ?? 0,
  reply: (json['reply'] as num?)?.toInt() ?? 0,
  like: (json['like'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$PopularStatToJson(_PopularStat instance) =>
    <String, dynamic>{
      'view': instance.view,
      'danmaku': instance.danmaku,
      'reply': instance.reply,
      'like': instance.like,
    };
