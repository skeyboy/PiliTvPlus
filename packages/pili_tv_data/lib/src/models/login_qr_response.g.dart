// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_qr_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginQrResponse _$LoginQrResponseFromJson(Map<String, dynamic> json) =>
    _LoginQrResponse(
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'] == null
          ? null
          : LoginQrData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginQrResponseToJson(_LoginQrResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };
