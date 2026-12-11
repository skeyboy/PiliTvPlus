// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popular_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PopularItem _$PopularItemFromJson(Map<String, dynamic> json) => _PopularItem(
  bvid: json['bvid'] as String? ?? '',
  pic: json['pic'] as String? ?? '',
  title: json['title'] as String? ?? '',
  owner: json['owner'] == null
      ? const PopularOwner()
      : PopularOwner.fromJson(json['owner'] as Map<String, dynamic>),
  stat: json['stat'] == null
      ? const PopularStat()
      : PopularStat.fromJson(json['stat'] as Map<String, dynamic>),
  duration: (json['duration'] as num?)?.toInt() ?? 0,
  pubdate: (json['pubdate'] as num?)?.toInt() ?? 0,
  tid: (json['tid'] as num?)?.toInt() ?? 0,
  tname: json['tname'] as String? ?? '',
  rcmdReason: json['rcmd_reason'],
);

Map<String, dynamic> _$PopularItemToJson(_PopularItem instance) =>
    <String, dynamic>{
      'bvid': instance.bvid,
      'pic': instance.pic,
      'title': instance.title,
      'owner': instance.owner,
      'stat': instance.stat,
      'duration': instance.duration,
      'pubdate': instance.pubdate,
      'tid': instance.tid,
      'tname': instance.tname,
      'rcmd_reason': instance.rcmdReason,
    };
