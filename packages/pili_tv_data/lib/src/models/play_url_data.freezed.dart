// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'play_url_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlayUrlSegment {

 String get url;@JsonKey(name: 'backup_url') List<String> get backupUrl; int get length; int get order;
/// Create a copy of PlayUrlSegment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayUrlSegmentCopyWith<PlayUrlSegment> get copyWith => _$PlayUrlSegmentCopyWithImpl<PlayUrlSegment>(this as PlayUrlSegment, _$identity);

  /// Serializes this PlayUrlSegment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlayUrlSegment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayUrlSegment&&(identical(other.url, _this.url) || other.url == _this.url)&&const DeepCollectionEquality().equals(other.backupUrl, _this.backupUrl)&&(identical(other.length, _this.length) || other.length == _this.length)&&(identical(other.order, _this.order) || other.order == _this.order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayUrlSegment;
  return Object.hash(runtimeType,_this.url,const DeepCollectionEquality().hash(_this.backupUrl),_this.length,_this.order);
}

@override
String toString() {
  final _this = this as PlayUrlSegment;
  return 'PlayUrlSegment(url: ${_this.url}, backupUrl: ${_this.backupUrl}, length: ${_this.length}, order: ${_this.order})';
}


}

/// @nodoc
abstract mixin class $PlayUrlSegmentCopyWith<$Res>  {
  factory $PlayUrlSegmentCopyWith(PlayUrlSegment value, $Res Function(PlayUrlSegment) _then) = _$PlayUrlSegmentCopyWithImpl;
@useResult
$Res call({
 String url,@JsonKey(name: 'backup_url') List<String> backupUrl, int length, int order
});




}
/// @nodoc
class _$PlayUrlSegmentCopyWithImpl<$Res>
    implements $PlayUrlSegmentCopyWith<$Res> {
  _$PlayUrlSegmentCopyWithImpl(this._self, this._then);

  final PlayUrlSegment _self;
  final $Res Function(PlayUrlSegment) _then;

/// Create a copy of PlayUrlSegment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? backupUrl = null,Object? length = null,Object? order = null,}) {
  return _then(PlayUrlSegment(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,backupUrl: null == backupUrl ? _self.backupUrl : backupUrl // ignore: cast_nullable_to_non_nullable
as List<String>,length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as int,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayUrlSegment].
extension PlayUrlSegmentPatterns on PlayUrlSegment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayUrlSegment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayUrlSegment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayUrlSegment value)  $default,){
final _that = this;
switch (_that) {
case _PlayUrlSegment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayUrlSegment value)?  $default,){
final _that = this;
switch (_that) {
case _PlayUrlSegment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url, @JsonKey(name: 'backup_url')  List<String> backupUrl,  int length,  int order)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayUrlSegment() when $default != null:
return $default(_that.url,_that.backupUrl,_that.length,_that.order);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url, @JsonKey(name: 'backup_url')  List<String> backupUrl,  int length,  int order)  $default,) {final _that = this;
switch (_that) {
case _PlayUrlSegment():
return $default(_that.url,_that.backupUrl,_that.length,_that.order);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url, @JsonKey(name: 'backup_url')  List<String> backupUrl,  int length,  int order)?  $default,) {final _that = this;
switch (_that) {
case _PlayUrlSegment() when $default != null:
return $default(_that.url,_that.backupUrl,_that.length,_that.order);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayUrlSegment implements PlayUrlSegment {
  const _PlayUrlSegment({this.url = '', @JsonKey(name: 'backup_url')  List<String> backupUrl = const <String>[], this.length = 0, this.order = 0}): _backupUrl = backupUrl;
  factory _PlayUrlSegment.fromJson(Map<String, dynamic> json) => _$PlayUrlSegmentFromJson(json);

@override@JsonKey() final  String url;
 final  List<String> _backupUrl;
@override@JsonKey(name: 'backup_url') List<String> get backupUrl {
  if (_backupUrl is EqualUnmodifiableListView) return _backupUrl;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_backupUrl);
}

@override@JsonKey() final  int length;
@override@JsonKey() final  int order;

/// Create a copy of PlayUrlSegment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayUrlSegmentCopyWith<_PlayUrlSegment> get copyWith => __$PlayUrlSegmentCopyWithImpl<_PlayUrlSegment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayUrlSegmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayUrlSegment&&(identical(other.url, url) || other.url == url)&&const DeepCollectionEquality().equals(other.backupUrl, _backupUrl)&&(identical(other.length, length) || other.length == length)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,const DeepCollectionEquality().hash(_backupUrl),length,order);
}

@override
String toString() {
    return 'PlayUrlSegment(url: $url, backupUrl: $backupUrl, length: $length, order: $order)';
}


}

