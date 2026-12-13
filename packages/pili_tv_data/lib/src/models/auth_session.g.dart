// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthSession _$AuthSessionFromJson(Map<String, dynamic> json) => _AuthSession(
  isLogin: json['isLogin'] as bool? ?? false,
  mid: (json['mid'] as num?)?.toInt() ?? 0,
  uname: json['uname'] as String? ?? '',
  face: json['face'] as String? ?? '',
  level: (json['level'] as num?)?.toInt() ?? 0,
  experience: (json['experience'] as num?)?.toInt() ?? 0,
  currentExp: (json['currentExp'] as num?)?.toInt() ?? 0,
  nextExp: (json['nextExp'] as num?)?.toInt() ?? 0,
  isSeniorMember: (json['isSeniorMember'] as num?)?.toInt() ?? 0,
  money: (json['money'] as num?)?.toDouble() ?? 0,
  vipStatus: (json['vipStatus'] as num?)?.toInt() ?? 0,
  vipType: (json['vipType'] as num?)?.toInt() ?? 0,
  cookies:
      (json['cookies'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
);

Map<String, dynamic> _$AuthSessionToJson(_AuthSession instance) =>
    <String, dynamic>{
      'isLogin': instance.isLogin,
      'mid': instance.mid,
      'uname': instance.uname,
      'face': instance.face,
      'level': instance.level,
      'experience': instance.experience,
      'currentExp': instance.currentExp,
      'nextExp': instance.nextExp,
      'isSeniorMember': instance.isSeniorMember,
      'money': instance.money,
      'vipStatus': instance.vipStatus,
      'vipType': instance.vipType,
      'cookies': instance.cookies,
    };
