// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_qr_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginQrResponse {

 int get code; String get message; LoginQrData? get data;
/// Create a copy of LoginQrResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginQrResponseCopyWith<LoginQrResponse> get copyWith => _$LoginQrResponseCopyWithImpl<LoginQrResponse>(this as LoginQrResponse, _$identity);

  /// Serializes this LoginQrResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoginQrResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginQrResponse&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoginQrResponse;
  return Object.hash(runtimeType,_this.code,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as LoginQrResponse;
  return 'LoginQrResponse(code: ${_this.code}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $LoginQrResponseCopyWith<$Res>  {
  factory $LoginQrResponseCopyWith(LoginQrResponse value, $Res Function(LoginQrResponse) _then) = _$LoginQrResponseCopyWithImpl;
@useResult
$Res call({
 int code, String message, LoginQrData? data
});


$LoginQrDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$LoginQrResponseCopyWithImpl<$Res>
    implements $LoginQrResponseCopyWith<$Res> {
  _$LoginQrResponseCopyWithImpl(this._self, this._then);

  final LoginQrResponse _self;
  final $Res Function(LoginQrResponse) _then;

/// Create a copy of LoginQrResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(LoginQrResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LoginQrData?,
  ));
}
/// Create a copy of LoginQrResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoginQrDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $LoginQrDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [LoginQrResponse].
extension LoginQrResponsePatterns on LoginQrResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginQrResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginQrResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginQrResponse value)  $default,){
final _that = this;
switch (_that) {
case _LoginQrResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginQrResponse value)?  $default,){
final _that = this;
switch (_that) {
case _LoginQrResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int code,  String message,  LoginQrData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginQrResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int code,  String message,  LoginQrData? data)  $default,) {final _that = this;
switch (_that) {
case _LoginQrResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int code,  String message,  LoginQrData? data)?  $default,) {final _that = this;
switch (_that) {
case _LoginQrResponse() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginQrResponse implements LoginQrResponse {
  const _LoginQrResponse({this.code = 0, this.message = '', this.data});
  factory _LoginQrResponse.fromJson(Map<String, dynamic> json) => _$LoginQrResponseFromJson(json);

@override@JsonKey() final  int code;
@override@JsonKey() final  String message;
@override final  LoginQrData? data;

/// Create a copy of LoginQrResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginQrResponseCopyWith<_LoginQrResponse> get copyWith => __$LoginQrResponseCopyWithImpl<_LoginQrResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginQrResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginQrResponse&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message,data);
}

@override
String toString() {
    return 'LoginQrResponse(code: $code, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$LoginQrResponseCopyWith<$Res> implements $LoginQrResponseCopyWith<$Res> {
  factory _$LoginQrResponseCopyWith(_LoginQrResponse value, $Res Function(_LoginQrResponse) _then) = __$LoginQrResponseCopyWithImpl;
@override @useResult
$Res call({
 int code, String message, LoginQrData? data
});


@override $LoginQrDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$LoginQrResponseCopyWithImpl<$Res>
    implements _$LoginQrResponseCopyWith<$Res> {
  __$LoginQrResponseCopyWithImpl(this._self, this._then);

  final _LoginQrResponse _self;
  final $Res Function(_LoginQrResponse) _then;

/// Create a copy of LoginQrResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(_LoginQrResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LoginQrData?,
  ));
}

/// Create a copy of LoginQrResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoginQrDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $LoginQrDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
