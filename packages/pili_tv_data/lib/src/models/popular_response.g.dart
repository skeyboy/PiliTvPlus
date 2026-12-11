// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popular_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PopularResponse _$PopularResponseFromJson(Map<String, dynamic> json) =>
    _PopularResponse(
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'] == null
          ? null
          : PopularData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PopularResponseToJson(_PopularResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };
