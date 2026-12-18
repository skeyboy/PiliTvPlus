// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_play_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoPlayInfo {

 String get url; List<String> get backupUrls; int get quality; int get durationSeconds; String get audioUrl; List<String> get audioBackupUrls; bool get isDash;
/// Create a copy of VideoPlayInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoPlayInfoCopyWith<VideoPlayInfo> get copyWith => _$VideoPlayInfoCopyWithImpl<VideoPlayInfo>(this as VideoPlayInfo, _$identity);

  /// Serializes this VideoPlayInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoPlayInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoPlayInfo&&(identical(other.url, _this.url) || other.url == _this.url)&&const DeepCollectionEquality().equals(other.backupUrls, _this.backupUrls)&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.audioUrl, _this.audioUrl) || other.audioUrl == _this.audioUrl)&&const DeepCollectionEquality().equals(other.audioBackupUrls, _this.audioBackupUrls)&&(identical(other.isDash, _this.isDash) || other.isDash == _this.isDash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoPlayInfo;
  return Object.hash(runtimeType,_this.url,const DeepCollectionEquality().hash(_this.backupUrls),_this.quality,_this.durationSeconds,_this.audioUrl,const DeepCollectionEquality().hash(_this.audioBackupUrls),_this.isDash);
}

@override
String toString() {
  final _this = this as VideoPlayInfo;
  return 'VideoPlayInfo(url: ${_this.url}, backupUrls: ${_this.backupUrls}, quality: ${_this.quality}, durationSeconds: ${_this.durationSeconds}, audioUrl: ${_this.audioUrl}, audioBackupUrls: ${_this.audioBackupUrls}, isDash: ${_this.isDash})';
}


}

