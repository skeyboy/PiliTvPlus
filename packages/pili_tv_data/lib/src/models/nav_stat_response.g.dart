// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nav_stat_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NavStatResponse _$NavStatResponseFromJson(Map<String, dynamic> json) =>
    _NavStatResponse(
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'] == null
          ? null
          : NavStat.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NavStatResponseToJson(_NavStatResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };
