// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoDetailModel {

 int get aid; String get bvid; String get title; String get coverUrl; String get author;/// First part id — the handle the playurl endpoint needs to resolve a
/// stream. `0` means the detail could not be resolved online.
 int get cid; String get description; int get durationSeconds; int get viewCount; int get danmakuCount; int get likeCount; List<VideoCardModel> get related;/// UP-owner collection this video belongs to, flattened into episodes.
/// Empty when the upload is not part of a season.
 String get seasonTitle; List<VideoSeasonEpisode> get episodes;
/// Create a copy of VideoDetailModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoDetailModelCopyWith<VideoDetailModel> get copyWith => _$VideoDetailModelCopyWithImpl<VideoDetailModel>(this as VideoDetailModel, _$identity);

  /// Serializes this VideoDetailModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoDetailModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoDetailModel&&(identical(other.aid, _this.aid) || other.aid == _this.aid)&&(identical(other.bvid, _this.bvid) || other.bvid == _this.bvid)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.cid, _this.cid) || other.cid == _this.cid)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.viewCount, _this.viewCount) || other.viewCount == _this.viewCount)&&(identical(other.danmakuCount, _this.danmakuCount) || other.danmakuCount == _this.danmakuCount)&&(identical(other.likeCount, _this.likeCount) || other.likeCount == _this.likeCount)&&const DeepCollectionEquality().equals(other.related, _this.related)&&(identical(other.seasonTitle, _this.seasonTitle) || other.seasonTitle == _this.seasonTitle)&&const DeepCollectionEquality().equals(other.episodes, _this.episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoDetailModel;
  return Object.hash(runtimeType,_this.aid,_this.bvid,_this.title,_this.coverUrl,_this.author,_this.cid,_this.description,_this.durationSeconds,_this.viewCount,_this.danmakuCount,_this.likeCount,const DeepCollectionEquality().hash(_this.related),_this.seasonTitle,const DeepCollectionEquality().hash(_this.episodes));
}

@override
String toString() {
  final _this = this as VideoDetailModel;
  return 'VideoDetailModel(aid: ${_this.aid}, bvid: ${_this.bvid}, title: ${_this.title}, coverUrl: ${_this.coverUrl}, author: ${_this.author}, cid: ${_this.cid}, description: ${_this.description}, durationSeconds: ${_this.durationSeconds}, viewCount: ${_this.viewCount}, danmakuCount: ${_this.danmakuCount}, likeCount: ${_this.likeCount}, related: ${_this.related}, seasonTitle: ${_this.seasonTitle}, episodes: ${_this.episodes})';
}


}

