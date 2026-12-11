// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nav_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NavResponse _$NavResponseFromJson(Map<String, dynamic> json) => _NavResponse(
  code: (json['code'] as num?)?.toInt() ?? 0,
  message: json['message'] as String? ?? '',
  data: json['data'] == null
      ? null
      : NavData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NavResponseToJson(_NavResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };
