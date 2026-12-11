// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nav_stat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NavStat _$NavStatFromJson(Map<String, dynamic> json) => _NavStat(
  following: (json['following'] as num?)?.toInt() ?? 0,
  follower: (json['follower'] as num?)?.toInt() ?? 0,
  dynamicCount: (json['dynamic_count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$NavStatToJson(_NavStat instance) => <String, dynamic>{
  'following': instance.following,
  'follower': instance.follower,
  'dynamic_count': instance.dynamicCount,
};
