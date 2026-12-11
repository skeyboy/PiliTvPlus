// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popular_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PopularData _$PopularDataFromJson(Map<String, dynamic> json) => _PopularData(
  list:
      (json['list'] as List<dynamic>?)
          ?.map((e) => PopularItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PopularItem>[],
);

Map<String, dynamic> _$PopularDataToJson(_PopularData instance) =>
    <String, dynamic>{'list': instance.list};
