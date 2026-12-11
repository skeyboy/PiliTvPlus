// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'play_url_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlayUrlResponse {

 int get code; String get message; PlayUrlData? get data;
/// Create a copy of PlayUrlResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayUrlResponseCopyWith<PlayUrlResponse> get copyWith => _$PlayUrlResponseCopyWithImpl<PlayUrlResponse>(this as PlayUrlResponse, _$identity);

  /// Serializes this PlayUrlResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlayUrlResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayUrlResponse&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayUrlResponse;
  return Object.hash(runtimeType,_this.code,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as PlayUrlResponse;
  return 'PlayUrlResponse(code: ${_this.code}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $PlayUrlResponseCopyWith<$Res>  {
  factory $PlayUrlResponseCopyWith(PlayUrlResponse value, $Res Function(PlayUrlResponse) _then) = _$PlayUrlResponseCopyWithImpl;
@useResult
$Res call({
 int code, String message, PlayUrlData? data
});


$PlayUrlDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$PlayUrlResponseCopyWithImpl<$Res>
    implements $PlayUrlResponseCopyWith<$Res> {
  _$PlayUrlResponseCopyWithImpl(this._self, this._then);

  final PlayUrlResponse _self;
  final $Res Function(PlayUrlResponse) _then;

/// Create a copy of PlayUrlResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(PlayUrlResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as PlayUrlData?,
  ));
}
/// Create a copy of PlayUrlResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayUrlDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $PlayUrlDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlayUrlResponse].
extension PlayUrlResponsePatterns on PlayUrlResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayUrlResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayUrlResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayUrlResponse value)  $default,){
final _that = this;
switch (_that) {
case _PlayUrlResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayUrlResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PlayUrlResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int code,  String message,  PlayUrlData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayUrlResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int code,  String message,  PlayUrlData? data)  $default,) {final _that = this;
switch (_that) {
case _PlayUrlResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int code,  String message,  PlayUrlData? data)?  $default,) {final _that = this;
switch (_that) {
case _PlayUrlResponse() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayUrlResponse implements PlayUrlResponse {
  const _PlayUrlResponse({this.code = 0, this.message = '', this.data});
  factory _PlayUrlResponse.fromJson(Map<String, dynamic> json) => _$PlayUrlResponseFromJson(json);

@override@JsonKey() final  int code;
@override@JsonKey() final  String message;
@override final  PlayUrlData? data;

/// Create a copy of PlayUrlResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayUrlResponseCopyWith<_PlayUrlResponse> get copyWith => __$PlayUrlResponseCopyWithImpl<_PlayUrlResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayUrlResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayUrlResponse&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message,data);
}

@override
String toString() {
    return 'PlayUrlResponse(code: $code, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$PlayUrlResponseCopyWith<$Res> implements $PlayUrlResponseCopyWith<$Res> {
  factory _$PlayUrlResponseCopyWith(_PlayUrlResponse value, $Res Function(_PlayUrlResponse) _then) = __$PlayUrlResponseCopyWithImpl;
@override @useResult
$Res call({
 int code, String message, PlayUrlData? data
});


@override $PlayUrlDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$PlayUrlResponseCopyWithImpl<$Res>
    implements _$PlayUrlResponseCopyWith<$Res> {
  __$PlayUrlResponseCopyWithImpl(this._self, this._then);

  final _PlayUrlResponse _self;
  final $Res Function(_PlayUrlResponse) _then;

/// Create a copy of PlayUrlResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(_PlayUrlResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as PlayUrlData?,
  ));
}

/// Create a copy of PlayUrlResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayUrlDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $PlayUrlDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
