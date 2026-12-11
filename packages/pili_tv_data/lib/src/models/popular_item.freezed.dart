// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'popular_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PopularItem {

@JsonKey(name: 'bvid') String get bvid;@JsonKey(name: 'pic') String get pic;@JsonKey(name: 'title') String get title;@JsonKey(name: 'owner') PopularOwner get owner;@JsonKey(name: 'stat') PopularStat get stat;@JsonKey(name: 'duration') int get duration;@JsonKey(name: 'pubdate') int get pubdate;@JsonKey(name: 'tid') int get tid;@JsonKey(name: 'tname') String get tname;@JsonKey(name: 'rcmd_reason') Object? get rcmdReason;
/// Create a copy of PopularItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PopularItemCopyWith<PopularItem> get copyWith => _$PopularItemCopyWithImpl<PopularItem>(this as PopularItem, _$identity);

  /// Serializes this PopularItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PopularItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PopularItem&&(identical(other.bvid, _this.bvid) || other.bvid == _this.bvid)&&(identical(other.pic, _this.pic) || other.pic == _this.pic)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.owner, _this.owner) || other.owner == _this.owner)&&(identical(other.stat, _this.stat) || other.stat == _this.stat)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.pubdate, _this.pubdate) || other.pubdate == _this.pubdate)&&(identical(other.tid, _this.tid) || other.tid == _this.tid)&&(identical(other.tname, _this.tname) || other.tname == _this.tname)&&const DeepCollectionEquality().equals(other.rcmdReason, _this.rcmdReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PopularItem;
  return Object.hash(runtimeType,_this.bvid,_this.pic,_this.title,_this.owner,_this.stat,_this.duration,_this.pubdate,_this.tid,_this.tname,const DeepCollectionEquality().hash(_this.rcmdReason));
}

@override
String toString() {
  final _this = this as PopularItem;
  return 'PopularItem(bvid: ${_this.bvid}, pic: ${_this.pic}, title: ${_this.title}, owner: ${_this.owner}, stat: ${_this.stat}, duration: ${_this.duration}, pubdate: ${_this.pubdate}, tid: ${_this.tid}, tname: ${_this.tname}, rcmdReason: ${_this.rcmdReason})';
}


}

/// @nodoc
abstract mixin class $PopularItemCopyWith<$Res>  {
  factory $PopularItemCopyWith(PopularItem value, $Res Function(PopularItem) _then) = _$PopularItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'bvid') String bvid,@JsonKey(name: 'pic') String pic,@JsonKey(name: 'title') String title,@JsonKey(name: 'owner') PopularOwner owner,@JsonKey(name: 'stat') PopularStat stat,@JsonKey(name: 'duration') int duration,@JsonKey(name: 'pubdate') int pubdate,@JsonKey(name: 'tid') int tid,@JsonKey(name: 'tname') String tname,@JsonKey(name: 'rcmd_reason') Object? rcmdReason
});


$PopularOwnerCopyWith<$Res> get owner;$PopularStatCopyWith<$Res> get stat;

}
/// @nodoc
class _$PopularItemCopyWithImpl<$Res>
    implements $PopularItemCopyWith<$Res> {
  _$PopularItemCopyWithImpl(this._self, this._then);

  final PopularItem _self;
  final $Res Function(PopularItem) _then;

/// Create a copy of PopularItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bvid = null,Object? pic = null,Object? title = null,Object? owner = null,Object? stat = null,Object? duration = null,Object? pubdate = null,Object? tid = null,Object? tname = null,Object? rcmdReason = freezed,}) {
  return _then(PopularItem(
bvid: null == bvid ? _self.bvid : bvid // ignore: cast_nullable_to_non_nullable
as String,pic: null == pic ? _self.pic : pic // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as PopularOwner,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as PopularStat,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,pubdate: null == pubdate ? _self.pubdate : pubdate // ignore: cast_nullable_to_non_nullable
as int,tid: null == tid ? _self.tid : tid // ignore: cast_nullable_to_non_nullable
as int,tname: null == tname ? _self.tname : tname // ignore: cast_nullable_to_non_nullable
as String,rcmdReason: freezed == rcmdReason ? _self.rcmdReason : rcmdReason ,
  ));
}
/// Create a copy of PopularItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PopularOwnerCopyWith<$Res> get owner {
  
  return $PopularOwnerCopyWith<$Res>(_self.owner, (value) {
    return _then(_self.copyWith(owner: value));
  });
}/// Create a copy of PopularItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PopularStatCopyWith<$Res> get stat {
  
  return $PopularStatCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}
}


