// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_poll_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginPollData _$LoginPollDataFromJson(Map<String, dynamic> json) =>
    _LoginPollData(
      url: json['url'] as String? ?? '',
      refreshToken: json['refresh_token'] as String? ?? '',
      timestamp: (json['timestamp'] as num?)?.toInt() ?? 0,
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? '',
    );

Map<String, dynamic> _$LoginPollDataToJson(_LoginPollData instance) =>
    <String, dynamic>{
      'url': instance.url,
      'refresh_token': instance.refreshToken,
      'timestamp': instance.timestamp,
      'code': instance.code,
      'message': instance.message,
    };
