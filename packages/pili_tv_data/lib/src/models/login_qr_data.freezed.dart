// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_qr_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginQrData {

/// Content that has to be rendered as a QR code.
 String get url;/// Opaque key polled until the user confirms the login.
@JsonKey(name: 'qrcode_key') String get qrcodeKey;
/// Create a copy of LoginQrData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginQrDataCopyWith<LoginQrData> get copyWith => _$LoginQrDataCopyWithImpl<LoginQrData>(this as LoginQrData, _$identity);

  /// Serializes this LoginQrData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoginQrData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginQrData&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.qrcodeKey, _this.qrcodeKey) || other.qrcodeKey == _this.qrcodeKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoginQrData;
  return Object.hash(runtimeType,_this.url,_this.qrcodeKey);
}

@override
String toString() {
  final _this = this as LoginQrData;
  return 'LoginQrData(url: ${_this.url}, qrcodeKey: ${_this.qrcodeKey})';
}


}

/// @nodoc
abstract mixin class $LoginQrDataCopyWith<$Res>  {
  factory $LoginQrDataCopyWith(LoginQrData value, $Res Function(LoginQrData) _then) = _$LoginQrDataCopyWithImpl;
@useResult
$Res call({
 String url,@JsonKey(name: 'qrcode_key') String qrcodeKey
});




}
/// @nodoc
class _$LoginQrDataCopyWithImpl<$Res>
    implements $LoginQrDataCopyWith<$Res> {
  _$LoginQrDataCopyWithImpl(this._self, this._then);

  final LoginQrData _self;
  final $Res Function(LoginQrData) _then;

/// Create a copy of LoginQrData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? qrcodeKey = null,}) {
  return _then(LoginQrData(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,qrcodeKey: null == qrcodeKey ? _self.qrcodeKey : qrcodeKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginQrData].
extension LoginQrDataPatterns on LoginQrData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginQrData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginQrData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginQrData value)  $default,){
final _that = this;
switch (_that) {
case _LoginQrData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginQrData value)?  $default,){
final _that = this;
switch (_that) {
case _LoginQrData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url, @JsonKey(name: 'qrcode_key')  String qrcodeKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginQrData() when $default != null:
return $default(_that.url,_that.qrcodeKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url, @JsonKey(name: 'qrcode_key')  String qrcodeKey)  $default,) {final _that = this;
switch (_that) {
case _LoginQrData():
return $default(_that.url,_that.qrcodeKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url, @JsonKey(name: 'qrcode_key')  String qrcodeKey)?  $default,) {final _that = this;
switch (_that) {
case _LoginQrData() when $default != null:
return $default(_that.url,_that.qrcodeKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginQrData implements LoginQrData {
  const _LoginQrData({this.url = '', @JsonKey(name: 'qrcode_key') this.qrcodeKey = ''});
  factory _LoginQrData.fromJson(Map<String, dynamic> json) => _$LoginQrDataFromJson(json);

/// Content that has to be rendered as a QR code.
@override@JsonKey() final  String url;
/// Opaque key polled until the user confirms the login.
@override@JsonKey(name: 'qrcode_key') final  String qrcodeKey;

/// Create a copy of LoginQrData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginQrDataCopyWith<_LoginQrData> get copyWith => __$LoginQrDataCopyWithImpl<_LoginQrData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginQrDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginQrData&&(identical(other.url, url) || other.url == url)&&(identical(other.qrcodeKey, qrcodeKey) || other.qrcodeKey == qrcodeKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,qrcodeKey);
}

@override
String toString() {
    return 'LoginQrData(url: $url, qrcodeKey: $qrcodeKey)';
}


}

/// @nodoc
abstract mixin class _$LoginQrDataCopyWith<$Res> implements $LoginQrDataCopyWith<$Res> {
  factory _$LoginQrDataCopyWith(_LoginQrData value, $Res Function(_LoginQrData) _then) = __$LoginQrDataCopyWithImpl;
@override @useResult
$Res call({
 String url,@JsonKey(name: 'qrcode_key') String qrcodeKey
});




}
/// @nodoc
class __$LoginQrDataCopyWithImpl<$Res>
    implements _$LoginQrDataCopyWith<$Res> {
  __$LoginQrDataCopyWithImpl(this._self, this._then);

  final _LoginQrData _self;
  final $Res Function(_LoginQrData) _then;

/// Create a copy of LoginQrData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? qrcodeKey = null,}) {
  return _then(_LoginQrData(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,qrcodeKey: null == qrcodeKey ? _self.qrcodeKey : qrcodeKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
