// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_card_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoCardModel {

 String get id; String get title; String get coverUrl; String get author; String get badge; int get durationSeconds; int get viewCount; int get danmakuCount;
/// Create a copy of VideoCardModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoCardModelCopyWith<VideoCardModel> get copyWith => _$VideoCardModelCopyWithImpl<VideoCardModel>(this as VideoCardModel, _$identity);

  /// Serializes this VideoCardModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoCardModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoCardModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.badge, _this.badge) || other.badge == _this.badge)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.viewCount, _this.viewCount) || other.viewCount == _this.viewCount)&&(identical(other.danmakuCount, _this.danmakuCount) || other.danmakuCount == _this.danmakuCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoCardModel;
  return Object.hash(runtimeType,_this.id,_this.title,_this.coverUrl,_this.author,_this.badge,_this.durationSeconds,_this.viewCount,_this.danmakuCount);
}

@override
String toString() {
  final _this = this as VideoCardModel;
  return 'VideoCardModel(id: ${_this.id}, title: ${_this.title}, coverUrl: ${_this.coverUrl}, author: ${_this.author}, badge: ${_this.badge}, durationSeconds: ${_this.durationSeconds}, viewCount: ${_this.viewCount}, danmakuCount: ${_this.danmakuCount})';
}


}

/// @nodoc
abstract mixin class $VideoCardModelCopyWith<$Res>  {
  factory $VideoCardModelCopyWith(VideoCardModel value, $Res Function(VideoCardModel) _then) = _$VideoCardModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String coverUrl, String author, String badge, int durationSeconds, int viewCount, int danmakuCount
});




}
/// @nodoc
class _$VideoCardModelCopyWithImpl<$Res>
    implements $VideoCardModelCopyWith<$Res> {
  _$VideoCardModelCopyWithImpl(this._self, this._then);

  final VideoCardModel _self;
  final $Res Function(VideoCardModel) _then;

/// Create a copy of VideoCardModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? coverUrl = null,Object? author = null,Object? badge = null,Object? durationSeconds = null,Object? viewCount = null,Object? danmakuCount = null,}) {
  return _then(VideoCardModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,badge: null == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,danmakuCount: null == danmakuCount ? _self.danmakuCount : danmakuCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoCardModel].
extension VideoCardModelPatterns on VideoCardModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoCardModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoCardModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoCardModel value)  $default,){
final _that = this;
switch (_that) {
case _VideoCardModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoCardModel value)?  $default,){
final _that = this;
switch (_that) {
case _VideoCardModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String coverUrl,  String author,  String badge,  int durationSeconds,  int viewCount,  int danmakuCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoCardModel() when $default != null:
return $default(_that.id,_that.title,_that.coverUrl,_that.author,_that.badge,_that.durationSeconds,_that.viewCount,_that.danmakuCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String coverUrl,  String author,  String badge,  int durationSeconds,  int viewCount,  int danmakuCount)  $default,) {final _that = this;
switch (_that) {
case _VideoCardModel():
return $default(_that.id,_that.title,_that.coverUrl,_that.author,_that.badge,_that.durationSeconds,_that.viewCount,_that.danmakuCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String coverUrl,  String author,  String badge,  int durationSeconds,  int viewCount,  int danmakuCount)?  $default,) {final _that = this;
switch (_that) {
case _VideoCardModel() when $default != null:
return $default(_that.id,_that.title,_that.coverUrl,_that.author,_that.badge,_that.durationSeconds,_that.viewCount,_that.danmakuCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoCardModel implements VideoCardModel {
  const _VideoCardModel({required this.id, required this.title, required this.coverUrl, required this.author, this.badge = '', this.durationSeconds = 0, this.viewCount = 0, this.danmakuCount = 0});
  factory _VideoCardModel.fromJson(Map<String, dynamic> json) => _$VideoCardModelFromJson(json);

@override final  String id;
@override final  String title;
@override final  String coverUrl;
@override final  String author;
@override@JsonKey() final  String badge;
@override@JsonKey() final  int durationSeconds;
@override@JsonKey() final  int viewCount;
@override@JsonKey() final  int danmakuCount;

/// Create a copy of VideoCardModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoCardModelCopyWith<_VideoCardModel> get copyWith => __$VideoCardModelCopyWithImpl<_VideoCardModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoCardModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoCardModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.author, author) || other.author == author)&&(identical(other.badge, badge) || other.badge == badge)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.danmakuCount, danmakuCount) || other.danmakuCount == danmakuCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,coverUrl,author,badge,durationSeconds,viewCount,danmakuCount);
}

@override
String toString() {
    return 'VideoCardModel(id: $id, title: $title, coverUrl: $coverUrl, author: $author, badge: $badge, durationSeconds: $durationSeconds, viewCount: $viewCount, danmakuCount: $danmakuCount)';
}


}

/// @nodoc
abstract mixin class _$VideoCardModelCopyWith<$Res> implements $VideoCardModelCopyWith<$Res> {
  factory _$VideoCardModelCopyWith(_VideoCardModel value, $Res Function(_VideoCardModel) _then) = __$VideoCardModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String coverUrl, String author, String badge, int durationSeconds, int viewCount, int danmakuCount
});




}
/// @nodoc
class __$VideoCardModelCopyWithImpl<$Res>
    implements _$VideoCardModelCopyWith<$Res> {
  __$VideoCardModelCopyWithImpl(this._self, this._then);

  final _VideoCardModel _self;
  final $Res Function(_VideoCardModel) _then;

/// Create a copy of VideoCardModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? coverUrl = null,Object? author = null,Object? badge = null,Object? durationSeconds = null,Object? viewCount = null,Object? danmakuCount = null,}) {
  return _then(_VideoCardModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,badge: null == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,danmakuCount: null == danmakuCount ? _self.danmakuCount : danmakuCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
