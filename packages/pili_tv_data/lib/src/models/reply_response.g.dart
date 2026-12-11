// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reply_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReplyResponse _$ReplyResponseFromJson(Map<String, dynamic> json) =>
    _ReplyResponse(
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'] == null
          ? null
          : ReplyData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReplyResponseToJson(_ReplyResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };

_ReplyData _$ReplyDataFromJson(Map<String, dynamic> json) => _ReplyData(
  cursor: json['cursor'] == null
      ? const ReplyCursor()
      : ReplyCursor.fromJson(json['cursor'] as Map<String, dynamic>),
  replies:
      (json['replies'] as List<dynamic>?)
          ?.map((e) => ReplyItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ReplyItem>[],
);

Map<String, dynamic> _$ReplyDataToJson(_ReplyData instance) =>
    <String, dynamic>{'cursor': instance.cursor, 'replies': instance.replies};

_ReplyCursor _$ReplyCursorFromJson(Map<String, dynamic> json) => _ReplyCursor(
  next: (json['next'] as num?)?.toInt() ?? 0,
  isEnd: json['is_end'] as bool? ?? true,
  allCount: (json['all_count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ReplyCursorToJson(_ReplyCursor instance) =>
    <String, dynamic>{
      'next': instance.next,
      'is_end': instance.isEnd,
      'all_count': instance.allCount,
    };

_ReplyItem _$ReplyItemFromJson(Map<String, dynamic> json) => _ReplyItem(
  rpid: (json['rpid'] as num?)?.toInt() ?? 0,
  member: json['member'] == null
      ? const ReplyMember()
      : ReplyMember.fromJson(json['member'] as Map<String, dynamic>),
  content: json['content'] == null
      ? const ReplyContent()
      : ReplyContent.fromJson(json['content'] as Map<String, dynamic>),
  like: (json['like'] as num?)?.toInt() ?? 0,
  rcount: (json['rcount'] as num?)?.toInt() ?? 0,
  ctime: (json['ctime'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ReplyItemToJson(_ReplyItem instance) =>
    <String, dynamic>{
      'rpid': instance.rpid,
      'member': instance.member,
      'content': instance.content,
      'like': instance.like,
      'rcount': instance.rcount,
      'ctime': instance.ctime,
    };

_ReplyMember _$ReplyMemberFromJson(Map<String, dynamic> json) => _ReplyMember(
  uname: json['uname'] as String? ?? '',
  avatar: json['avatar'] as String? ?? '',
);

Map<String, dynamic> _$ReplyMemberToJson(_ReplyMember instance) =>
    <String, dynamic>{'uname': instance.uname, 'avatar': instance.avatar};

_ReplyContent _$ReplyContentFromJson(Map<String, dynamic> json) =>
    _ReplyContent(message: json['message'] as String? ?? '');

Map<String, dynamic> _$ReplyContentToJson(_ReplyContent instance) =>
    <String, dynamic>{'message': instance.message};