/// @nodoc
abstract mixin class $VideoPlayInfoCopyWith<$Res>  {
  factory $VideoPlayInfoCopyWith(VideoPlayInfo value, $Res Function(VideoPlayInfo) _then) = _$VideoPlayInfoCopyWithImpl;
@useResult
$Res call({
 String url, List<String> backupUrls, int quality, int durationSeconds, String audioUrl, List<String> audioBackupUrls, bool isDash
});




}
/// @nodoc
class _$VideoPlayInfoCopyWithImpl<$Res>
    implements $VideoPlayInfoCopyWith<$Res> {
  _$VideoPlayInfoCopyWithImpl(this._self, this._then);

  final VideoPlayInfo _self;
  final $Res Function(VideoPlayInfo) _then;

/// Create a copy of VideoPlayInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? backupUrls = null,Object? quality = null,Object? durationSeconds = null,Object? audioUrl = null,Object? audioBackupUrls = null,Object? isDash = null,}) {
  return _then(VideoPlayInfo(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,backupUrls: null == backupUrls ? _self.backupUrls : backupUrls // ignore: cast_nullable_to_non_nullable
as List<String>,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as int,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,audioUrl: null == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String,audioBackupUrls: null == audioBackupUrls ? _self.audioBackupUrls : audioBackupUrls // ignore: cast_nullable_to_non_nullable
as List<String>,isDash: null == isDash ? _self.isDash : isDash // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoPlayInfo].
extension VideoPlayInfoPatterns on VideoPlayInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoPlayInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoPlayInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoPlayInfo value)  $default,){
final _that = this;
switch (_that) {
case _VideoPlayInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoPlayInfo value)?  $default,){
final _that = this;
switch (_that) {
case _VideoPlayInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  List<String> backupUrls,  int quality,  int durationSeconds,  String audioUrl,  List<String> audioBackupUrls,  bool isDash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoPlayInfo() when $default != null:
return $default(_that.url,_that.backupUrls,_that.quality,_that.durationSeconds,_that.audioUrl,_that.audioBackupUrls,_that.isDash);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  List<String> backupUrls,  int quality,  int durationSeconds,  String audioUrl,  List<String> audioBackupUrls,  bool isDash)  $default,) {final _that = this;
switch (_that) {
case _VideoPlayInfo():
return $default(_that.url,_that.backupUrls,_that.quality,_that.durationSeconds,_that.audioUrl,_that.audioBackupUrls,_that.isDash);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  List<String> backupUrls,  int quality,  int durationSeconds,  String audioUrl,  List<String> audioBackupUrls,  bool isDash)?  $default,) {final _that = this;
switch (_that) {
case _VideoPlayInfo() when $default != null:
return $default(_that.url,_that.backupUrls,_that.quality,_that.durationSeconds,_that.audioUrl,_that.audioBackupUrls,_that.isDash);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoPlayInfo implements VideoPlayInfo {
  const _VideoPlayInfo({required this.url,  List<String> backupUrls = const <String>[], this.quality = 0, this.durationSeconds = 0, this.audioUrl = '',  List<String> audioBackupUrls = const <String>[], this.isDash = false}): _backupUrls = backupUrls,_audioBackupUrls = audioBackupUrls;
  factory _VideoPlayInfo.fromJson(Map<String, dynamic> json) => _$VideoPlayInfoFromJson(json);

@override final  String url;
 final  List<String> _backupUrls;
@override@JsonKey() List<String> get backupUrls {
  if (_backupUrls is EqualUnmodifiableListView) return _backupUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_backupUrls);
}

@override@JsonKey() final  int quality;
@override@JsonKey() final  int durationSeconds;
@override@JsonKey() final  String audioUrl;
 final  List<String> _audioBackupUrls;
@override@JsonKey() List<String> get audioBackupUrls {
  if (_audioBackupUrls is EqualUnmodifiableListView) return _audioBackupUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audioBackupUrls);
}

@override@JsonKey() final  bool isDash;

/// Create a copy of VideoPlayInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoPlayInfoCopyWith<_VideoPlayInfo> get copyWith => __$VideoPlayInfoCopyWithImpl<_VideoPlayInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoPlayInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoPlayInfo&&(identical(other.url, url) || other.url == url)&&const DeepCollectionEquality().equals(other.backupUrls, _backupUrls)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl)&&const DeepCollectionEquality().equals(other.audioBackupUrls, _audioBackupUrls)&&(identical(other.isDash, isDash) || other.isDash == isDash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,const DeepCollectionEquality().hash(_backupUrls),quality,durationSeconds,audioUrl,const DeepCollectionEquality().hash(_audioBackupUrls),isDash);
}

@override
String toString() {
    return 'VideoPlayInfo(url: $url, backupUrls: $backupUrls, quality: $quality, durationSeconds: $durationSeconds, audioUrl: $audioUrl, audioBackupUrls: $audioBackupUrls, isDash: $isDash)';
}


}

/// @nodoc
abstract mixin class _$VideoPlayInfoCopyWith<$Res> implements $VideoPlayInfoCopyWith<$Res> {
  factory _$VideoPlayInfoCopyWith(_VideoPlayInfo value, $Res Function(_VideoPlayInfo) _then) = __$VideoPlayInfoCopyWithImpl;
@override @useResult
$Res call({
 String url, List<String> backupUrls, int quality, int durationSeconds, String audioUrl, List<String> audioBackupUrls, bool isDash
});




}
/// @nodoc
class __$VideoPlayInfoCopyWithImpl<$Res>
    implements _$VideoPlayInfoCopyWith<$Res> {
  __$VideoPlayInfoCopyWithImpl(this._self, this._then);

  final _VideoPlayInfo _self;
  final $Res Function(_VideoPlayInfo) _then;

/// Create a copy of VideoPlayInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? backupUrls = null,Object? quality = null,Object? durationSeconds = null,Object? audioUrl = null,Object? audioBackupUrls = null,Object? isDash = null,}) {
  return _then(_VideoPlayInfo(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,backupUrls: null == backupUrls ? _self._backupUrls : backupUrls // ignore: cast_nullable_to_non_nullable
as List<String>,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as int,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,audioUrl: null == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String,audioBackupUrls: null == audioBackupUrls ? _self._audioBackupUrls : audioBackupUrls // ignore: cast_nullable_to_non_nullable
as List<String>,isDash: null == isDash ? _self.isDash : isDash // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
