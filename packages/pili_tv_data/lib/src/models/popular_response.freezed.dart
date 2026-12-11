// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'popular_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PopularResponse {

@JsonKey(name: 'code') int get code;@JsonKey(name: 'message') String get message;@JsonKey(name: 'data') PopularData? get data;
/// Create a copy of PopularResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PopularResponseCopyWith<PopularResponse> get copyWith => _$PopularResponseCopyWithImpl<PopularResponse>(this as PopularResponse, _$identity);

  /// Serializes this PopularResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PopularResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PopularResponse&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PopularResponse;
  return Object.hash(runtimeType,_this.code,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as PopularResponse;
  return 'PopularResponse(code: ${_this.code}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $PopularResponseCopyWith<$Res>  {
  factory $PopularResponseCopyWith(PopularResponse value, $Res Function(PopularResponse) _then) = _$PopularResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'code') int code,@JsonKey(name: 'message') String message,@JsonKey(name: 'data') PopularData? data
});


$PopularDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$PopularResponseCopyWithImpl<$Res>
    implements $PopularResponseCopyWith<$Res> {
  _$PopularResponseCopyWithImpl(this._self, this._then);

  final PopularResponse _self;
  final $Res Function(PopularResponse) _then;

/// Create a copy of PopularResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(PopularResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as PopularData?,
  ));
}
/// Create a copy of PopularResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PopularDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $PopularDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [PopularResponse].
extension PopularResponsePatterns on PopularResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PopularResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PopularResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PopularResponse value)  $default,){
final _that = this;
switch (_that) {
case _PopularResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PopularResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PopularResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'code')  int code, @JsonKey(name: 'message')  String message, @JsonKey(name: 'data')  PopularData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PopularResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'code')  int code, @JsonKey(name: 'message')  String message, @JsonKey(name: 'data')  PopularData? data)  $default,) {final _that = this;
switch (_that) {
case _PopularResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'code')  int code, @JsonKey(name: 'message')  String message, @JsonKey(name: 'data')  PopularData? data)?  $default,) {final _that = this;
switch (_that) {
case _PopularResponse() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PopularResponse implements PopularResponse {
  const _PopularResponse({@JsonKey(name: 'code') this.code = 0, @JsonKey(name: 'message') this.message = '', @JsonKey(name: 'data') this.data});
  factory _PopularResponse.fromJson(Map<String, dynamic> json) => _$PopularResponseFromJson(json);

@override@JsonKey(name: 'code') final  int code;
@override@JsonKey(name: 'message') final  String message;
@override@JsonKey(name: 'data') final  PopularData? data;

/// Create a copy of PopularResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PopularResponseCopyWith<_PopularResponse> get copyWith => __$PopularResponseCopyWithImpl<_PopularResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PopularResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PopularResponse&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message,data);
}

@override
String toString() {
    return 'PopularResponse(code: $code, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$PopularResponseCopyWith<$Res> implements $PopularResponseCopyWith<$Res> {
  factory _$PopularResponseCopyWith(_PopularResponse value, $Res Function(_PopularResponse) _then) = __$PopularResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'code') int code,@JsonKey(name: 'message') String message,@JsonKey(name: 'data') PopularData? data
});


@override $PopularDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$PopularResponseCopyWithImpl<$Res>
    implements _$PopularResponseCopyWith<$Res> {
  __$PopularResponseCopyWithImpl(this._self, this._then);

  final _PopularResponse _self;
  final $Res Function(_PopularResponse) _then;

/// Create a copy of PopularResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(_PopularResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as PopularData?,
  ));
}

/// Create a copy of PopularResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PopularDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $PopularDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
