// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'region_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RegionResponse {

@JsonKey(name: 'code') int get code;@JsonKey(name: 'message') String get message;@JsonKey(name: 'data') RegionData? get data;
/// Create a copy of RegionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegionResponseCopyWith<RegionResponse> get copyWith => _$RegionResponseCopyWithImpl<RegionResponse>(this as RegionResponse, _$identity);

  /// Serializes this RegionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RegionResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegionResponse&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RegionResponse;
  return Object.hash(runtimeType,_this.code,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as RegionResponse;
  return 'RegionResponse(code: ${_this.code}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $RegionResponseCopyWith<$Res>  {
  factory $RegionResponseCopyWith(RegionResponse value, $Res Function(RegionResponse) _then) = _$RegionResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'code') int code,@JsonKey(name: 'message') String message,@JsonKey(name: 'data') RegionData? data
});


$RegionDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$RegionResponseCopyWithImpl<$Res>
    implements $RegionResponseCopyWith<$Res> {
  _$RegionResponseCopyWithImpl(this._self, this._then);

  final RegionResponse _self;
  final $Res Function(RegionResponse) _then;

/// Create a copy of RegionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(RegionResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as RegionData?,
  ));
}
/// Create a copy of RegionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegionDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $RegionDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [RegionResponse].
extension RegionResponsePatterns on RegionResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegionResponse value)  $default,){
final _that = this;
switch (_that) {
case _RegionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _RegionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'code')  int code, @JsonKey(name: 'message')  String message, @JsonKey(name: 'data')  RegionData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegionResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'code')  int code, @JsonKey(name: 'message')  String message, @JsonKey(name: 'data')  RegionData? data)  $default,) {final _that = this;
switch (_that) {
case _RegionResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'code')  int code, @JsonKey(name: 'message')  String message, @JsonKey(name: 'data')  RegionData? data)?  $default,) {final _that = this;
switch (_that) {
case _RegionResponse() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegionResponse implements RegionResponse {
  const _RegionResponse({@JsonKey(name: 'code') this.code = 0, @JsonKey(name: 'message') this.message = '', @JsonKey(name: 'data') this.data});
  factory _RegionResponse.fromJson(Map<String, dynamic> json) => _$RegionResponseFromJson(json);

@override@JsonKey(name: 'code') final  int code;
@override@JsonKey(name: 'message') final  String message;
@override@JsonKey(name: 'data') final  RegionData? data;

/// Create a copy of RegionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegionResponseCopyWith<_RegionResponse> get copyWith => __$RegionResponseCopyWithImpl<_RegionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegionResponse&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message,data);
}

@override
String toString() {
    return 'RegionResponse(code: $code, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$RegionResponseCopyWith<$Res> implements $RegionResponseCopyWith<$Res> {
  factory _$RegionResponseCopyWith(_RegionResponse value, $Res Function(_RegionResponse) _then) = __$RegionResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'code') int code,@JsonKey(name: 'message') String message,@JsonKey(name: 'data') RegionData? data
});


@override $RegionDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$RegionResponseCopyWithImpl<$Res>
    implements _$RegionResponseCopyWith<$Res> {
  __$RegionResponseCopyWithImpl(this._self, this._then);

  final _RegionResponse _self;
  final $Res Function(_RegionResponse) _then;

/// Create a copy of RegionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(_RegionResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as RegionData?,
  ));
}

/// Create a copy of RegionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegionDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $RegionDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
