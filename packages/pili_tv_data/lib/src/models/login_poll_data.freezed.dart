// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_poll_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginPollData {

/// Redirect URL carrying the session cookies as query parameters.
 String get url;@JsonKey(name: 'refresh_token') String get refreshToken; int get timestamp; int get code; String get message;
/// Create a copy of LoginPollData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginPollDataCopyWith<LoginPollData> get copyWith => _$LoginPollDataCopyWithImpl<LoginPollData>(this as LoginPollData, _$identity);

  /// Serializes this LoginPollData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoginPollData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginPollData&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.refreshToken, _this.refreshToken) || other.refreshToken == _this.refreshToken)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoginPollData;
  return Object.hash(runtimeType,_this.url,_this.refreshToken,_this.timestamp,_this.code,_this.message);
}

@override
String toString() {
  final _this = this as LoginPollData;
  return 'LoginPollData(url: ${_this.url}, refreshToken: ${_this.refreshToken}, timestamp: ${_this.timestamp}, code: ${_this.code}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $LoginPollDataCopyWith<$Res>  {
  factory $LoginPollDataCopyWith(LoginPollData value, $Res Function(LoginPollData) _then) = _$LoginPollDataCopyWithImpl;
@useResult
$Res call({
 String url,@JsonKey(name: 'refresh_token') String refreshToken, int timestamp, int code, String message
});




}
/// @nodoc
class _$LoginPollDataCopyWithImpl<$Res>
    implements $LoginPollDataCopyWith<$Res> {
  _$LoginPollDataCopyWithImpl(this._self, this._then);

  final LoginPollData _self;
  final $Res Function(LoginPollData) _then;

/// Create a copy of LoginPollData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? refreshToken = null,Object? timestamp = null,Object? code = null,Object? message = null,}) {
  return _then(LoginPollData(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginPollData].
extension LoginPollDataPatterns on LoginPollData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginPollData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginPollData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginPollData value)  $default,){
final _that = this;
switch (_that) {
case _LoginPollData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginPollData value)?  $default,){
final _that = this;
switch (_that) {
case _LoginPollData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url, @JsonKey(name: 'refresh_token')  String refreshToken,  int timestamp,  int code,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginPollData() when $default != null:
return $default(_that.url,_that.refreshToken,_that.timestamp,_that.code,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url, @JsonKey(name: 'refresh_token')  String refreshToken,  int timestamp,  int code,  String message)  $default,) {final _that = this;
switch (_that) {
case _LoginPollData():
return $default(_that.url,_that.refreshToken,_that.timestamp,_that.code,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url, @JsonKey(name: 'refresh_token')  String refreshToken,  int timestamp,  int code,  String message)?  $default,) {final _that = this;
switch (_that) {
case _LoginPollData() when $default != null:
return $default(_that.url,_that.refreshToken,_that.timestamp,_that.code,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginPollData implements LoginPollData {
  const _LoginPollData({this.url = '', @JsonKey(name: 'refresh_token') this.refreshToken = '', this.timestamp = 0, this.code = 0, this.message = ''});
  factory _LoginPollData.fromJson(Map<String, dynamic> json) => _$LoginPollDataFromJson(json);

/// Redirect URL carrying the session cookies as query parameters.
@override@JsonKey() final  String url;
@override@JsonKey(name: 'refresh_token') final  String refreshToken;
@override@JsonKey() final  int timestamp;
@override@JsonKey() final  int code;
@override@JsonKey() final  String message;

/// Create a copy of LoginPollData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginPollDataCopyWith<_LoginPollData> get copyWith => __$LoginPollDataCopyWithImpl<_LoginPollData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginPollDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginPollData&&(identical(other.url, url) || other.url == url)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,refreshToken,timestamp,code,message);
}

@override
String toString() {
    return 'LoginPollData(url: $url, refreshToken: $refreshToken, timestamp: $timestamp, code: $code, message: $message)';
}


}

/// @nodoc
abstract mixin class _$LoginPollDataCopyWith<$Res> implements $LoginPollDataCopyWith<$Res> {
  factory _$LoginPollDataCopyWith(_LoginPollData value, $Res Function(_LoginPollData) _then) = __$LoginPollDataCopyWithImpl;
@override @useResult
$Res call({
 String url,@JsonKey(name: 'refresh_token') String refreshToken, int timestamp, int code, String message
});




}
/// @nodoc
class __$LoginPollDataCopyWithImpl<$Res>
    implements _$LoginPollDataCopyWith<$Res> {
  __$LoginPollDataCopyWithImpl(this._self, this._then);

  final _LoginPollData _self;
  final $Res Function(_LoginPollData) _then;

/// Create a copy of LoginPollData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? refreshToken = null,Object? timestamp = null,Object? code = null,Object? message = null,}) {
  return _then(_LoginPollData(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
