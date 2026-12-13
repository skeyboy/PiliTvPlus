// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_season.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoSeasonEpisode {

 String get bvid; int get aid; int get cid; String get title;@JsonKey(name: 'cover') String get coverUrl;@JsonKey(name: 'duration') int get durationSeconds;/// One-based position inside the season, used as the episode number.
 int get index;
/// Create a copy of VideoSeasonEpisode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoSeasonEpisodeCopyWith<VideoSeasonEpisode> get copyWith => _$VideoSeasonEpisodeCopyWithImpl<VideoSeasonEpisode>(this as VideoSeasonEpisode, _$identity);

  /// Serializes this VideoSeasonEpisode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoSeasonEpisode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoSeasonEpisode&&(identical(other.bvid, _this.bvid) || other.bvid == _this.bvid)&&(identical(other.aid, _this.aid) || other.aid == _this.aid)&&(identical(other.cid, _this.cid) || other.cid == _this.cid)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.index, _this.index) || other.index == _this.index));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoSeasonEpisode;
  return Object.hash(runtimeType,_this.bvid,_this.aid,_this.cid,_this.title,_this.coverUrl,_this.durationSeconds,_this.index);
}

@override
String toString() {
  final _this = this as VideoSeasonEpisode;
  return 'VideoSeasonEpisode(bvid: ${_this.bvid}, aid: ${_this.aid}, cid: ${_this.cid}, title: ${_this.title}, coverUrl: ${_this.coverUrl}, durationSeconds: ${_this.durationSeconds}, index: ${_this.index})';
}


}

