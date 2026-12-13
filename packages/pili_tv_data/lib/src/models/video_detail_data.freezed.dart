// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_detail_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoDetailData {

 int get aid; String get bvid; String get title; String get pic; String get desc; VideoDetailOwner get owner; VideoDetailStat get stat; int get duration; List<VideoDetailPage> get pages;/// UP-owner collection this video belongs to; empty when not in one.
@JsonKey(name: 'ugc_season') VideoSeason get season;
/// Create a copy of VideoDetailData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoDetailDataCopyWith<VideoDetailData> get copyWith => _$VideoDetailDataCopyWithImpl<VideoDetailData>(this as VideoDetailData, _$identity);

  /// Serializes this VideoDetailData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoDetailData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoDetailData&&(identical(other.aid, _this.aid) || other.aid == _this.aid)&&(identical(other.bvid, _this.bvid) || other.bvid == _this.bvid)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.pic, _this.pic) || other.pic == _this.pic)&&(identical(other.desc, _this.desc) || other.desc == _this.desc)&&(identical(other.owner, _this.owner) || other.owner == _this.owner)&&(identical(other.stat, _this.stat) || other.stat == _this.stat)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&const DeepCollectionEquality().equals(other.pages, _this.pages)&&(identical(other.season, _this.season) || other.season == _this.season));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoDetailData;
  return Object.hash(runtimeType,_this.aid,_this.bvid,_this.title,_this.pic,_this.desc,_this.owner,_this.stat,_this.duration,const DeepCollectionEquality().hash(_this.pages),_this.season);
}

@override
String toString() {
  final _this = this as VideoDetailData;
  return 'VideoDetailData(aid: ${_this.aid}, bvid: ${_this.bvid}, title: ${_this.title}, pic: ${_this.pic}, desc: ${_this.desc}, owner: ${_this.owner}, stat: ${_this.stat}, duration: ${_this.duration}, pages: ${_this.pages}, season: ${_this.season})';
}


}

/// @nodoc
abstract mixin class $VideoDetailDataCopyWith<$Res>  {
  factory $VideoDetailDataCopyWith(VideoDetailData value, $Res Function(VideoDetailData) _then) = _$VideoDetailDataCopyWithImpl;
@useResult
$Res call({
 int aid, String bvid, String title, String pic, String desc, VideoDetailOwner owner, VideoDetailStat stat, int duration, List<VideoDetailPage> pages,@JsonKey(name: 'ugc_season') VideoSeason season
});


$VideoDetailOwnerCopyWith<$Res> get owner;$VideoDetailStatCopyWith<$Res> get stat;$VideoSeasonCopyWith<$Res> get season;

}
/// @nodoc
class _$VideoDetailDataCopyWithImpl<$Res>
    implements $VideoDetailDataCopyWith<$Res> {
  _$VideoDetailDataCopyWithImpl(this._self, this._then);

  final VideoDetailData _self;
  final $Res Function(VideoDetailData) _then;

/// Create a copy of VideoDetailData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aid = null,Object? bvid = null,Object? title = null,Object? pic = null,Object? desc = null,Object? owner = null,Object? stat = null,Object? duration = null,Object? pages = null,Object? season = null,}) {
  return _then(VideoDetailData(
aid: null == aid ? _self.aid : aid // ignore: cast_nullable_to_non_nullable
as int,bvid: null == bvid ? _self.bvid : bvid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,pic: null == pic ? _self.pic : pic // ignore: cast_nullable_to_non_nullable
as String,desc: null == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as VideoDetailOwner,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as VideoDetailStat,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as List<VideoDetailPage>,season: null == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as VideoSeason,
  ));
}
/// Create a copy of VideoDetailData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoDetailOwnerCopyWith<$Res> get owner {
  
  return $VideoDetailOwnerCopyWith<$Res>(_self.owner, (value) {
    return _then(_self.copyWith(owner: value));
  });
}/// Create a copy of VideoDetailData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoDetailStatCopyWith<$Res> get stat {
  
  return $VideoDetailStatCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}/// Create a copy of VideoDetailData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoSeasonCopyWith<$Res> get season {
  
  return $VideoSeasonCopyWith<$Res>(_self.season, (value) {
    return _then(_self.copyWith(season: value));
  });
}
}


