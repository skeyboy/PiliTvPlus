// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'region_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegionResponse _$RegionResponseFromJson(Map<String, dynamic> json) =>
    _RegionResponse(
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'] == null
          ? null
          : RegionData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RegionResponseToJson(_RegionResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };
