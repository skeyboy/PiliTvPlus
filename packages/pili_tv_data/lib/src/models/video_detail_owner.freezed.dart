// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_detail_owner.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoDetailOwner {

 int get mid; String get name; String get face;
/// Create a copy of VideoDetailOwner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoDetailOwnerCopyWith<VideoDetailOwner> get copyWith => _$VideoDetailOwnerCopyWithImpl<VideoDetailOwner>(this as VideoDetailOwner, _$identity);

  /// Serializes this VideoDetailOwner to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoDetailOwner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoDetailOwner&&(identical(other.mid, _this.mid) || other.mid == _this.mid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.face, _this.face) || other.face == _this.face));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoDetailOwner;
  return Object.hash(runtimeType,_this.mid,_this.name,_this.face);
}

@override
String toString() {
  final _this = this as VideoDetailOwner;
  return 'VideoDetailOwner(mid: ${_this.mid}, name: ${_this.name}, face: ${_this.face})';
}


}

/// @nodoc
abstract mixin class $VideoDetailOwnerCopyWith<$Res>  {
  factory $VideoDetailOwnerCopyWith(VideoDetailOwner value, $Res Function(VideoDetailOwner) _then) = _$VideoDetailOwnerCopyWithImpl;
@useResult
$Res call({
 int mid, String name, String face
});




}
/// @nodoc
class _$VideoDetailOwnerCopyWithImpl<$Res>
    implements $VideoDetailOwnerCopyWith<$Res> {
  _$VideoDetailOwnerCopyWithImpl(this._self, this._then);

  final VideoDetailOwner _self;
  final $Res Function(VideoDetailOwner) _then;

/// Create a copy of VideoDetailOwner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mid = null,Object? name = null,Object? face = null,}) {
  return _then(VideoDetailOwner(
mid: null == mid ? _self.mid : mid // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoDetailOwner].
extension VideoDetailOwnerPatterns on VideoDetailOwner {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoDetailOwner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoDetailOwner() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoDetailOwner value)  $default,){
final _that = this;
switch (_that) {
case _VideoDetailOwner():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoDetailOwner value)?  $default,){
final _that = this;
switch (_that) {
case _VideoDetailOwner() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int mid,  String name,  String face)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoDetailOwner() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int mid,  String name,  String face)  $default,) {final _that = this;
switch (_that) {
case _VideoDetailOwner():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int mid,  String name,  String face)?  $default,) {final _that = this;
switch (_that) {
case _VideoDetailOwner() when $default != null:
return $default(_that.mid,_that.name,_that.face);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoDetailOwner implements VideoDetailOwner {
  const _VideoDetailOwner({this.mid = 0, this.name = '', this.face = ''});
  factory _VideoDetailOwner.fromJson(Map<String, dynamic> json) => _$VideoDetailOwnerFromJson(json);

@override@JsonKey() final  int mid;
@override@JsonKey() final  String name;
@override@JsonKey() final  String face;

/// Create a copy of VideoDetailOwner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoDetailOwnerCopyWith<_VideoDetailOwner> get copyWith => __$VideoDetailOwnerCopyWithImpl<_VideoDetailOwner>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoDetailOwnerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoDetailOwner&&(identical(other.mid, mid) || other.mid == mid)&&(identical(other.name, name) || other.name == name)&&(identical(other.face, face) || other.face == face));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mid,name,face);
}

@override
String toString() {
    return 'VideoDetailOwner(mid: $mid, name: $name, face: $face)';
}


}

/// @nodoc
abstract mixin class _$VideoDetailOwnerCopyWith<$Res> implements $VideoDetailOwnerCopyWith<$Res> {
  factory _$VideoDetailOwnerCopyWith(_VideoDetailOwner value, $Res Function(_VideoDetailOwner) _then) = __$VideoDetailOwnerCopyWithImpl;
@override @useResult
$Res call({
 int mid, String name, String face
});




}
/// @nodoc
class __$VideoDetailOwnerCopyWithImpl<$Res>
    implements _$VideoDetailOwnerCopyWith<$Res> {
  __$VideoDetailOwnerCopyWithImpl(this._self, this._then);

  final _VideoDetailOwner _self;
  final $Res Function(_VideoDetailOwner) _then;

/// Create a copy of VideoDetailOwner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mid = null,Object? name = null,Object? face = null,}) {
  return _then(_VideoDetailOwner(
mid: null == mid ? _self.mid : mid // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
