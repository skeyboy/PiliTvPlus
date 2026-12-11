// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommentItem _$CommentItemFromJson(Map<String, dynamic> json) => _CommentItem(
  id: (json['id'] as num?)?.toInt() ?? 0,
  author: json['author'] as String? ?? '',
  avatarUrl: json['avatarUrl'] as String? ?? '',
  content: json['content'] as String? ?? '',
  likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
  replyCount: (json['replyCount'] as num?)?.toInt() ?? 0,
  createdAt: (json['createdAt'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$CommentItemToJson(_CommentItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'author': instance.author,
      'avatarUrl': instance.avatarUrl,
      'content': instance.content,
      'likeCount': instance.likeCount,
      'replyCount': instance.replyCount,
      'createdAt': instance.createdAt,
    };
