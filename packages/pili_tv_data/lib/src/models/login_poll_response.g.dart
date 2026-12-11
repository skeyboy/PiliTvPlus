// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_poll_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginPollResponse _$LoginPollResponseFromJson(Map<String, dynamic> json) =>
    _LoginPollResponse(
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'] == null
          ? null
          : LoginPollData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginPollResponseToJson(_LoginPollResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };
