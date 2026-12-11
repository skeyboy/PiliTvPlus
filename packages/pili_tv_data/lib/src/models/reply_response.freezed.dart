// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reply_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReplyResponse {

 int get code; String get message; ReplyData? get data;
/// Create a copy of ReplyResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReplyResponseCopyWith<ReplyResponse> get copyWith => _$ReplyResponseCopyWithImpl<ReplyResponse>(this as ReplyResponse, _$identity);

  /// Serializes this ReplyResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReplyResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReplyResponse&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReplyResponse;
  return Object.hash(runtimeType,_this.code,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as ReplyResponse;
  return 'ReplyResponse(code: ${_this.code}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ReplyResponseCopyWith<$Res>  {
  factory $ReplyResponseCopyWith(ReplyResponse value, $Res Function(ReplyResponse) _then) = _$ReplyResponseCopyWithImpl;
@useResult
$Res call({
 int code, String message, ReplyData? data
});


$ReplyDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$ReplyResponseCopyWithImpl<$Res>
    implements $ReplyResponseCopyWith<$Res> {
  _$ReplyResponseCopyWithImpl(this._self, this._then);

  final ReplyResponse _self;
  final $Res Function(ReplyResponse) _then;

/// Create a copy of ReplyResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(ReplyResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ReplyData?,
  ));
}
/// Create a copy of ReplyResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReplyDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ReplyDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReplyResponse].
extension ReplyResponsePatterns on ReplyResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReplyResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReplyResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReplyResponse value)  $default,){
final _that = this;
switch (_that) {
case _ReplyResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReplyResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ReplyResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int code,  String message,  ReplyData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReplyResponse() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int code,  String message,  ReplyData? data)  $default,) {final _that = this;
switch (_that) {
case _ReplyResponse():
return $default(_that.code,_that.message,_that.data);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int code,  String message,  ReplyData? data)?  $default,) {final _that = this;
switch (_that) {
case _ReplyResponse() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReplyResponse implements ReplyResponse {
  const _ReplyResponse({this.code = 0, this.message = '', this.data});
  factory _ReplyResponse.fromJson(Map<String, dynamic> json) => _$ReplyResponseFromJson(json);

@override@JsonKey() final  int code;
@override@JsonKey() final  String message;
@override final  ReplyData? data;

/// Create a copy of ReplyResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReplyResponseCopyWith<_ReplyResponse> get copyWith => __$ReplyResponseCopyWithImpl<_ReplyResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReplyResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReplyResponse&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message,data);
}

@override
String toString() {
    return 'ReplyResponse(code: $code, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ReplyResponseCopyWith<$Res> implements $ReplyResponseCopyWith<$Res> {
  factory _$ReplyResponseCopyWith(_ReplyResponse value, $Res Function(_ReplyResponse) _then) = __$ReplyResponseCopyWithImpl;
@override @useResult
$Res call({
 int code, String message, ReplyData? data
});


@override $ReplyDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$ReplyResponseCopyWithImpl<$Res>
    implements _$ReplyResponseCopyWith<$Res> {
  __$ReplyResponseCopyWithImpl(this._self, this._then);

  final _ReplyResponse _self;
  final $Res Function(_ReplyResponse) _then;

/// Create a copy of ReplyResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(_ReplyResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ReplyData?,
  ));
}

/// Create a copy of ReplyResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReplyDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ReplyDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$ReplyData {

 ReplyCursor get cursor; List<ReplyItem> get replies;
/// Create a copy of ReplyData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReplyDataCopyWith<ReplyData> get copyWith => _$ReplyDataCopyWithImpl<ReplyData>(this as ReplyData, _$identity);

  /// Serializes this ReplyData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReplyData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReplyData&&(identical(other.cursor, _this.cursor) || other.cursor == _this.cursor)&&const DeepCollectionEquality().equals(other.replies, _this.replies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReplyData;
  return Object.hash(runtimeType,_this.cursor,const DeepCollectionEquality().hash(_this.replies));
}

@override
String toString() {
  final _this = this as ReplyData;
  return 'ReplyData(cursor: ${_this.cursor}, replies: ${_this.replies})';
}


}

/// @nodoc
abstract mixin class $ReplyDataCopyWith<$Res>  {
  factory $ReplyDataCopyWith(ReplyData value, $Res Function(ReplyData) _then) = _$ReplyDataCopyWithImpl;
@useResult
$Res call({
 ReplyCursor cursor, List<ReplyItem> replies
});


$ReplyCursorCopyWith<$Res> get cursor;

}
/// @nodoc
class _$ReplyDataCopyWithImpl<$Res>
    implements $ReplyDataCopyWith<$Res> {
  _$ReplyDataCopyWithImpl(this._self, this._then);

  final ReplyData _self;
  final $Res Function(ReplyData) _then;

/// Create a copy of ReplyData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cursor = null,Object? replies = null,}) {
  return _then(ReplyData(
cursor: null == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as ReplyCursor,replies: null == replies ? _self.replies : replies // ignore: cast_nullable_to_non_nullable
as List<ReplyItem>,
  ));
}
/// Create a copy of ReplyData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReplyCursorCopyWith<$Res> get cursor {
  
  return $ReplyCursorCopyWith<$Res>(_self.cursor, (value) {
    return _then(_self.copyWith(cursor: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReplyData].
extension ReplyDataPatterns on ReplyData {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReplyData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReplyData() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReplyData value)  $default,){
final _that = this;
switch (_that) {
case _ReplyData():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReplyData value)?  $default,){
final _that = this;
switch (_that) {
case _ReplyData() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReplyCursor cursor,  List<ReplyItem> replies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReplyData() when $default != null:
return $default(_that.cursor,_that.replies);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReplyCursor cursor,  List<ReplyItem> replies)  $default,) {final _that = this;
switch (_that) {
case _ReplyData():
return $default(_that.cursor,_that.replies);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReplyCursor cursor,  List<ReplyItem> replies)?  $default,) {final _that = this;
switch (_that) {
case _ReplyData() when $default != null:
return $default(_that.cursor,_that.replies);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReplyData implements ReplyData {
  const _ReplyData({this.cursor = const ReplyCursor(),  List<ReplyItem> replies = const <ReplyItem>[]}): _replies = replies;
  factory _ReplyData.fromJson(Map<String, dynamic> json) => _$ReplyDataFromJson(json);

@override@JsonKey() final  ReplyCursor cursor;
 final  List<ReplyItem> _replies;
@override@JsonKey() List<ReplyItem> get replies {
  if (_replies is EqualUnmodifiableListView) return _replies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_replies);
}


/// Create a copy of ReplyData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReplyDataCopyWith<_ReplyData> get copyWith => __$ReplyDataCopyWithImpl<_ReplyData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReplyDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReplyData&&(identical(other.cursor, cursor) || other.cursor == cursor)&&const DeepCollectionEquality().equals(other.replies, _replies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cursor,const DeepCollectionEquality().hash(_replies));
}

@override
String toString() {
    return 'ReplyData(cursor: $cursor, replies: $replies)';
}


}

/// @nodoc
abstract mixin class _$ReplyDataCopyWith<$Res> implements $ReplyDataCopyWith<$Res> {
  factory _$ReplyDataCopyWith(_ReplyData value, $Res Function(_ReplyData) _then) = __$ReplyDataCopyWithImpl;
@override @useResult
$Res call({
 ReplyCursor cursor, List<ReplyItem> replies
});


@override $ReplyCursorCopyWith<$Res> get cursor;

}
/// @nodoc
class __$ReplyDataCopyWithImpl<$Res>
    implements _$ReplyDataCopyWith<$Res> {
  __$ReplyDataCopyWithImpl(this._self, this._then);

  final _ReplyData _self;
  final $Res Function(_ReplyData) _then;

/// Create a copy of ReplyData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cursor = null,Object? replies = null,}) {
  return _then(_ReplyData(
cursor: null == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as ReplyCursor,replies: null == replies ? _self._replies : replies // ignore: cast_nullable_to_non_nullable
as List<ReplyItem>,
  ));
}

/// Create a copy of ReplyData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReplyCursorCopyWith<$Res> get cursor {
  
  return $ReplyCursorCopyWith<$Res>(_self.cursor, (value) {
    return _then(_self.copyWith(cursor: value));
  });
}
}


/// @nodoc
mixin _$ReplyCursor {

 int get next;@JsonKey(name: 'is_end') bool get isEnd;@JsonKey(name: 'all_count') int get allCount;
/// Create a copy of ReplyCursor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReplyCursorCopyWith<ReplyCursor> get copyWith => _$ReplyCursorCopyWithImpl<ReplyCursor>(this as ReplyCursor, _$identity);

  /// Serializes this ReplyCursor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReplyCursor;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReplyCursor&&(identical(other.next, _this.next) || other.next == _this.next)&&(identical(other.isEnd, _this.isEnd) || other.isEnd == _this.isEnd)&&(identical(other.allCount, _this.allCount) || other.allCount == _this.allCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReplyCursor;
  return Object.hash(runtimeType,_this.next,_this.isEnd,_this.allCount);
}

@override
String toString() {
  final _this = this as ReplyCursor;
  return 'ReplyCursor(next: ${_this.next}, isEnd: ${_this.isEnd}, allCount: ${_this.allCount})';
}


}

/// @nodoc
abstract mixin class $ReplyCursorCopyWith<$Res>  {
  factory $ReplyCursorCopyWith(ReplyCursor value, $Res Function(ReplyCursor) _then) = _$ReplyCursorCopyWithImpl;
@useResult
$Res call({
 int next,@JsonKey(name: 'is_end') bool isEnd,@JsonKey(name: 'all_count') int allCount
});




}
/// @nodoc
class _$ReplyCursorCopyWithImpl<$Res>
    implements $ReplyCursorCopyWith<$Res> {
  _$ReplyCursorCopyWithImpl(this._self, this._then);

  final ReplyCursor _self;
  final $Res Function(ReplyCursor) _then;

/// Create a copy of ReplyCursor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? next = null,Object? isEnd = null,Object? allCount = null,}) {
  return _then(ReplyCursor(
next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as int,isEnd: null == isEnd ? _self.isEnd : isEnd // ignore: cast_nullable_to_non_nullable
as bool,allCount: null == allCount ? _self.allCount : allCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReplyCursor].
extension ReplyCursorPatterns on ReplyCursor {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReplyCursor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReplyCursor() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReplyCursor value)  $default,){
final _that = this;
switch (_that) {
case _ReplyCursor():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReplyCursor value)?  $default,){
final _that = this;
switch (_that) {
case _ReplyCursor() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int next, @JsonKey(name: 'is_end')  bool isEnd, @JsonKey(name: 'all_count')  int allCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReplyCursor() when $default != null:
return $default(_that.next,_that.isEnd,_that.allCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int next, @JsonKey(name: 'is_end')  bool isEnd, @JsonKey(name: 'all_count')  int allCount)  $default,) {final _that = this;
switch (_that) {
case _ReplyCursor():
return $default(_that.next,_that.isEnd,_that.allCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int next, @JsonKey(name: 'is_end')  bool isEnd, @JsonKey(name: 'all_count')  int allCount)?  $default,) {final _that = this;
switch (_that) {
case _ReplyCursor() when $default != null:
return $default(_that.next,_that.isEnd,_that.allCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReplyCursor implements ReplyCursor {
  const _ReplyCursor({this.next = 0, @JsonKey(name: 'is_end') this.isEnd = true, @JsonKey(name: 'all_count') this.allCount = 0});
  factory _ReplyCursor.fromJson(Map<String, dynamic> json) => _$ReplyCursorFromJson(json);

@override@JsonKey() final  int next;
@override@JsonKey(name: 'is_end') final  bool isEnd;
@override@JsonKey(name: 'all_count') final  int allCount;

/// Create a copy of ReplyCursor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReplyCursorCopyWith<_ReplyCursor> get copyWith => __$ReplyCursorCopyWithImpl<_ReplyCursor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReplyCursorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReplyCursor&&(identical(other.next, next) || other.next == next)&&(identical(other.isEnd, isEnd) || other.isEnd == isEnd)&&(identical(other.allCount, allCount) || other.allCount == allCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,next,isEnd,allCount);
}

@override
String toString() {
    return 'ReplyCursor(next: $next, isEnd: $isEnd, allCount: $allCount)';
}


}

/// @nodoc
abstract mixin class _$ReplyCursorCopyWith<$Res> implements $ReplyCursorCopyWith<$Res> {
  factory _$ReplyCursorCopyWith(_ReplyCursor value, $Res Function(_ReplyCursor) _then) = __$ReplyCursorCopyWithImpl;
@override @useResult
$Res call({
 int next,@JsonKey(name: 'is_end') bool isEnd,@JsonKey(name: 'all_count') int allCount
});




}
/// @nodoc
class __$ReplyCursorCopyWithImpl<$Res>
    implements _$ReplyCursorCopyWith<$Res> {
  __$ReplyCursorCopyWithImpl(this._self, this._then);

  final _ReplyCursor _self;
  final $Res Function(_ReplyCursor) _then;

/// Create a copy of ReplyCursor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? next = null,Object? isEnd = null,Object? allCount = null,}) {
  return _then(_ReplyCursor(
next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as int,isEnd: null == isEnd ? _self.isEnd : isEnd // ignore: cast_nullable_to_non_nullable
as bool,allCount: null == allCount ? _self.allCount : allCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ReplyItem {

 int get rpid; ReplyMember get member; ReplyContent get content; int get like; int get rcount; int get ctime;
/// Create a copy of ReplyItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReplyItemCopyWith<ReplyItem> get copyWith => _$ReplyItemCopyWithImpl<ReplyItem>(this as ReplyItem, _$identity);

  /// Serializes this ReplyItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReplyItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReplyItem&&(identical(other.rpid, _this.rpid) || other.rpid == _this.rpid)&&(identical(other.member, _this.member) || other.member == _this.member)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.like, _this.like) || other.like == _this.like)&&(identical(other.rcount, _this.rcount) || other.rcount == _this.rcount)&&(identical(other.ctime, _this.ctime) || other.ctime == _this.ctime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReplyItem;
  return Object.hash(runtimeType,_this.rpid,_this.member,_this.content,_this.like,_this.rcount,_this.ctime);
}

@override
String toString() {
  final _this = this as ReplyItem;
  return 'ReplyItem(rpid: ${_this.rpid}, member: ${_this.member}, content: ${_this.content}, like: ${_this.like}, rcount: ${_this.rcount}, ctime: ${_this.ctime})';
}


}

/// @nodoc
abstract mixin class $ReplyItemCopyWith<$Res>  {
  factory $ReplyItemCopyWith(ReplyItem value, $Res Function(ReplyItem) _then) = _$ReplyItemCopyWithImpl;
@useResult
$Res call({
 int rpid, ReplyMember member, ReplyContent content, int like, int rcount, int ctime
});


$ReplyMemberCopyWith<$Res> get member;$ReplyContentCopyWith<$Res> get content;

}
/// @nodoc
class _$ReplyItemCopyWithImpl<$Res>
    implements $ReplyItemCopyWith<$Res> {
  _$ReplyItemCopyWithImpl(this._self, this._then);

  final ReplyItem _self;
  final $Res Function(ReplyItem) _then;

/// Create a copy of ReplyItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rpid = null,Object? member = null,Object? content = null,Object? like = null,Object? rcount = null,Object? ctime = null,}) {
  return _then(ReplyItem(
rpid: null == rpid ? _self.rpid : rpid // ignore: cast_nullable_to_non_nullable
as int,member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as ReplyMember,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as ReplyContent,like: null == like ? _self.like : like // ignore: cast_nullable_to_non_nullable
as int,rcount: null == rcount ? _self.rcount : rcount // ignore: cast_nullable_to_non_nullable
as int,ctime: null == ctime ? _self.ctime : ctime // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ReplyItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReplyMemberCopyWith<$Res> get member {
  
  return $ReplyMemberCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}/// Create a copy of ReplyItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReplyContentCopyWith<$Res> get content {
  
  return $ReplyContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReplyItem].
extension ReplyItemPatterns on ReplyItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReplyItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReplyItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReplyItem value)  $default,){
final _that = this;
switch (_that) {
case _ReplyItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReplyItem value)?  $default,){
final _that = this;
switch (_that) {
case _ReplyItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rpid,  ReplyMember member,  ReplyContent content,  int like,  int rcount,  int ctime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReplyItem() when $default != null:
return $default(_that.rpid,_that.member,_that.content,_that.like,_that.rcount,_that.ctime);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rpid,  ReplyMember member,  ReplyContent content,  int like,  int rcount,  int ctime)  $default,) {final _that = this;
switch (_that) {
case _ReplyItem():
return $default(_that.rpid,_that.member,_that.content,_that.like,_that.rcount,_that.ctime);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rpid,  ReplyMember member,  ReplyContent content,  int like,  int rcount,  int ctime)?  $default,) {final _that = this;
switch (_that) {
case _ReplyItem() when $default != null:
return $default(_that.rpid,_that.member,_that.content,_that.like,_that.rcount,_that.ctime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReplyItem implements ReplyItem {
  const _ReplyItem({this.rpid = 0, this.member = const ReplyMember(), this.content = const ReplyContent(), this.like = 0, this.rcount = 0, this.ctime = 0});
  factory _ReplyItem.fromJson(Map<String, dynamic> json) => _$ReplyItemFromJson(json);

@override@JsonKey() final  int rpid;
@override@JsonKey() final  ReplyMember member;
@override@JsonKey() final  ReplyContent content;
@override@JsonKey() final  int like;
@override@JsonKey() final  int rcount;
@override@JsonKey() final  int ctime;

/// Create a copy of ReplyItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReplyItemCopyWith<_ReplyItem> get copyWith => __$ReplyItemCopyWithImpl<_ReplyItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReplyItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReplyItem&&(identical(other.rpid, rpid) || other.rpid == rpid)&&(identical(other.member, member) || other.member == member)&&(identical(other.content, content) || other.content == content)&&(identical(other.like, like) || other.like == like)&&(identical(other.rcount, rcount) || other.rcount == rcount)&&(identical(other.ctime, ctime) || other.ctime == ctime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rpid,member,content,like,rcount,ctime);
}

@override
String toString() {
    return 'ReplyItem(rpid: $rpid, member: $member, content: $content, like: $like, rcount: $rcount, ctime: $ctime)';
}


}

/// @nodoc
abstract mixin class _$ReplyItemCopyWith<$Res> implements $ReplyItemCopyWith<$Res> {
  factory _$ReplyItemCopyWith(_ReplyItem value, $Res Function(_ReplyItem) _then) = __$ReplyItemCopyWithImpl;
@override @useResult
$Res call({
 int rpid, ReplyMember member, ReplyContent content, int like, int rcount, int ctime
});


@override $ReplyMemberCopyWith<$Res> get member;@override $ReplyContentCopyWith<$Res> get content;

}
/// @nodoc
class __$ReplyItemCopyWithImpl<$Res>
    implements _$ReplyItemCopyWith<$Res> {
  __$ReplyItemCopyWithImpl(this._self, this._then);

  final _ReplyItem _self;
  final $Res Function(_ReplyItem) _then;

/// Create a copy of ReplyItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rpid = null,Object? member = null,Object? content = null,Object? like = null,Object? rcount = null,Object? ctime = null,}) {
  return _then(_ReplyItem(
rpid: null == rpid ? _self.rpid : rpid // ignore: cast_nullable_to_non_nullable
as int,member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as ReplyMember,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as ReplyContent,like: null == like ? _self.like : like // ignore: cast_nullable_to_non_nullable
as int,rcount: null == rcount ? _self.rcount : rcount // ignore: cast_nullable_to_non_nullable
as int,ctime: null == ctime ? _self.ctime : ctime // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ReplyItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReplyMemberCopyWith<$Res> get member {
  
  return $ReplyMemberCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}/// Create a copy of ReplyItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReplyContentCopyWith<$Res> get content {
  
  return $ReplyContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}


/// @nodoc
mixin _$ReplyMember {

 String get uname; String get avatar;
/// Create a copy of ReplyMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReplyMemberCopyWith<ReplyMember> get copyWith => _$ReplyMemberCopyWithImpl<ReplyMember>(this as ReplyMember, _$identity);

  /// Serializes this ReplyMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReplyMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReplyMember&&(identical(other.uname, _this.uname) || other.uname == _this.uname)&&(identical(other.avatar, _this.avatar) || other.avatar == _this.avatar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReplyMember;
  return Object.hash(runtimeType,_this.uname,_this.avatar);
}

@override
String toString() {
  final _this = this as ReplyMember;
  return 'ReplyMember(uname: ${_this.uname}, avatar: ${_this.avatar})';
}


}

/// @nodoc
abstract mixin class $ReplyMemberCopyWith<$Res>  {
  factory $ReplyMemberCopyWith(ReplyMember value, $Res Function(ReplyMember) _then) = _$ReplyMemberCopyWithImpl;
@useResult
$Res call({
 String uname, String avatar
});




}
/// @nodoc
class _$ReplyMemberCopyWithImpl<$Res>
    implements $ReplyMemberCopyWith<$Res> {
  _$ReplyMemberCopyWithImpl(this._self, this._then);

  final ReplyMember _self;
  final $Res Function(ReplyMember) _then;

/// Create a copy of ReplyMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uname = null,Object? avatar = null,}) {
  return _then(ReplyMember(
uname: null == uname ? _self.uname : uname // ignore: cast_nullable_to_non_nullable
as String,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReplyMember].
extension ReplyMemberPatterns on ReplyMember {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReplyMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReplyMember() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReplyMember value)  $default,){
final _that = this;
switch (_that) {
case _ReplyMember():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReplyMember value)?  $default,){
final _that = this;
switch (_that) {
case _ReplyMember() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uname,  String avatar)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReplyMember() when $default != null:
return $default(_that.uname,_that.avatar);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uname,  String avatar)  $default,) {final _that = this;
switch (_that) {
case _ReplyMember():
return $default(_that.uname,_that.avatar);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uname,  String avatar)?  $default,) {final _that = this;
switch (_that) {
case _ReplyMember() when $default != null:
return $default(_that.uname,_that.avatar);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReplyMember implements ReplyMember {
  const _ReplyMember({this.uname = '', this.avatar = ''});
  factory _ReplyMember.fromJson(Map<String, dynamic> json) => _$ReplyMemberFromJson(json);

@override@JsonKey() final  String uname;
@override@JsonKey() final  String avatar;

/// Create a copy of ReplyMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReplyMemberCopyWith<_ReplyMember> get copyWith => __$ReplyMemberCopyWithImpl<_ReplyMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReplyMemberToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReplyMember&&(identical(other.uname, uname) || other.uname == uname)&&(identical(other.avatar, avatar) || other.avatar == avatar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uname,avatar);
}

@override
String toString() {
    return 'ReplyMember(uname: $uname, avatar: $avatar)';
}


}

/// @nodoc
abstract mixin class _$ReplyMemberCopyWith<$Res> implements $ReplyMemberCopyWith<$Res> {
  factory _$ReplyMemberCopyWith(_ReplyMember value, $Res Function(_ReplyMember) _then) = __$ReplyMemberCopyWithImpl;
@override @useResult
$Res call({
 String uname, String avatar
});




}
/// @nodoc
class __$ReplyMemberCopyWithImpl<$Res>
    implements _$ReplyMemberCopyWith<$Res> {
  __$ReplyMemberCopyWithImpl(this._self, this._then);

  final _ReplyMember _self;
  final $Res Function(_ReplyMember) _then;

/// Create a copy of ReplyMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uname = null,Object? avatar = null,}) {
  return _then(_ReplyMember(
uname: null == uname ? _self.uname : uname // ignore: cast_nullable_to_non_nullable
as String,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ReplyContent {

 String get message;
/// Create a copy of ReplyContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReplyContentCopyWith<ReplyContent> get copyWith => _$ReplyContentCopyWithImpl<ReplyContent>(this as ReplyContent, _$identity);

  /// Serializes this ReplyContent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReplyContent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReplyContent&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReplyContent;
  return Object.hash(runtimeType,_this.message);
}

@override
String toString() {
  final _this = this as ReplyContent;
  return 'ReplyContent(message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $ReplyContentCopyWith<$Res>  {
  factory $ReplyContentCopyWith(ReplyContent value, $Res Function(ReplyContent) _then) = _$ReplyContentCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ReplyContentCopyWithImpl<$Res>
    implements $ReplyContentCopyWith<$Res> {
  _$ReplyContentCopyWithImpl(this._self, this._then);

  final ReplyContent _self;
  final $Res Function(ReplyContent) _then;

/// Create a copy of ReplyContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(ReplyContent(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReplyContent].
extension ReplyContentPatterns on ReplyContent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReplyContent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReplyContent() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReplyContent value)  $default,){
final _that = this;
switch (_that) {
case _ReplyContent():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReplyContent value)?  $default,){
final _that = this;
switch (_that) {
case _ReplyContent() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReplyContent() when $default != null:
return $default(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message)  $default,) {final _that = this;
switch (_that) {
case _ReplyContent():
return $default(_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message)?  $default,) {final _that = this;
switch (_that) {
case _ReplyContent() when $default != null:
return $default(_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReplyContent implements ReplyContent {
  const _ReplyContent({this.message = ''});
  factory _ReplyContent.fromJson(Map<String, dynamic> json) => _$ReplyContentFromJson(json);

@override@JsonKey() final  String message;

/// Create a copy of ReplyContent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReplyContentCopyWith<_ReplyContent> get copyWith => __$ReplyContentCopyWithImpl<_ReplyContent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReplyContentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReplyContent&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'ReplyContent(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ReplyContentCopyWith<$Res> implements $ReplyContentCopyWith<$Res> {
  factory _$ReplyContentCopyWith(_ReplyContent value, $Res Function(_ReplyContent) _then) = __$ReplyContentCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ReplyContentCopyWithImpl<$Res>
    implements _$ReplyContentCopyWith<$Res> {
  __$ReplyContentCopyWithImpl(this._self, this._then);

  final _ReplyContent _self;
  final $Res Function(_ReplyContent) _then;

/// Create a copy of ReplyContent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ReplyContent(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
