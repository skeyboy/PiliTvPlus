// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nav_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NavResponse {

 int get code; String get message; NavData? get data;
/// Create a copy of NavResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavResponseCopyWith<NavResponse> get copyWith => _$NavResponseCopyWithImpl<NavResponse>(this as NavResponse, _$identity);

  /// Serializes this NavResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NavResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavResponse&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NavResponse;
  return Object.hash(runtimeType,_this.code,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as NavResponse;
  return 'NavResponse(code: ${_this.code}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $NavResponseCopyWith<$Res>  {
  factory $NavResponseCopyWith(NavResponse value, $Res Function(NavResponse) _then) = _$NavResponseCopyWithImpl;
@useResult
$Res call({
 int code, String message, NavData? data
});


$NavDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$NavResponseCopyWithImpl<$Res>
    implements $NavResponseCopyWith<$Res> {
  _$NavResponseCopyWithImpl(this._self, this._then);

  final NavResponse _self;
  final $Res Function(NavResponse) _then;

/// Create a copy of NavResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(NavResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NavData?,
  ));
}
/// Create a copy of NavResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NavDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NavDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [NavResponse].
extension NavResponsePatterns on NavResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NavResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NavResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NavResponse value)  $default,){
final _that = this;
switch (_that) {
case _NavResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NavResponse value)?  $default,){
final _that = this;
switch (_that) {
case _NavResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int code,  String message,  NavData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NavResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int code,  String message,  NavData? data)  $default,) {final _that = this;
switch (_that) {
case _NavResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int code,  String message,  NavData? data)?  $default,) {final _that = this;
switch (_that) {
case _NavResponse() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NavResponse implements NavResponse {
  const _NavResponse({this.code = 0, this.message = '', this.data});
  factory _NavResponse.fromJson(Map<String, dynamic> json) => _$NavResponseFromJson(json);

@override@JsonKey() final  int code;
@override@JsonKey() final  String message;
@override final  NavData? data;

/// Create a copy of NavResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavResponseCopyWith<_NavResponse> get copyWith => __$NavResponseCopyWithImpl<_NavResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NavResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavResponse&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message,data);
}

@override
String toString() {
    return 'NavResponse(code: $code, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$NavResponseCopyWith<$Res> implements $NavResponseCopyWith<$Res> {
  factory _$NavResponseCopyWith(_NavResponse value, $Res Function(_NavResponse) _then) = __$NavResponseCopyWithImpl;
@override @useResult
$Res call({
 int code, String message, NavData? data
});


@override $NavDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$NavResponseCopyWithImpl<$Res>
    implements _$NavResponseCopyWith<$Res> {
  __$NavResponseCopyWithImpl(this._self, this._then);

  final _NavResponse _self;
  final $Res Function(_NavResponse) _then;

/// Create a copy of NavResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(_NavResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NavData?,
  ));
}

/// Create a copy of NavResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NavDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NavDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
