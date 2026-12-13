// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_detail_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoDetailData _$VideoDetailDataFromJson(Map<String, dynamic> json) =>
    _VideoDetailData(
      aid: (json['aid'] as num?)?.toInt() ?? 0,
      bvid: json['bvid'] as String? ?? '',
      title: json['title'] as String? ?? '',
      pic: json['pic'] as String? ?? '',
      desc: json['desc'] as String? ?? '',
      owner: json['owner'] == null
          ? const VideoDetailOwner()
          : VideoDetailOwner.fromJson(json['owner'] as Map<String, dynamic>),
      stat: json['stat'] == null
          ? const VideoDetailStat()
          : VideoDetailStat.fromJson(json['stat'] as Map<String, dynamic>),
      duration: (json['duration'] as num?)?.toInt() ?? 0,
      pages:
          (json['pages'] as List<dynamic>?)
              ?.map((e) => VideoDetailPage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <VideoDetailPage>[],
      season: json['ugc_season'] == null
          ? const VideoSeason()
          : VideoSeason.fromJson(json['ugc_season'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VideoDetailDataToJson(_VideoDetailData instance) =>
    <String, dynamic>{
      'aid': instance.aid,
      'bvid': instance.bvid,
      'title': instance.title,
      'pic': instance.pic,
      'desc': instance.desc,
      'owner': instance.owner,
      'stat': instance.stat,
      'duration': instance.duration,
      'pages': instance.pages,
      'ugc_season': instance.season,
    };
