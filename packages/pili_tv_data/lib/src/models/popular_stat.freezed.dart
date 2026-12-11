// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'popular_stat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PopularStat {

@JsonKey(name: 'view') int get view;@JsonKey(name: 'danmaku') int get danmaku;@JsonKey(name: 'reply') int get reply;@JsonKey(name: 'like') int get like;
/// Create a copy of PopularStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PopularStatCopyWith<PopularStat> get copyWith => _$PopularStatCopyWithImpl<PopularStat>(this as PopularStat, _$identity);

  /// Serializes this PopularStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PopularStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PopularStat&&(identical(other.view, _this.view) || other.view == _this.view)&&(identical(other.danmaku, _this.danmaku) || other.danmaku == _this.danmaku)&&(identical(other.reply, _this.reply) || other.reply == _this.reply)&&(identical(other.like, _this.like) || other.like == _this.like));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PopularStat;
  return Object.hash(runtimeType,_this.view,_this.danmaku,_this.reply,_this.like);
}

@override
String toString() {
  final _this = this as PopularStat;
  return 'PopularStat(view: ${_this.view}, danmaku: ${_this.danmaku}, reply: ${_this.reply}, like: ${_this.like})';
}


}

/// @nodoc
abstract mixin class $PopularStatCopyWith<$Res>  {
  factory $PopularStatCopyWith(PopularStat value, $Res Function(PopularStat) _then) = _$PopularStatCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'view') int view,@JsonKey(name: 'danmaku') int danmaku,@JsonKey(name: 'reply') int reply,@JsonKey(name: 'like') int like
});




}
/// @nodoc
class _$PopularStatCopyWithImpl<$Res>
    implements $PopularStatCopyWith<$Res> {
  _$PopularStatCopyWithImpl(this._self, this._then);

  final PopularStat _self;
  final $Res Function(PopularStat) _then;

/// Create a copy of PopularStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? view = null,Object? danmaku = null,Object? reply = null,Object? like = null,}) {
  return _then(PopularStat(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as int,danmaku: null == danmaku ? _self.danmaku : danmaku // ignore: cast_nullable_to_non_nullable
as int,reply: null == reply ? _self.reply : reply // ignore: cast_nullable_to_non_nullable
as int,like: null == like ? _self.like : like // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PopularStat].
extension PopularStatPatterns on PopularStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PopularStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PopularStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PopularStat value)  $default,){
final _that = this;
switch (_that) {
case _PopularStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PopularStat value)?  $default,){
final _that = this;
switch (_that) {
case _PopularStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'view')  int view, @JsonKey(name: 'danmaku')  int danmaku, @JsonKey(name: 'reply')  int reply, @JsonKey(name: 'like')  int like)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PopularStat() when $default != null:
return $default(_that.view,_that.danmaku,_that.reply,_that.like);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'view')  int view, @JsonKey(name: 'danmaku')  int danmaku, @JsonKey(name: 'reply')  int reply, @JsonKey(name: 'like')  int like)  $default,) {final _that = this;
switch (_that) {
case _PopularStat():
return $default(_that.view,_that.danmaku,_that.reply,_that.like);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'view')  int view, @JsonKey(name: 'danmaku')  int danmaku, @JsonKey(name: 'reply')  int reply, @JsonKey(name: 'like')  int like)?  $default,) {final _that = this;
switch (_that) {
case _PopularStat() when $default != null:
return $default(_that.view,_that.danmaku,_that.reply,_that.like);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PopularStat implements PopularStat {
  const _PopularStat({@JsonKey(name: 'view') this.view = 0, @JsonKey(name: 'danmaku') this.danmaku = 0, @JsonKey(name: 'reply') this.reply = 0, @JsonKey(name: 'like') this.like = 0});
  factory _PopularStat.fromJson(Map<String, dynamic> json) => _$PopularStatFromJson(json);

@override@JsonKey(name: 'view') final  int view;
@override@JsonKey(name: 'danmaku') final  int danmaku;
@override@JsonKey(name: 'reply') final  int reply;
@override@JsonKey(name: 'like') final  int like;

/// Create a copy of PopularStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PopularStatCopyWith<_PopularStat> get copyWith => __$PopularStatCopyWithImpl<_PopularStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PopularStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PopularStat&&(identical(other.view, view) || other.view == view)&&(identical(other.danmaku, danmaku) || other.danmaku == danmaku)&&(identical(other.reply, reply) || other.reply == reply)&&(identical(other.like, like) || other.like == like));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,view,danmaku,reply,like);
}

@override
String toString() {
    return 'PopularStat(view: $view, danmaku: $danmaku, reply: $reply, like: $like)';
}


}

/// @nodoc
abstract mixin class _$PopularStatCopyWith<$Res> implements $PopularStatCopyWith<$Res> {
  factory _$PopularStatCopyWith(_PopularStat value, $Res Function(_PopularStat) _then) = __$PopularStatCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'view') int view,@JsonKey(name: 'danmaku') int danmaku,@JsonKey(name: 'reply') int reply,@JsonKey(name: 'like') int like
});




}
/// @nodoc
class __$PopularStatCopyWithImpl<$Res>
    implements _$PopularStatCopyWith<$Res> {
  __$PopularStatCopyWithImpl(this._self, this._then);

  final _PopularStat _self;
  final $Res Function(_PopularStat) _then;

/// Create a copy of PopularStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? view = null,Object? danmaku = null,Object? reply = null,Object? like = null,}) {
  return _then(_PopularStat(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as int,danmaku: null == danmaku ? _self.danmaku : danmaku // ignore: cast_nullable_to_non_nullable
as int,reply: null == reply ? _self.reply : reply // ignore: cast_nullable_to_non_nullable
as int,like: null == like ? _self.like : like // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