/// @nodoc
abstract mixin class _$PlayUrlSegmentCopyWith<$Res> implements $PlayUrlSegmentCopyWith<$Res> {
  factory _$PlayUrlSegmentCopyWith(_PlayUrlSegment value, $Res Function(_PlayUrlSegment) _then) = __$PlayUrlSegmentCopyWithImpl;
@override @useResult
$Res call({
 String url,@JsonKey(name: 'backup_url') List<String> backupUrl, int length, int order
});




}
/// @nodoc
class __$PlayUrlSegmentCopyWithImpl<$Res>
    implements _$PlayUrlSegmentCopyWith<$Res> {
  __$PlayUrlSegmentCopyWithImpl(this._self, this._then);

  final _PlayUrlSegment _self;
  final $Res Function(_PlayUrlSegment) _then;

/// Create a copy of PlayUrlSegment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? backupUrl = null,Object? length = null,Object? order = null,}) {
  return _then(_PlayUrlSegment(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,backupUrl: null == backupUrl ? _self._backupUrl : backupUrl // ignore: cast_nullable_to_non_nullable
as List<String>,length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as int,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PlayUrlData {

 int get quality; int get timelength; List<PlayUrlSegment> get durl;
/// Create a copy of PlayUrlData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayUrlDataCopyWith<PlayUrlData> get copyWith => _$PlayUrlDataCopyWithImpl<PlayUrlData>(this as PlayUrlData, _$identity);

  /// Serializes this PlayUrlData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlayUrlData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayUrlData&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&(identical(other.timelength, _this.timelength) || other.timelength == _this.timelength)&&const DeepCollectionEquality().equals(other.durl, _this.durl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayUrlData;
  return Object.hash(runtimeType,_this.quality,_this.timelength,const DeepCollectionEquality().hash(_this.durl));
}

@override
String toString() {
  final _this = this as PlayUrlData;
  return 'PlayUrlData(quality: ${_this.quality}, timelength: ${_this.timelength}, durl: ${_this.durl})';
}


}

/// @nodoc
abstract mixin class $PlayUrlDataCopyWith<$Res>  {
  factory $PlayUrlDataCopyWith(PlayUrlData value, $Res Function(PlayUrlData) _then) = _$PlayUrlDataCopyWithImpl;
@useResult
$Res call({
 int quality, int timelength, List<PlayUrlSegment> durl
});




}
/// @nodoc
class _$PlayUrlDataCopyWithImpl<$Res>
    implements $PlayUrlDataCopyWith<$Res> {
  _$PlayUrlDataCopyWithImpl(this._self, this._then);

  final PlayUrlData _self;
  final $Res Function(PlayUrlData) _then;

/// Create a copy of PlayUrlData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quality = null,Object? timelength = null,Object? durl = null,}) {
  return _then(PlayUrlData(
quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as int,timelength: null == timelength ? _self.timelength : timelength // ignore: cast_nullable_to_non_nullable
as int,durl: null == durl ? _self.durl : durl // ignore: cast_nullable_to_non_nullable
as List<PlayUrlSegment>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayUrlData].
extension PlayUrlDataPatterns on PlayUrlData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayUrlData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayUrlData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayUrlData value)  $default,){
final _that = this;
switch (_that) {
case _PlayUrlData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayUrlData value)?  $default,){
final _that = this;
switch (_that) {
case _PlayUrlData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int quality,  int timelength,  List<PlayUrlSegment> durl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayUrlData() when $default != null:
return $default(_that.quality,_that.timelength,_that.durl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int quality,  int timelength,  List<PlayUrlSegment> durl)  $default,) {final _that = this;
switch (_that) {
case _PlayUrlData():
return $default(_that.quality,_that.timelength,_that.durl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int quality,  int timelength,  List<PlayUrlSegment> durl)?  $default,) {final _that = this;
switch (_that) {
case _PlayUrlData() when $default != null:
return $default(_that.quality,_that.timelength,_that.durl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayUrlData implements PlayUrlData {
  const _PlayUrlData({this.quality = 0, this.timelength = 0,  List<PlayUrlSegment> durl = const <PlayUrlSegment>[]}): _durl = durl;
  factory _PlayUrlData.fromJson(Map<String, dynamic> json) => _$PlayUrlDataFromJson(json);

@override@JsonKey() final  int quality;
@override@JsonKey() final  int timelength;
 final  List<PlayUrlSegment> _durl;
@override@JsonKey() List<PlayUrlSegment> get durl {
  if (_durl is EqualUnmodifiableListView) return _durl;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_durl);
}


/// Create a copy of PlayUrlData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayUrlDataCopyWith<_PlayUrlData> get copyWith => __$PlayUrlDataCopyWithImpl<_PlayUrlData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayUrlDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayUrlData&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.timelength, timelength) || other.timelength == timelength)&&const DeepCollectionEquality().equals(other.durl, _durl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quality,timelength,const DeepCollectionEquality().hash(_durl));
}

@override
String toString() {
    return 'PlayUrlData(quality: $quality, timelength: $timelength, durl: $durl)';
}


}

/// @nodoc
abstract mixin class _$PlayUrlDataCopyWith<$Res> implements $PlayUrlDataCopyWith<$Res> {
  factory _$PlayUrlDataCopyWith(_PlayUrlData value, $Res Function(_PlayUrlData) _then) = __$PlayUrlDataCopyWithImpl;
@override @useResult
$Res call({
 int quality, int timelength, List<PlayUrlSegment> durl
});




}
/// @nodoc
class __$PlayUrlDataCopyWithImpl<$Res>
    implements _$PlayUrlDataCopyWith<$Res> {
  __$PlayUrlDataCopyWithImpl(this._self, this._then);

  final _PlayUrlData _self;
  final $Res Function(_PlayUrlData) _then;

/// Create a copy of PlayUrlData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quality = null,Object? timelength = null,Object? durl = null,}) {
  return _then(_PlayUrlData(
quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as int,timelength: null == timelength ? _self.timelength : timelength // ignore: cast_nullable_to_non_nullable
as int,durl: null == durl ? _self._durl : durl // ignore: cast_nullable_to_non_nullable
as List<PlayUrlSegment>,
  ));
}


}

// dart format on