/// @nodoc
abstract mixin class $VideoSeasonEpisodeCopyWith<$Res>  {
  factory $VideoSeasonEpisodeCopyWith(VideoSeasonEpisode value, $Res Function(VideoSeasonEpisode) _then) = _$VideoSeasonEpisodeCopyWithImpl;
@useResult
$Res call({
 String bvid, int aid, int cid, String title,@JsonKey(name: 'cover') String coverUrl,@JsonKey(name: 'duration') int durationSeconds, int index
});




}
/// @nodoc
class _$VideoSeasonEpisodeCopyWithImpl<$Res>
    implements $VideoSeasonEpisodeCopyWith<$Res> {
  _$VideoSeasonEpisodeCopyWithImpl(this._self, this._then);

  final VideoSeasonEpisode _self;
  final $Res Function(VideoSeasonEpisode) _then;

/// Create a copy of VideoSeasonEpisode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bvid = null,Object? aid = null,Object? cid = null,Object? title = null,Object? coverUrl = null,Object? durationSeconds = null,Object? index = null,}) {
  return _then(VideoSeasonEpisode(
bvid: null == bvid ? _self.bvid : bvid // ignore: cast_nullable_to_non_nullable
as String,aid: null == aid ? _self.aid : aid // ignore: cast_nullable_to_non_nullable
as int,cid: null == cid ? _self.cid : cid // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoSeasonEpisode].
extension VideoSeasonEpisodePatterns on VideoSeasonEpisode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoSeasonEpisode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoSeasonEpisode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoSeasonEpisode value)  $default,){
final _that = this;
switch (_that) {
case _VideoSeasonEpisode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoSeasonEpisode value)?  $default,){
final _that = this;
switch (_that) {
case _VideoSeasonEpisode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bvid,  int aid,  int cid,  String title, @JsonKey(name: 'cover')  String coverUrl, @JsonKey(name: 'duration')  int durationSeconds,  int index)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoSeasonEpisode() when $default != null:
return $default(_that.bvid,_that.aid,_that.cid,_that.title,_that.coverUrl,_that.durationSeconds,_that.index);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bvid,  int aid,  int cid,  String title, @JsonKey(name: 'cover')  String coverUrl, @JsonKey(name: 'duration')  int durationSeconds,  int index)  $default,) {final _that = this;
switch (_that) {
case _VideoSeasonEpisode():
return $default(_that.bvid,_that.aid,_that.cid,_that.title,_that.coverUrl,_that.durationSeconds,_that.index);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bvid,  int aid,  int cid,  String title, @JsonKey(name: 'cover')  String coverUrl, @JsonKey(name: 'duration')  int durationSeconds,  int index)?  $default,) {final _that = this;
switch (_that) {
case _VideoSeasonEpisode() when $default != null:
return $default(_that.bvid,_that.aid,_that.cid,_that.title,_that.coverUrl,_that.durationSeconds,_that.index);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoSeasonEpisode implements VideoSeasonEpisode {
  const _VideoSeasonEpisode({this.bvid = '', this.aid = 0, this.cid = 0, this.title = '', @JsonKey(name: 'cover') this.coverUrl = '', @JsonKey(name: 'duration') this.durationSeconds = 0, this.index = 0});
  factory _VideoSeasonEpisode.fromJson(Map<String, dynamic> json) => _$VideoSeasonEpisodeFromJson(json);

@override@JsonKey() final  String bvid;
@override@JsonKey() final  int aid;
@override@JsonKey() final  int cid;
@override@JsonKey() final  String title;
@override@JsonKey(name: 'cover') final  String coverUrl;
@override@JsonKey(name: 'duration') final  int durationSeconds;
/// One-based position inside the season, used as the episode number.
@override@JsonKey() final  int index;

/// Create a copy of VideoSeasonEpisode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoSeasonEpisodeCopyWith<_VideoSeasonEpisode> get copyWith => __$VideoSeasonEpisodeCopyWithImpl<_VideoSeasonEpisode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoSeasonEpisodeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoSeasonEpisode&&(identical(other.bvid, bvid) || other.bvid == bvid)&&(identical(other.aid, aid) || other.aid == aid)&&(identical(other.cid, cid) || other.cid == cid)&&(identical(other.title, title) || other.title == title)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.index, index) || other.index == index));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bvid,aid,cid,title,coverUrl,durationSeconds,index);
}

@override
String toString() {
    return 'VideoSeasonEpisode(bvid: $bvid, aid: $aid, cid: $cid, title: $title, coverUrl: $coverUrl, durationSeconds: $durationSeconds, index: $index)';
}


}

/// @nodoc
abstract mixin class _$VideoSeasonEpisodeCopyWith<$Res> implements $VideoSeasonEpisodeCopyWith<$Res> {
  factory _$VideoSeasonEpisodeCopyWith(_VideoSeasonEpisode value, $Res Function(_VideoSeasonEpisode) _then) = __$VideoSeasonEpisodeCopyWithImpl;
@override @useResult
$Res call({
 String bvid, int aid, int cid, String title,@JsonKey(name: 'cover') String coverUrl,@JsonKey(name: 'duration') int durationSeconds, int index
});




}
/// @nodoc
class __$VideoSeasonEpisodeCopyWithImpl<$Res>
    implements _$VideoSeasonEpisodeCopyWith<$Res> {
  __$VideoSeasonEpisodeCopyWithImpl(this._self, this._then);

  final _VideoSeasonEpisode _self;
  final $Res Function(_VideoSeasonEpisode) _then;

/// Create a copy of VideoSeasonEpisode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bvid = null,Object? aid = null,Object? cid = null,Object? title = null,Object? coverUrl = null,Object? durationSeconds = null,Object? index = null,}) {
  return _then(_VideoSeasonEpisode(
bvid: null == bvid ? _self.bvid : bvid // ignore: cast_nullable_to_non_nullable
as String,aid: null == aid ? _self.aid : aid // ignore: cast_nullable_to_non_nullable
as int,cid: null == cid ? _self.cid : cid // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$VideoSeasonSection {

 List<VideoSeasonEpisode> get episodes;
/// Create a copy of VideoSeasonSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoSeasonSectionCopyWith<VideoSeasonSection> get copyWith => _$VideoSeasonSectionCopyWithImpl<VideoSeasonSection>(this as VideoSeasonSection, _$identity);

  /// Serializes this VideoSeasonSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoSeasonSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoSeasonSection&&const DeepCollectionEquality().equals(other.episodes, _this.episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoSeasonSection;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.episodes));
}

@override
String toString() {
  final _this = this as VideoSeasonSection;
  return 'VideoSeasonSection(episodes: ${_this.episodes})';
}


}

/// @nodoc
abstract mixin class $VideoSeasonSectionCopyWith<$Res>  {
  factory $VideoSeasonSectionCopyWith(VideoSeasonSection value, $Res Function(VideoSeasonSection) _then) = _$VideoSeasonSectionCopyWithImpl;
@useResult
$Res call({
 List<VideoSeasonEpisode> episodes
});




}
/// @nodoc
class _$VideoSeasonSectionCopyWithImpl<$Res>
    implements $VideoSeasonSectionCopyWith<$Res> {
  _$VideoSeasonSectionCopyWithImpl(this._self, this._then);

  final VideoSeasonSection _self;
  final $Res Function(VideoSeasonSection) _then;

/// Create a copy of VideoSeasonSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodes = null,}) {
  return _then(VideoSeasonSection(
episodes: null == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<VideoSeasonEpisode>,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoSeasonSection].
extension VideoSeasonSectionPatterns on VideoSeasonSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoSeasonSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoSeasonSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoSeasonSection value)  $default,){
final _that = this;
switch (_that) {
case _VideoSeasonSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoSeasonSection value)?  $default,){
final _that = this;
switch (_that) {
case _VideoSeasonSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VideoSeasonEpisode> episodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoSeasonSection() when $default != null:
return $default(_that.episodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VideoSeasonEpisode> episodes)  $default,) {final _that = this;
switch (_that) {
case _VideoSeasonSection():
return $default(_that.episodes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VideoSeasonEpisode> episodes)?  $default,) {final _that = this;
switch (_that) {
case _VideoSeasonSection() when $default != null:
return $default(_that.episodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoSeasonSection implements VideoSeasonSection {
  const _VideoSeasonSection({ List<VideoSeasonEpisode> episodes = const <VideoSeasonEpisode>[]}): _episodes = episodes;
  factory _VideoSeasonSection.fromJson(Map<String, dynamic> json) => _$VideoSeasonSectionFromJson(json);

 final  List<VideoSeasonEpisode> _episodes;
@override@JsonKey() List<VideoSeasonEpisode> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}


/// Create a copy of VideoSeasonSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoSeasonSectionCopyWith<_VideoSeasonSection> get copyWith => __$VideoSeasonSectionCopyWithImpl<_VideoSeasonSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoSeasonSectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoSeasonSection&&const DeepCollectionEquality().equals(other.episodes, _episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_episodes));
}

@override
String toString() {
    return 'VideoSeasonSection(episodes: $episodes)';
}


}

/// @nodoc
abstract mixin class _$VideoSeasonSectionCopyWith<$Res> implements $VideoSeasonSectionCopyWith<$Res> {
  factory _$VideoSeasonSectionCopyWith(_VideoSeasonSection value, $Res Function(_VideoSeasonSection) _then) = __$VideoSeasonSectionCopyWithImpl;
@override @useResult
$Res call({
 List<VideoSeasonEpisode> episodes
});




}
/// @nodoc
class __$VideoSeasonSectionCopyWithImpl<$Res>
    implements _$VideoSeasonSectionCopyWith<$Res> {
  __$VideoSeasonSectionCopyWithImpl(this._self, this._then);

  final _VideoSeasonSection _self;
  final $Res Function(_VideoSeasonSection) _then;

/// Create a copy of VideoSeasonSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodes = null,}) {
  return _then(_VideoSeasonSection(
episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<VideoSeasonEpisode>,
  ));
}


}


/// @nodoc
mixin _$VideoSeason {

 int get id; String get title;@JsonKey(name: 'cover') String get coverUrl; List<VideoSeasonSection> get sections;
/// Create a copy of VideoSeason
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoSeasonCopyWith<VideoSeason> get copyWith => _$VideoSeasonCopyWithImpl<VideoSeason>(this as VideoSeason, _$identity);

  /// Serializes this VideoSeason to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoSeason;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoSeason&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&const DeepCollectionEquality().equals(other.sections, _this.sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoSeason;
  return Object.hash(runtimeType,_this.id,_this.title,_this.coverUrl,const DeepCollectionEquality().hash(_this.sections));
}

@override
String toString() {
  final _this = this as VideoSeason;
  return 'VideoSeason(id: ${_this.id}, title: ${_this.title}, coverUrl: ${_this.coverUrl}, sections: ${_this.sections})';
}


}

/// @nodoc
abstract mixin class $VideoSeasonCopyWith<$Res>  {
  factory $VideoSeasonCopyWith(VideoSeason value, $Res Function(VideoSeason) _then) = _$VideoSeasonCopyWithImpl;
@useResult
$Res call({
 int id, String title,@JsonKey(name: 'cover') String coverUrl, List<VideoSeasonSection> sections
});




}
/// @nodoc
class _$VideoSeasonCopyWithImpl<$Res>
    implements $VideoSeasonCopyWith<$Res> {
  _$VideoSeasonCopyWithImpl(this._self, this._then);

  final VideoSeason _self;
  final $Res Function(VideoSeason) _then;

/// Create a copy of VideoSeason
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? coverUrl = null,Object? sections = null,}) {
  return _then(VideoSeason(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<VideoSeasonSection>,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoSeason].
extension VideoSeasonPatterns on VideoSeason {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoSeason value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoSeason() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoSeason value)  $default,){
final _that = this;
switch (_that) {
case _VideoSeason():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoSeason value)?  $default,){
final _that = this;
switch (_that) {
case _VideoSeason() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title, @JsonKey(name: 'cover')  String coverUrl,  List<VideoSeasonSection> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoSeason() when $default != null:
return $default(_that.id,_that.title,_that.coverUrl,_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title, @JsonKey(name: 'cover')  String coverUrl,  List<VideoSeasonSection> sections)  $default,) {final _that = this;
switch (_that) {
case _VideoSeason():
return $default(_that.id,_that.title,_that.coverUrl,_that.sections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title, @JsonKey(name: 'cover')  String coverUrl,  List<VideoSeasonSection> sections)?  $default,) {final _that = this;
switch (_that) {
case _VideoSeason() when $default != null:
return $default(_that.id,_that.title,_that.coverUrl,_that.sections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoSeason implements VideoSeason {
  const _VideoSeason({this.id = 0, this.title = '', @JsonKey(name: 'cover') this.coverUrl = '',  List<VideoSeasonSection> sections = const <VideoSeasonSection>[]}): _sections = sections;
  factory _VideoSeason.fromJson(Map<String, dynamic> json) => _$VideoSeasonFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey() final  String title;
@override@JsonKey(name: 'cover') final  String coverUrl;
 final  List<VideoSeasonSection> _sections;
@override@JsonKey() List<VideoSeasonSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of VideoSeason
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoSeasonCopyWith<_VideoSeason> get copyWith => __$VideoSeasonCopyWithImpl<_VideoSeason>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoSeasonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoSeason&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&const DeepCollectionEquality().equals(other.sections, _sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,coverUrl,const DeepCollectionEquality().hash(_sections));
}

@override
String toString() {
    return 'VideoSeason(id: $id, title: $title, coverUrl: $coverUrl, sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$VideoSeasonCopyWith<$Res> implements $VideoSeasonCopyWith<$Res> {
  factory _$VideoSeasonCopyWith(_VideoSeason value, $Res Function(_VideoSeason) _then) = __$VideoSeasonCopyWithImpl;
@override @useResult
$Res call({
 int id, String title,@JsonKey(name: 'cover') String coverUrl, List<VideoSeasonSection> sections
});




}
/// @nodoc
class __$VideoSeasonCopyWithImpl<$Res>
    implements _$VideoSeasonCopyWith<$Res> {
  __$VideoSeasonCopyWithImpl(this._self, this._then);

  final _VideoSeason _self;
  final $Res Function(_VideoSeason) _then;

/// Create a copy of VideoSeason
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? coverUrl = null,Object? sections = null,}) {
  return _then(_VideoSeason(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<VideoSeasonSection>,
  ));
}


}

// dart format on
