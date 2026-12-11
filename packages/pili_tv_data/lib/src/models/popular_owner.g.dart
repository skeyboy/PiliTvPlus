// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popular_owner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PopularOwner _$PopularOwnerFromJson(Map<String, dynamic> json) =>
    _PopularOwner(
      mid: (json['mid'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      face: json['face'] as String? ?? '',
    );

Map<String, dynamic> _$PopularOwnerToJson(_PopularOwner instance) =>
    <String, dynamic>{
      'mid': instance.mid,
      'name': instance.name,
      'face': instance.face,
    };