/// Adds pattern-matching-related methods to [PopularItem].
extension PopularItemPatterns on PopularItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PopularItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PopularItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PopularItem value)  $default,){
final _that = this;
switch (_that) {
case _PopularItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PopularItem value)?  $default,){
final _that = this;
switch (_that) {
case _PopularItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'bvid')  String bvid, @JsonKey(name: 'pic')  String pic, @JsonKey(name: 'title')  String title, @JsonKey(name: 'owner')  PopularOwner owner, @JsonKey(name: 'stat')  PopularStat stat, @JsonKey(name: 'duration')  int duration, @JsonKey(name: 'pubdate')  int pubdate, @JsonKey(name: 'tid')  int tid, @JsonKey(name: 'tname')  String tname, @JsonKey(name: 'rcmd_reason')  Object? rcmdReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PopularItem() when $default != null:
return $default(_that.bvid,_that.pic,_that.title,_that.owner,_that.stat,_that.duration,_that.pubdate,_that.tid,_that.tname,_that.rcmdReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'bvid')  String bvid, @JsonKey(name: 'pic')  String pic, @JsonKey(name: 'title')  String title, @JsonKey(name: 'owner')  PopularOwner owner, @JsonKey(name: 'stat')  PopularStat stat, @JsonKey(name: 'duration')  int duration, @JsonKey(name: 'pubdate')  int pubdate, @JsonKey(name: 'tid')  int tid, @JsonKey(name: 'tname')  String tname, @JsonKey(name: 'rcmd_reason')  Object? rcmdReason)  $default,) {final _that = this;
switch (_that) {
case _PopularItem():
return $default(_that.bvid,_that.pic,_that.title,_that.owner,_that.stat,_that.duration,_that.pubdate,_that.tid,_that.tname,_that.rcmdReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'bvid')  String bvid, @JsonKey(name: 'pic')  String pic, @JsonKey(name: 'title')  String title, @JsonKey(name: 'owner')  PopularOwner owner, @JsonKey(name: 'stat')  PopularStat stat, @JsonKey(name: 'duration')  int duration, @JsonKey(name: 'pubdate')  int pubdate, @JsonKey(name: 'tid')  int tid, @JsonKey(name: 'tname')  String tname, @JsonKey(name: 'rcmd_reason')  Object? rcmdReason)?  $default,) {final _that = this;
switch (_that) {
case _PopularItem() when $default != null:
return $default(_that.bvid,_that.pic,_that.title,_that.owner,_that.stat,_that.duration,_that.pubdate,_that.tid,_that.tname,_that.rcmdReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PopularItem implements PopularItem {
  const _PopularItem({@JsonKey(name: 'bvid') this.bvid = '', @JsonKey(name: 'pic') this.pic = '', @JsonKey(name: 'title') this.title = '', @JsonKey(name: 'owner') this.owner = const PopularOwner(), @JsonKey(name: 'stat') this.stat = const PopularStat(), @JsonKey(name: 'duration') this.duration = 0, @JsonKey(name: 'pubdate') this.pubdate = 0, @JsonKey(name: 'tid') this.tid = 0, @JsonKey(name: 'tname') this.tname = '', @JsonKey(name: 'rcmd_reason') this.rcmdReason});
  factory _PopularItem.fromJson(Map<String, dynamic> json) => _$PopularItemFromJson(json);

@override@JsonKey(name: 'bvid') final  String bvid;
@override@JsonKey(name: 'pic') final  String pic;
@override@JsonKey(name: 'title') final  String title;
@override@JsonKey(name: 'owner') final  PopularOwner owner;
@override@JsonKey(name: 'stat') final  PopularStat stat;
@override@JsonKey(name: 'duration') final  int duration;
@override@JsonKey(name: 'pubdate') final  int pubdate;
@override@JsonKey(name: 'tid') final  int tid;
@override@JsonKey(name: 'tname') final  String tname;
@override@JsonKey(name: 'rcmd_reason') final  Object? rcmdReason;

/// Create a copy of PopularItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PopularItemCopyWith<_PopularItem> get copyWith => __$PopularItemCopyWithImpl<_PopularItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PopularItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PopularItem&&(identical(other.bvid, bvid) || other.bvid == bvid)&&(identical(other.pic, pic) || other.pic == pic)&&(identical(other.title, title) || other.title == title)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.stat, stat) || other.stat == stat)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.pubdate, pubdate) || other.pubdate == pubdate)&&(identical(other.tid, tid) || other.tid == tid)&&(identical(other.tname, tname) || other.tname == tname)&&const DeepCollectionEquality().equals(other.rcmdReason, rcmdReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bvid,pic,title,owner,stat,duration,pubdate,tid,tname,const DeepCollectionEquality().hash(rcmdReason));
}

@override
String toString() {
    return 'PopularItem(bvid: $bvid, pic: $pic, title: $title, owner: $owner, stat: $stat, duration: $duration, pubdate: $pubdate, tid: $tid, tname: $tname, rcmdReason: $rcmdReason)';
}


}

/// @nodoc
abstract mixin class _$PopularItemCopyWith<$Res> implements $PopularItemCopyWith<$Res> {
  factory _$PopularItemCopyWith(_PopularItem value, $Res Function(_PopularItem) _then) = __$PopularItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'bvid') String bvid,@JsonKey(name: 'pic') String pic,@JsonKey(name: 'title') String title,@JsonKey(name: 'owner') PopularOwner owner,@JsonKey(name: 'stat') PopularStat stat,@JsonKey(name: 'duration') int duration,@JsonKey(name: 'pubdate') int pubdate,@JsonKey(name: 'tid') int tid,@JsonKey(name: 'tname') String tname,@JsonKey(name: 'rcmd_reason') Object? rcmdReason
});


