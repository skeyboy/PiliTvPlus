// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'popular_owner.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PopularOwner {

@JsonKey(name: 'mid') int get mid;@JsonKey(name: 'name') String get name;@JsonKey(name: 'face') String get face;
/// Create a copy of PopularOwner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PopularOwnerCopyWith<PopularOwner> get copyWith => _$PopularOwnerCopyWithImpl<PopularOwner>(this as PopularOwner, _$identity);

  /// Serializes this PopularOwner to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PopularOwner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PopularOwner&&(identical(other.mid, _this.mid) || other.mid == _this.mid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.face, _this.face) || other.face == _this.face));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PopularOwner;
  return Object.hash(runtimeType,_this.mid,_this.name,_this.face);
}

@override
String toString() {
  final _this = this as PopularOwner;
  return 'PopularOwner(mid: ${_this.mid}, name: ${_this.name}, face: ${_this.face})';
}


}

/// @nodoc
abstract mixin class $PopularOwnerCopyWith<$Res>  {
  factory $PopularOwnerCopyWith(PopularOwner value, $Res Function(PopularOwner) _then) = _$PopularOwnerCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'mid') int mid,@JsonKey(name: 'name') String name,@JsonKey(name: 'face') String face
});




}
/// @nodoc
class _$PopularOwnerCopyWithImpl<$Res>
    implements $PopularOwnerCopyWith<$Res> {
  _$PopularOwnerCopyWithImpl(this._self, this._then);

  final PopularOwner _self;
  final $Res Function(PopularOwner) _then;

/// Create a copy of PopularOwner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mid = null,Object? name = null,Object? face = null,}) {
  return _then(PopularOwner(
mid: null == mid ? _self.mid : mid // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PopularOwner].
extension PopularOwnerPatterns on PopularOwner {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PopularOwner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PopularOwner() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PopularOwner value)  $default,){
final _that = this;
switch (_that) {
case _PopularOwner():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PopularOwner value)?  $default,){
final _that = this;
switch (_that) {
case _PopularOwner() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'mid')  int mid, @JsonKey(name: 'name')  String name, @JsonKey(name: 'face')  String face)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PopularOwner() when $default != null:
return $default(_that.mid,_that.name,_that.face);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'mid')  int mid, @JsonKey(name: 'name')  String name, @JsonKey(name: 'face')  String face)  $default,) {final _that = this;
switch (_that) {
case _PopularOwner():
return $default(_that.mid,_that.name,_that.face);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'mid')  int mid, @JsonKey(name: 'name')  String name, @JsonKey(name: 'face')  String face)?  $default,) {final _that = this;
switch (_that) {
case _PopularOwner() when $default != null:
return $default(_that.mid,_that.name,_that.face);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PopularOwner implements PopularOwner {
  const _PopularOwner({@JsonKey(name: 'mid') this.mid = 0, @JsonKey(name: 'name') this.name = '', @JsonKey(name: 'face') this.face = ''});
  factory _PopularOwner.fromJson(Map<String, dynamic> json) => _$PopularOwnerFromJson(json);

@override@JsonKey(name: 'mid') final  int mid;
@override@JsonKey(name: 'name') final  String name;
@override@JsonKey(name: 'face') final  String face;

/// Create a copy of PopularOwner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PopularOwnerCopyWith<_PopularOwner> get copyWith => __$PopularOwnerCopyWithImpl<_PopularOwner>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PopularOwnerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PopularOwner&&(identical(other.mid, mid) || other.mid == mid)&&(identical(other.name, name) || other.name == name)&&(identical(other.face, face) || other.face == face));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mid,name,face);
}

@override
String toString() {
    return 'PopularOwner(mid: $mid, name: $name, face: $face)';
}


}

/// @nodoc
abstract mixin class _$PopularOwnerCopyWith<$Res> implements $PopularOwnerCopyWith<$Res> {
  factory _$PopularOwnerCopyWith(_PopularOwner value, $Res Function(_PopularOwner) _then) = __$PopularOwnerCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'mid') int mid,@JsonKey(name: 'name') String name,@JsonKey(name: 'face') String face
});




}
/// @nodoc
class __$PopularOwnerCopyWithImpl<$Res>
    implements _$PopularOwnerCopyWith<$Res> {
  __$PopularOwnerCopyWithImpl(this._self, this._then);

  final _PopularOwner _self;
  final $Res Function(_PopularOwner) _then;

/// Create a copy of PopularOwner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mid = null,Object? name = null,Object? face = null,}) {
  return _then(_PopularOwner(
mid: null == mid ? _self.mid : mid // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
