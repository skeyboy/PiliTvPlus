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
  level: (json['level'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$NavDataToJson(_NavData instance) => <String, dynamic>{
  'isLogin': instance.isLogin,
  'mid': instance.mid,
  'uname': instance.uname,
  'face': instance.face,
  'level': instance.level,
};