@override $PopularOwnerCopyWith<$Res> get owner;@override $PopularStatCopyWith<$Res> get stat;

}
/// @nodoc
class __$PopularItemCopyWithImpl<$Res>
    implements _$PopularItemCopyWith<$Res> {
  __$PopularItemCopyWithImpl(this._self, this._then);

  final _PopularItem _self;
  final $Res Function(_PopularItem) _then;

/// Create a copy of PopularItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bvid = null,Object? pic = null,Object? title = null,Object? owner = null,Object? stat = null,Object? duration = null,Object? pubdate = null,Object? tid = null,Object? tname = null,Object? rcmdReason = freezed,}) {
  return _then(_PopularItem(
bvid: null == bvid ? _self.bvid : bvid // ignore: cast_nullable_to_non_nullable
as String,pic: null == pic ? _self.pic : pic // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as PopularOwner,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as PopularStat,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,pubdate: null == pubdate ? _self.pubdate : pubdate // ignore: cast_nullable_to_non_nullable
as int,tid: null == tid ? _self.tid : tid // ignore: cast_nullable_to_non_nullable
as int,tname: null == tname ? _self.tname : tname // ignore: cast_nullable_to_non_nullable
as String,rcmdReason: freezed == rcmdReason ? _self.rcmdReason : rcmdReason ,
  ));
}

/// Create a copy of PopularItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PopularOwnerCopyWith<$Res> get owner {
  
  return $PopularOwnerCopyWith<$Res>(_self.owner, (value) {
    return _then(_self.copyWith(owner: value));
  });
}/// Create a copy of PopularItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PopularStatCopyWith<$Res> get stat {
  
  return $PopularStatCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}
}

// dart format on
