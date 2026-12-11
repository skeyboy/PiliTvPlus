// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommentPage _$CommentPageFromJson(Map<String, dynamic> json) => _CommentPage(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => CommentItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CommentItem>[],
  next: (json['next'] as num?)?.toInt() ?? 0,
  isEnd: json['isEnd'] as bool? ?? true,
  total: (json['total'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$CommentPageToJson(_CommentPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'next': instance.next,
      'isEnd': instance.isEnd,
      'total': instance.total,
    };
