// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_poll_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginPollResponse {

 int get code; String get message; LoginPollData? get data;
/// Create a copy of LoginPollResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginPollResponseCopyWith<LoginPollResponse> get copyWith => _$LoginPollResponseCopyWithImpl<LoginPollResponse>(this as LoginPollResponse, _$identity);

  /// Serializes this LoginPollResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoginPollResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginPollResponse&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoginPollResponse;
  return Object.hash(runtimeType,_this.code,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as LoginPollResponse;
  return 'LoginPollResponse(code: ${_this.code}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $LoginPollResponseCopyWith<$Res>  {
  factory $LoginPollResponseCopyWith(LoginPollResponse value, $Res Function(LoginPollResponse) _then) = _$LoginPollResponseCopyWithImpl;
@useResult
$Res call({
 int code, String message, LoginPollData? data
});


$LoginPollDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$LoginPollResponseCopyWithImpl<$Res>
    implements $LoginPollResponseCopyWith<$Res> {
  _$LoginPollResponseCopyWithImpl(this._self, this._then);

  final LoginPollResponse _self;
  final $Res Function(LoginPollResponse) _then;

/// Create a copy of LoginPollResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(LoginPollResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LoginPollData?,
  ));
}
/// Create a copy of LoginPollResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoginPollDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $LoginPollDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [LoginPollResponse].
extension LoginPollResponsePatterns on LoginPollResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginPollResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginPollResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginPollResponse value)  $default,){
final _that = this;
switch (_that) {
case _LoginPollResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginPollResponse value)?  $default,){
final _that = this;
switch (_that) {
case _LoginPollResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int code,  String message,  LoginPollData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginPollResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int code,  String message,  LoginPollData? data)  $default,) {final _that = this;
switch (_that) {
case _LoginPollResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int code,  String message,  LoginPollData? data)?  $default,) {final _that = this;
switch (_that) {
case _LoginPollResponse() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginPollResponse implements LoginPollResponse {
  const _LoginPollResponse({this.code = 0, this.message = '', this.data});
  factory _LoginPollResponse.fromJson(Map<String, dynamic> json) => _$LoginPollResponseFromJson(json);

@override@JsonKey() final  int code;
@override@JsonKey() final  String message;
@override final  LoginPollData? data;

/// Create a copy of LoginPollResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginPollResponseCopyWith<_LoginPollResponse> get copyWith => __$LoginPollResponseCopyWithImpl<_LoginPollResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginPollResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginPollResponse&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message,data);
}

@override
String toString() {
    return 'LoginPollResponse(code: $code, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$LoginPollResponseCopyWith<$Res> implements $LoginPollResponseCopyWith<$Res> {
  factory _$LoginPollResponseCopyWith(_LoginPollResponse value, $Res Function(_LoginPollResponse) _then) = __$LoginPollResponseCopyWithImpl;
@override @useResult
$Res call({
 int code, String message, LoginPollData? data
});


@override $LoginPollDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$LoginPollResponseCopyWithImpl<$Res>
    implements _$LoginPollResponseCopyWith<$Res> {
  __$LoginPollResponseCopyWithImpl(this._self, this._then);

  final _LoginPollResponse _self;
  final $Res Function(_LoginPollResponse) _then;

/// Create a copy of LoginPollResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(_LoginPollResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LoginPollData?,
  ));
}

/// Create a copy of LoginPollResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoginPollDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $LoginPollDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
