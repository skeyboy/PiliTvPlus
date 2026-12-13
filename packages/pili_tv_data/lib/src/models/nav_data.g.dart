// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nav_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NavData _$NavDataFromJson(Map<String, dynamic> json) => _NavData(
  isLogin: json['isLogin'] as bool? ?? false,
  mid: (json['mid'] as num?)?.toInt() ?? 0,
  uname: json['uname'] as String? ?? '',
  face: json['face'] as String? ?? '',
  level: (_readLevel(json, 'level') as num?)?.toInt() ?? 0,
  experience: (_readExperience(json, 'experience') as num?)?.toInt() ?? 0,
  currentExp: (_readCurrentExp(json, 'currentExp') as num?)?.toInt() ?? 0,
  nextExp: (_readNextExp(json, 'nextExp') as num?)?.toInt() ?? 0,
  isSeniorMember: (json['is_senior_member'] as num?)?.toInt() ?? 0,
  money: (json['money'] as num?)?.toDouble() ?? 0,
  vipStatus: (_readVipStatus(json, 'vipStatus') as num?)?.toInt() ?? 0,
  vipType: (_readVipType(json, 'vipType') as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$NavDataToJson(_NavData instance) => <String, dynamic>{
  'isLogin': instance.isLogin,
  'mid': instance.mid,
  'uname': instance.uname,
  'face': instance.face,
  'level': instance.level,
  'experience': instance.experience,
  'currentExp': instance.currentExp,
  'nextExp': instance.nextExp,
  'is_senior_member': instance.isSeniorMember,
  'money': instance.money,
  'vipStatus': instance.vipStatus,
  'vipType': instance.vipType,
};
