// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'related_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RelatedResponse {

 int get code; String get message; List<PopularItem> get data;
/// Create a copy of RelatedResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RelatedResponseCopyWith<RelatedResponse> get copyWith => _$RelatedResponseCopyWithImpl<RelatedResponse>(this as RelatedResponse, _$identity);

  /// Serializes this RelatedResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RelatedResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RelatedResponse&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RelatedResponse;
  return Object.hash(runtimeType,_this.code,_this.message,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as RelatedResponse;
  return 'RelatedResponse(code: ${_this.code}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $RelatedResponseCopyWith<$Res>  {
  factory $RelatedResponseCopyWith(RelatedResponse value, $Res Function(RelatedResponse) _then) = _$RelatedResponseCopyWithImpl;
@useResult
$Res call({
 int code, String message, List<PopularItem> data
});




}
/// @nodoc
class _$RelatedResponseCopyWithImpl<$Res>
    implements $RelatedResponseCopyWith<$Res> {
  _$RelatedResponseCopyWithImpl(this._self, this._then);

  final RelatedResponse _self;
  final $Res Function(RelatedResponse) _then;

/// Create a copy of RelatedResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,Object? data = null,}) {
  return _then(RelatedResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<PopularItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [RelatedResponse].
extension RelatedResponsePatterns on RelatedResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RelatedResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RelatedResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RelatedResponse value)  $default,){
final _that = this;
switch (_that) {
case _RelatedResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RelatedResponse value)?  $default,){
final _that = this;
switch (_that) {
case _RelatedResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int code,  String message,  List<PopularItem> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RelatedResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int code,  String message,  List<PopularItem> data)  $default,) {final _that = this;
switch (_that) {
case _RelatedResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int code,  String message,  List<PopularItem> data)?  $default,) {final _that = this;
switch (_that) {
case _RelatedResponse() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RelatedResponse implements RelatedResponse {
  const _RelatedResponse({this.code = 0, this.message = '',  List<PopularItem> data = const <PopularItem>[]}): _data = data;
  factory _RelatedResponse.fromJson(Map<String, dynamic> json) => _$RelatedResponseFromJson(json);

@override@JsonKey() final  int code;
@override@JsonKey() final  String message;
 final  List<PopularItem> _data;
@override@JsonKey() List<PopularItem> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of RelatedResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RelatedResponseCopyWith<_RelatedResponse> get copyWith => __$RelatedResponseCopyWithImpl<_RelatedResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RelatedResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RelatedResponse&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'RelatedResponse(code: $code, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$RelatedResponseCopyWith<$Res> implements $RelatedResponseCopyWith<$Res> {
  factory _$RelatedResponseCopyWith(_RelatedResponse value, $Res Function(_RelatedResponse) _then) = __$RelatedResponseCopyWithImpl;
@override @useResult
$Res call({
 int code, String message, List<PopularItem> data
});




}
/// @nodoc
class __$RelatedResponseCopyWithImpl<$Res>
    implements _$RelatedResponseCopyWith<$Res> {
  __$RelatedResponseCopyWithImpl(this._self, this._then);

  final _RelatedResponse _self;
  final $Res Function(_RelatedResponse) _then;

/// Create a copy of RelatedResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,Object? data = null,}) {
  return _then(_RelatedResponse(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<PopularItem>,
  ));
}


}

// dart format on
