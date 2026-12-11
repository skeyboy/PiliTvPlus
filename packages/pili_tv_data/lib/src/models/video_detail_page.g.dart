// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_detail_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoDetailPage _$VideoDetailPageFromJson(Map<String, dynamic> json) =>
    _VideoDetailPage(
      cid: (json['cid'] as num?)?.toInt() ?? 0,
      page: (json['page'] as num?)?.toInt() ?? 0,
      part: json['part'] as String? ?? '',
      duration: (json['duration'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$VideoDetailPageToJson(_VideoDetailPage instance) =>
    <String, dynamic>{
      'cid': instance.cid,
      'page': instance.page,
      'part': instance.part,
      'duration': instance.duration,
    };