/// @nodoc
abstract mixin class $VideoDetailModelCopyWith<$Res>  {
  factory $VideoDetailModelCopyWith(VideoDetailModel value, $Res Function(VideoDetailModel) _then) = _$VideoDetailModelCopyWithImpl;
@useResult
$Res call({
 int aid, String bvid, String title, String coverUrl, String author, int cid, String description, int durationSeconds, int viewCount, int danmakuCount, int likeCount, List<VideoCardModel> related, String seasonTitle, List<VideoSeasonEpisode> episodes
});




}
/// @nodoc
class _$VideoDetailModelCopyWithImpl<$Res>
    implements $VideoDetailModelCopyWith<$Res> {
  _$VideoDetailModelCopyWithImpl(this._self, this._then);

  final VideoDetailModel _self;
  final $Res Function(VideoDetailModel) _then;

/// Create a copy of VideoDetailModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aid = null,Object? bvid = null,Object? title = null,Object? coverUrl = null,Object? author = null,Object? cid = null,Object? description = null,Object? durationSeconds = null,Object? viewCount = null,Object? danmakuCount = null,Object? likeCount = null,Object? related = null,Object? seasonTitle = null,Object? episodes = null,}) {
  return _then(VideoDetailModel(
aid: null == aid ? _self.aid : aid // ignore: cast_nullable_to_non_nullable
as int,bvid: null == bvid ? _self.bvid : bvid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,cid: null == cid ? _self.cid : cid // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,danmakuCount: null == danmakuCount ? _self.danmakuCount : danmakuCount // ignore: cast_nullable_to_non_nullable
as int,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,related: null == related ? _self.related : related // ignore: cast_nullable_to_non_nullable
as List<VideoCardModel>,seasonTitle: null == seasonTitle ? _self.seasonTitle : seasonTitle // ignore: cast_nullable_to_non_nullable
as String,episodes: null == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<VideoSeasonEpisode>,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoDetailModel].
extension VideoDetailModelPatterns on VideoDetailModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoDetailModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoDetailModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoDetailModel value)  $default,){
final _that = this;
switch (_that) {
case _VideoDetailModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoDetailModel value)?  $default,){
final _that = this;
switch (_that) {
case _VideoDetailModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int aid,  String bvid,  String title,  String coverUrl,  String author,  int cid,  String description,  int durationSeconds,  int viewCount,  int danmakuCount,  int likeCount,  List<VideoCardModel> related,  String seasonTitle,  List<VideoSeasonEpisode> episodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoDetailModel() when $default != null:
return $default(_that.aid,_that.bvid,_that.title,_that.coverUrl,_that.author,_that.cid,_that.description,_that.durationSeconds,_that.viewCount,_that.danmakuCount,_that.likeCount,_that.related,_that.seasonTitle,_that.episodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int aid,  String bvid,  String title,  String coverUrl,  String author,  int cid,  String description,  int durationSeconds,  int viewCount,  int danmakuCount,  int likeCount,  List<VideoCardModel> related,  String seasonTitle,  List<VideoSeasonEpisode> episodes)  $default,) {final _that = this;
switch (_that) {
case _VideoDetailModel():
return $default(_that.aid,_that.bvid,_that.title,_that.coverUrl,_that.author,_that.cid,_that.description,_that.durationSeconds,_that.viewCount,_that.danmakuCount,_that.likeCount,_that.related,_that.seasonTitle,_that.episodes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int aid,  String bvid,  String title,  String coverUrl,  String author,  int cid,  String description,  int durationSeconds,  int viewCount,  int danmakuCount,  int likeCount,  List<VideoCardModel> related,  String seasonTitle,  List<VideoSeasonEpisode> episodes)?  $default,) {final _that = this;
switch (_that) {
case _VideoDetailModel() when $default != null:
return $default(_that.aid,_that.bvid,_that.title,_that.coverUrl,_that.author,_that.cid,_that.description,_that.durationSeconds,_that.viewCount,_that.danmakuCount,_that.likeCount,_that.related,_that.seasonTitle,_that.episodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoDetailModel implements VideoDetailModel {
  const _VideoDetailModel({this.aid = 0, required this.bvid, required this.title, required this.coverUrl, required this.author, this.cid = 0, this.description = '', this.durationSeconds = 0, this.viewCount = 0, this.danmakuCount = 0, this.likeCount = 0,  List<VideoCardModel> related = const <VideoCardModel>[], this.seasonTitle = '',  List<VideoSeasonEpisode> episodes = const <VideoSeasonEpisode>[]}): _related = related,_episodes = episodes;
  factory _VideoDetailModel.fromJson(Map<String, dynamic> json) => _$VideoDetailModelFromJson(json);

@override@JsonKey() final  int aid;
@override final  String bvid;
@override final  String title;
@override final  String coverUrl;
@override final  String author;
/// First part id — the handle the playurl endpoint needs to resolve a
/// stream. `0` means the detail could not be resolved online.
@override@JsonKey() final  int cid;
@override@JsonKey() final  String description;
@override@JsonKey() final  int durationSeconds;
@override@JsonKey() final  int viewCount;
@override@JsonKey() final  int danmakuCount;
@override@JsonKey() final  int likeCount;
 final  List<VideoCardModel> _related;
@override@JsonKey() List<VideoCardModel> get related {
  if (_related is EqualUnmodifiableListView) return _related;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_related);
}

/// UP-owner collection this video belongs to, flattened into episodes.
/// Empty when the upload is not part of a season.
@override@JsonKey() final  String seasonTitle;
 final  List<VideoSeasonEpisode> _episodes;
@override@JsonKey() List<VideoSeasonEpisode> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}


/// Create a copy of VideoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoDetailModelCopyWith<_VideoDetailModel> get copyWith => __$VideoDetailModelCopyWithImpl<_VideoDetailModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoDetailModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoDetailModel&&(identical(other.aid, aid) || other.aid == aid)&&(identical(other.bvid, bvid) || other.bvid == bvid)&&(identical(other.title, title) || other.title == title)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.author, author) || other.author == author)&&(identical(other.cid, cid) || other.cid == cid)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.danmakuCount, danmakuCount) || other.danmakuCount == danmakuCount)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&const DeepCollectionEquality().equals(other.related, _related)&&(identical(other.seasonTitle, seasonTitle) || other.seasonTitle == seasonTitle)&&const DeepCollectionEquality().equals(other.episodes, _episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,aid,bvid,title,coverUrl,author,cid,description,durationSeconds,viewCount,danmakuCount,likeCount,const DeepCollectionEquality().hash(_related),seasonTitle,const DeepCollectionEquality().hash(_episodes));
}

@override
String toString() {
    return 'VideoDetailModel(aid: $aid, bvid: $bvid, title: $title, coverUrl: $coverUrl, author: $author, cid: $cid, description: $description, durationSeconds: $durationSeconds, viewCount: $viewCount, danmakuCount: $danmakuCount, likeCount: $likeCount, related: $related, seasonTitle: $seasonTitle, episodes: $episodes)';
}


}

/// @nodoc
abstract mixin class _$VideoDetailModelCopyWith<$Res> implements $VideoDetailModelCopyWith<$Res> {
  factory _$VideoDetailModelCopyWith(_VideoDetailModel value, $Res Function(_VideoDetailModel) _then) = __$VideoDetailModelCopyWithImpl;
@override @useResult
$Res call({
 int aid, String bvid, String title, String coverUrl, String author, int cid, String description, int durationSeconds, int viewCount, int danmakuCount, int likeCount, List<VideoCardModel> related, String seasonTitle, List<VideoSeasonEpisode> episodes
});




}
/// @nodoc
class __$VideoDetailModelCopyWithImpl<$Res>
    implements _$VideoDetailModelCopyWith<$Res> {
  __$VideoDetailModelCopyWithImpl(this._self, this._then);

  final _VideoDetailModel _self;
  final $Res Function(_VideoDetailModel) _then;

/// Create a copy of VideoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aid = null,Object? bvid = null,Object? title = null,Object? coverUrl = null,Object? author = null,Object? cid = null,Object? description = null,Object? durationSeconds = null,Object? viewCount = null,Object? danmakuCount = null,Object? likeCount = null,Object? related = null,Object? seasonTitle = null,Object? episodes = null,}) {
  return _then(_VideoDetailModel(
aid: null == aid ? _self.aid : aid // ignore: cast_nullable_to_non_nullable
as int,bvid: null == bvid ? _self.bvid : bvid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,cid: null == cid ? _self.cid : cid // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,danmakuCount: null == danmakuCount ? _self.danmakuCount : danmakuCount // ignore: cast_nullable_to_non_nullable
as int,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,related: null == related ? _self._related : related // ignore: cast_nullable_to_non_nullable
as List<VideoCardModel>,seasonTitle: null == seasonTitle ? _self.seasonTitle : seasonTitle // ignore: cast_nullable_to_non_nullable
as String,episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<VideoSeasonEpisode>,
  ));
}


}

// dart format on
