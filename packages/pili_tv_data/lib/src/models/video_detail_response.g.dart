// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_detail_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoDetailResponse _$VideoDetailResponseFromJson(Map<String, dynamic> json) =>
    _VideoDetailResponse(
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'] == null
          ? null
          : VideoDetailData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VideoDetailResponseToJson(
  _VideoDetailResponse instance,
) => <String, dynamic>{
  'code': instance.code,
  'message': instance.message,
  'data': instance.data,
};
