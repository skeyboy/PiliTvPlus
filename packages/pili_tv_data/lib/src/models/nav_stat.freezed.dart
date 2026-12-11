// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nav_stat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NavStat {

 int get following; int get follower;@JsonKey(name: 'dynamic_count') int get dynamicCount;
/// Create a copy of NavStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavStatCopyWith<NavStat> get copyWith => _$NavStatCopyWithImpl<NavStat>(this as NavStat, _$identity);

  /// Serializes this NavStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NavStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavStat&&(identical(other.following, _this.following) || other.following == _this.following)&&(identical(other.follower, _this.follower) || other.follower == _this.follower)&&(identical(other.dynamicCount, _this.dynamicCount) || other.dynamicCount == _this.dynamicCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NavStat;
  return Object.hash(runtimeType,_this.following,_this.follower,_this.dynamicCount);
}

@override
String toString() {
  final _this = this as NavStat;
  return 'NavStat(following: ${_this.following}, follower: ${_this.follower}, dynamicCount: ${_this.dynamicCount})';
}


}

/// @nodoc
abstract mixin class $NavStatCopyWith<$Res>  {
  factory $NavStatCopyWith(NavStat value, $Res Function(NavStat) _then) = _$NavStatCopyWithImpl;
@useResult
$Res call({
 int following, int follower,@JsonKey(name: 'dynamic_count') int dynamicCount
});




}
/// @nodoc
class _$NavStatCopyWithImpl<$Res>
    implements $NavStatCopyWith<$Res> {
  _$NavStatCopyWithImpl(this._self, this._then);

  final NavStat _self;
  final $Res Function(NavStat) _then;

/// Create a copy of NavStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? following = null,Object? follower = null,Object? dynamicCount = null,}) {
  return _then(NavStat(
following: null == following ? _self.following : following // ignore: cast_nullable_to_non_nullable
as int,follower: null == follower ? _self.follower : follower // ignore: cast_nullable_to_non_nullable
as int,dynamicCount: null == dynamicCount ? _self.dynamicCount : dynamicCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NavStat].
extension NavStatPatterns on NavStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NavStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NavStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NavStat value)  $default,){
final _that = this;
switch (_that) {
case _NavStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NavStat value)?  $default,){
final _that = this;
switch (_that) {
case _NavStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int following,  int follower, @JsonKey(name: 'dynamic_count')  int dynamicCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NavStat() when $default != null:
return $default(_that.following,_that.follower,_that.dynamicCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int following,  int follower, @JsonKey(name: 'dynamic_count')  int dynamicCount)  $default,) {final _that = this;
switch (_that) {
case _NavStat():
return $default(_that.following,_that.follower,_that.dynamicCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int following,  int follower, @JsonKey(name: 'dynamic_count')  int dynamicCount)?  $default,) {final _that = this;
switch (_that) {
case _NavStat() when $default != null:
return $default(_that.following,_that.follower,_that.dynamicCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NavStat implements NavStat {
  const _NavStat({this.following = 0, this.follower = 0, @JsonKey(name: 'dynamic_count') this.dynamicCount = 0});
  factory _NavStat.fromJson(Map<String, dynamic> json) => _$NavStatFromJson(json);

@override@JsonKey() final  int following;
@override@JsonKey() final  int follower;
@override@JsonKey(name: 'dynamic_count') final  int dynamicCount;

/// Create a copy of NavStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavStatCopyWith<_NavStat> get copyWith => __$NavStatCopyWithImpl<_NavStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NavStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavStat&&(identical(other.following, following) || other.following == following)&&(identical(other.follower, follower) || other.follower == follower)&&(identical(other.dynamicCount, dynamicCount) || other.dynamicCount == dynamicCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,following,follower,dynamicCount);
}

@override
String toString() {
    return 'NavStat(following: $following, follower: $follower, dynamicCount: $dynamicCount)';
}


}

/// @nodoc
abstract mixin class _$NavStatCopyWith<$Res> implements $NavStatCopyWith<$Res> {
  factory _$NavStatCopyWith(_NavStat value, $Res Function(_NavStat) _then) = __$NavStatCopyWithImpl;
@override @useResult
$Res call({
 int following, int follower,@JsonKey(name: 'dynamic_count') int dynamicCount
});




}
/// @nodoc
class __$NavStatCopyWithImpl<$Res>
    implements _$NavStatCopyWith<$Res> {
  __$NavStatCopyWithImpl(this._self, this._then);

  final _NavStat _self;
  final $Res Function(_NavStat) _then;

/// Create a copy of NavStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? following = null,Object? follower = null,Object? dynamicCount = null,}) {
  return _then(_NavStat(
following: null == following ? _self.following : following // ignore: cast_nullable_to_non_nullable
as int,follower: null == follower ? _self.follower : follower // ignore: cast_nullable_to_non_nullable
as int,dynamicCount: null == dynamicCount ? _self.dynamicCount : dynamicCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
