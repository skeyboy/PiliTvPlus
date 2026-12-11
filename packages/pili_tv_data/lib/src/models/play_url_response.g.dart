// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'play_url_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlayUrlResponse _$PlayUrlResponseFromJson(Map<String, dynamic> json) =>
    _PlayUrlResponse(
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'] == null
          ? null
          : PlayUrlData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PlayUrlResponseToJson(_PlayUrlResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };
