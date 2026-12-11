// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_detail_owner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoDetailOwner _$VideoDetailOwnerFromJson(Map<String, dynamic> json) =>
    _VideoDetailOwner(
      mid: (json['mid'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      face: json['face'] as String? ?? '',
    );

Map<String, dynamic> _$VideoDetailOwnerToJson(_VideoDetailOwner instance) =>
    <String, dynamic>{
      'mid': instance.mid,
      'name': instance.name,
      'face': instance.face,
    };
