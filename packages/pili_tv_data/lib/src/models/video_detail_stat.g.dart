// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_detail_stat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoDetailStat _$VideoDetailStatFromJson(Map<String, dynamic> json) =>
    _VideoDetailStat(
      view: (json['view'] as num?)?.toInt() ?? 0,
      danmaku: (json['danmaku'] as num?)?.toInt() ?? 0,
      reply: (json['reply'] as num?)?.toInt() ?? 0,
      like: (json['like'] as num?)?.toInt() ?? 0,
      coin: (json['coin'] as num?)?.toInt() ?? 0,
      favorite: (json['favorite'] as num?)?.toInt() ?? 0,
      share: (json['share'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$VideoDetailStatToJson(_VideoDetailStat instance) =>
    <String, dynamic>{
      'view': instance.view,
      'danmaku': instance.danmaku,
      'reply': instance.reply,
      'like': instance.like,
      'coin': instance.coin,
      'favorite': instance.favorite,
      'share': instance.share,
    };