/// Adds pattern-matching-related methods to [VideoDetailData].
extension VideoDetailDataPatterns on VideoDetailData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoDetailData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoDetailData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoDetailData value)  $default,){
final _that = this;
switch (_that) {
case _VideoDetailData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoDetailData value)?  $default,){
final _that = this;
switch (_that) {
case _VideoDetailData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int aid,  String bvid,  String title,  String pic,  String desc,  VideoDetailOwner owner,  VideoDetailStat stat,  int duration,  List<VideoDetailPage> pages, @JsonKey(name: 'ugc_season')  VideoSeason season)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoDetailData() when $default != null:
return $default(_that.aid,_that.bvid,_that.title,_that.pic,_that.desc,_that.owner,_that.stat,_that.duration,_that.pages,_that.season);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int aid,  String bvid,  String title,  String pic,  String desc,  VideoDetailOwner owner,  VideoDetailStat stat,  int duration,  List<VideoDetailPage> pages, @JsonKey(name: 'ugc_season')  VideoSeason season)  $default,) {final _that = this;
switch (_that) {
case _VideoDetailData():
return $default(_that.aid,_that.bvid,_that.title,_that.pic,_that.desc,_that.owner,_that.stat,_that.duration,_that.pages,_that.season);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int aid,  String bvid,  String title,  String pic,  String desc,  VideoDetailOwner owner,  VideoDetailStat stat,  int duration,  List<VideoDetailPage> pages, @JsonKey(name: 'ugc_season')  VideoSeason season)?  $default,) {final _that = this;
switch (_that) {
case _VideoDetailData() when $default != null:
return $default(_that.aid,_that.bvid,_that.title,_that.pic,_that.desc,_that.owner,_that.stat,_that.duration,_that.pages,_that.season);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoDetailData implements VideoDetailData {
  const _VideoDetailData({this.aid = 0, this.bvid = '', this.title = '', this.pic = '', this.desc = '', this.owner = const VideoDetailOwner(), this.stat = const VideoDetailStat(), this.duration = 0,  List<VideoDetailPage> pages = const <VideoDetailPage>[], @JsonKey(name: 'ugc_season') this.season = const VideoSeason()}): _pages = pages;
  factory _VideoDetailData.fromJson(Map<String, dynamic> json) => _$VideoDetailDataFromJson(json);

@override@JsonKey() final  int aid;
@override@JsonKey() final  String bvid;
@override@JsonKey() final  String title;
@override@JsonKey() final  String pic;
@override@JsonKey() final  String desc;
@override@JsonKey() final  VideoDetailOwner owner;
@override@JsonKey() final  VideoDetailStat stat;
@override@JsonKey() final  int duration;
 final  List<VideoDetailPage> _pages;
@override@JsonKey() List<VideoDetailPage> get pages {
  if (_pages is EqualUnmodifiableListView) return _pages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pages);
}

/// UP-owner collection this video belongs to; empty when not in one.
@override@JsonKey(name: 'ugc_season') final  VideoSeason season;

/// Create a copy of VideoDetailData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoDetailDataCopyWith<_VideoDetailData> get copyWith => __$VideoDetailDataCopyWithImpl<_VideoDetailData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoDetailDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoDetailData&&(identical(other.aid, aid) || other.aid == aid)&&(identical(other.bvid, bvid) || other.bvid == bvid)&&(identical(other.title, title) || other.title == title)&&(identical(other.pic, pic) || other.pic == pic)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.stat, stat) || other.stat == stat)&&(identical(other.duration, duration) || other.duration == duration)&&const DeepCollectionEquality().equals(other.pages, _pages)&&(identical(other.season, season) || other.season == season));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,aid,bvid,title,pic,desc,owner,stat,duration,const DeepCollectionEquality().hash(_pages),season);
}

@override
String toString() {
    return 'VideoDetailData(aid: $aid, bvid: $bvid, title: $title, pic: $pic, desc: $desc, owner: $owner, stat: $stat, duration: $duration, pages: $pages, season: $season)';
}


}

/// @nodoc
abstract mixin class _$VideoDetailDataCopyWith<$Res> implements $VideoDetailDataCopyWith<$Res> {
  factory _$VideoDetailDataCopyWith(_VideoDetailData value, $Res Function(_VideoDetailData) _then) = __$VideoDetailDataCopyWithImpl;
@override @useResult
$Res call({
 int aid, String bvid, String title, String pic, String desc, VideoDetailOwner owner, VideoDetailStat stat, int duration, List<VideoDetailPage> pages,@JsonKey(name: 'ugc_season') VideoSeason season
});


@override $VideoDetailOwnerCopyWith<$Res> get owner;@override $VideoDetailStatCopyWith<$Res> get stat;@override $VideoSeasonCopyWith<$Res> get season;

}
/// @nodoc
class __$VideoDetailDataCopyWithImpl<$Res>
    implements _$VideoDetailDataCopyWith<$Res> {
  __$VideoDetailDataCopyWithImpl(this._self, this._then);

  final _VideoDetailData _self;
  final $Res Function(_VideoDetailData) _then;

/// Create a copy of VideoDetailData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aid = null,Object? bvid = null,Object? title = null,Object? pic = null,Object? desc = null,Object? owner = null,Object? stat = null,Object? duration = null,Object? pages = null,Object? season = null,}) {
  return _then(_VideoDetailData(
aid: null == aid ? _self.aid : aid // ignore: cast_nullable_to_non_nullable
as int,bvid: null == bvid ? _self.bvid : bvid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,pic: null == pic ? _self.pic : pic // ignore: cast_nullable_to_non_nullable
as String,desc: null == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as VideoDetailOwner,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as VideoDetailStat,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,pages: null == pages ? _self._pages : pages // ignore: cast_nullable_to_non_nullable
as List<VideoDetailPage>,season: null == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as VideoSeason,
  ));
}

/// Create a copy of VideoDetailData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoDetailOwnerCopyWith<$Res> get owner {
  
  return $VideoDetailOwnerCopyWith<$Res>(_self.owner, (value) {
    return _then(_self.copyWith(owner: value));
  });
}/// Create a copy of VideoDetailData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoDetailStatCopyWith<$Res> get stat {
  
  return $VideoDetailStatCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}/// Create a copy of VideoDetailData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoSeasonCopyWith<$Res> get season {
  
  return $VideoSeasonCopyWith<$Res>(_self.season, (value) {
    return _then(_self.copyWith(season: value));
  });
}
}

// dart format on
