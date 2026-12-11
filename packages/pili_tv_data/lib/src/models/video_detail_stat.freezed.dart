// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_detail_stat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoDetailStat {

 int get view; int get danmaku; int get reply; int get like; int get coin; int get favorite; int get share;
/// Create a copy of VideoDetailStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoDetailStatCopyWith<VideoDetailStat> get copyWith => _$VideoDetailStatCopyWithImpl<VideoDetailStat>(this as VideoDetailStat, _$identity);

  /// Serializes this VideoDetailStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoDetailStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoDetailStat&&(identical(other.view, _this.view) || other.view == _this.view)&&(identical(other.danmaku, _this.danmaku) || other.danmaku == _this.danmaku)&&(identical(other.reply, _this.reply) || other.reply == _this.reply)&&(identical(other.like, _this.like) || other.like == _this.like)&&(identical(other.coin, _this.coin) || other.coin == _this.coin)&&(identical(other.favorite, _this.favorite) || other.favorite == _this.favorite)&&(identical(other.share, _this.share) || other.share == _this.share));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoDetailStat;
  return Object.hash(runtimeType,_this.view,_this.danmaku,_this.reply,_this.like,_this.coin,_this.favorite,_this.share);
}

@override
String toString() {
  final _this = this as VideoDetailStat;
  return 'VideoDetailStat(view: ${_this.view}, danmaku: ${_this.danmaku}, reply: ${_this.reply}, like: ${_this.like}, coin: ${_this.coin}, favorite: ${_this.favorite}, share: ${_this.share})';
}


}

/// @nodoc
abstract mixin class $VideoDetailStatCopyWith<$Res>  {
  factory $VideoDetailStatCopyWith(VideoDetailStat value, $Res Function(VideoDetailStat) _then) = _$VideoDetailStatCopyWithImpl;
@useResult
$Res call({
 int view, int danmaku, int reply, int like, int coin, int favorite, int share
});




}
/// @nodoc
class _$VideoDetailStatCopyWithImpl<$Res>
    implements $VideoDetailStatCopyWith<$Res> {
  _$VideoDetailStatCopyWithImpl(this._self, this._then);

  final VideoDetailStat _self;
  final $Res Function(VideoDetailStat) _then;

/// Create a copy of VideoDetailStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? view = null,Object? danmaku = null,Object? reply = null,Object? like = null,Object? coin = null,Object? favorite = null,Object? share = null,}) {
  return _then(VideoDetailStat(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as int,danmaku: null == danmaku ? _self.danmaku : danmaku // ignore: cast_nullable_to_non_nullable
as int,reply: null == reply ? _self.reply : reply // ignore: cast_nullable_to_non_nullable
as int,like: null == like ? _self.like : like // ignore: cast_nullable_to_non_nullable
as int,coin: null == coin ? _self.coin : coin // ignore: cast_nullable_to_non_nullable
as int,favorite: null == favorite ? _self.favorite : favorite // ignore: cast_nullable_to_non_nullable
as int,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoDetailStat].
extension VideoDetailStatPatterns on VideoDetailStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoDetailStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoDetailStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoDetailStat value)  $default,){
final _that = this;
switch (_that) {
case _VideoDetailStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoDetailStat value)?  $default,){
final _that = this;
switch (_that) {
case _VideoDetailStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int view,  int danmaku,  int reply,  int like,  int coin,  int favorite,  int share)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoDetailStat() when $default != null:
return $default(_that.view,_that.danmaku,_that.reply,_that.like,_that.coin,_that.favorite,_that.share);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int view,  int danmaku,  int reply,  int like,  int coin,  int favorite,  int share)  $default,) {final _that = this;
switch (_that) {
case _VideoDetailStat():
return $default(_that.view,_that.danmaku,_that.reply,_that.like,_that.coin,_that.favorite,_that.share);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int view,  int danmaku,  int reply,  int like,  int coin,  int favorite,  int share)?  $default,) {final _that = this;
switch (_that) {
case _VideoDetailStat() when $default != null:
return $default(_that.view,_that.danmaku,_that.reply,_that.like,_that.coin,_that.favorite,_that.share);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoDetailStat implements VideoDetailStat {
  const _VideoDetailStat({this.view = 0, this.danmaku = 0, this.reply = 0, this.like = 0, this.coin = 0, this.favorite = 0, this.share = 0});
  factory _VideoDetailStat.fromJson(Map<String, dynamic> json) => _$VideoDetailStatFromJson(json);

@override@JsonKey() final  int view;
@override@JsonKey() final  int danmaku;
@override@JsonKey() final  int reply;
@override@JsonKey() final  int like;
@override@JsonKey() final  int coin;
@override@JsonKey() final  int favorite;
@override@JsonKey() final  int share;

/// Create a copy of VideoDetailStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoDetailStatCopyWith<_VideoDetailStat> get copyWith => __$VideoDetailStatCopyWithImpl<_VideoDetailStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoDetailStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoDetailStat&&(identical(other.view, view) || other.view == view)&&(identical(other.danmaku, danmaku) || other.danmaku == danmaku)&&(identical(other.reply, reply) || other.reply == reply)&&(identical(other.like, like) || other.like == like)&&(identical(other.coin, coin) || other.coin == coin)&&(identical(other.favorite, favorite) || other.favorite == favorite)&&(identical(other.share, share) || other.share == share));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,view,danmaku,reply,like,coin,favorite,share);
}

@override
String toString() {
    return 'VideoDetailStat(view: $view, danmaku: $danmaku, reply: $reply, like: $like, coin: $coin, favorite: $favorite, share: $share)';
}


}

/// @nodoc
abstract mixin class _$VideoDetailStatCopyWith<$Res> implements $VideoDetailStatCopyWith<$Res> {
  factory _$VideoDetailStatCopyWith(_VideoDetailStat value, $Res Function(_VideoDetailStat) _then) = __$VideoDetailStatCopyWithImpl;
@override @useResult
$Res call({
 int view, int danmaku, int reply, int like, int coin, int favorite, int share
});




}
/// @nodoc
class __$VideoDetailStatCopyWithImpl<$Res>
    implements _$VideoDetailStatCopyWith<$Res> {
  __$VideoDetailStatCopyWithImpl(this._self, this._then);

  final _VideoDetailStat _self;
  final $Res Function(_VideoDetailStat) _then;

/// Create a copy of VideoDetailStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? view = null,Object? danmaku = null,Object? reply = null,Object? like = null,Object? coin = null,Object? favorite = null,Object? share = null,}) {
  return _then(_VideoDetailStat(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as int,danmaku: null == danmaku ? _self.danmaku : danmaku // ignore: cast_nullable_to_non_nullable
as int,reply: null == reply ? _self.reply : reply // ignore: cast_nullable_to_non_nullable
as int,like: null == like ? _self.like : like // ignore: cast_nullable_to_non_nullable
as int,coin: null == coin ? _self.coin : coin // ignore: cast_nullable_to_non_nullable
as int,favorite: null == favorite ? _self.favorite : favorite // ignore: cast_nullable_to_non_nullable
as int,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
