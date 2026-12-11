// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'region_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegionData _$RegionDataFromJson(Map<String, dynamic> json) => _RegionData(
  archives:
      (json['archives'] as List<dynamic>?)
          ?.map((e) => PopularItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PopularItem>[],
);

Map<String, dynamic> _$RegionDataToJson(_RegionData instance) =>
    <String, dynamic>{'archives': instance.archives};
