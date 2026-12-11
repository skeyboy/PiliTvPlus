// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'related_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RelatedResponse _$RelatedResponseFromJson(Map<String, dynamic> json) =>
    _RelatedResponse(
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => PopularItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PopularItem>[],
    );

Map<String, dynamic> _$RelatedResponseToJson(_RelatedResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };
