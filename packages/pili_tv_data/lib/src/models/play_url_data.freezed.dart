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
mixin _$PlayUrlDashStream {

 int get id;@JsonKey(name: 'base_url', readValue: _readBaseUrl) String get baseUrl;@JsonKey(name: 'backup_url', readValue: _readBackupUrl) List<String> get backupUrl; int get bandwidth;@JsonKey(name: 'mime_type', readValue: _readMimeType) String get mimeType; String get codecs; int get width; int get height;@JsonKey(name: 'frame_rate', readValue: _readFrameRate) String get frameRate;
/// Create a copy of PlayUrlDashStream
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayUrlDashStreamCopyWith<PlayUrlDashStream> get copyWith => _$PlayUrlDashStreamCopyWithImpl<PlayUrlDashStream>(this as PlayUrlDashStream, _$identity);

  /// Serializes this PlayUrlDashStream to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlayUrlDashStream;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayUrlDashStream&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&const DeepCollectionEquality().equals(other.backupUrl, _this.backupUrl)&&(identical(other.bandwidth, _this.bandwidth) || other.bandwidth == _this.bandwidth)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.codecs, _this.codecs) || other.codecs == _this.codecs)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.frameRate, _this.frameRate) || other.frameRate == _this.frameRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayUrlDashStream;
  return Object.hash(runtimeType,_this.id,_this.baseUrl,const DeepCollectionEquality().hash(_this.backupUrl),_this.bandwidth,_this.mimeType,_this.codecs,_this.width,_this.height,_this.frameRate);
}

@override
String toString() {
  final _this = this as PlayUrlDashStream;
  return 'PlayUrlDashStream(id: ${_this.id}, baseUrl: ${_this.baseUrl}, backupUrl: ${_this.backupUrl}, bandwidth: ${_this.bandwidth}, mimeType: ${_this.mimeType}, codecs: ${_this.codecs}, width: ${_this.width}, height: ${_this.height}, frameRate: ${_this.frameRate})';
}


}

/// @nodoc
abstract mixin class $PlayUrlDashStreamCopyWith<$Res>  {
  factory $PlayUrlDashStreamCopyWith(PlayUrlDashStream value, $Res Function(PlayUrlDashStream) _then) = _$PlayUrlDashStreamCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'base_url', readValue: _readBaseUrl) String baseUrl,@JsonKey(name: 'backup_url', readValue: _readBackupUrl) List<String> backupUrl, int bandwidth,@JsonKey(name: 'mime_type', readValue: _readMimeType) String mimeType, String codecs, int width, int height,@JsonKey(name: 'frame_rate', readValue: _readFrameRate) String frameRate
});




}
/// @nodoc
class _$PlayUrlDashStreamCopyWithImpl<$Res>
    implements $PlayUrlDashStreamCopyWith<$Res> {
  _$PlayUrlDashStreamCopyWithImpl(this._self, this._then);

  final PlayUrlDashStream _self;
  final $Res Function(PlayUrlDashStream) _then;

/// Create a copy of PlayUrlDashStream
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? baseUrl = null,Object? backupUrl = null,Object? bandwidth = null,Object? mimeType = null,Object? codecs = null,Object? width = null,Object? height = null,Object? frameRate = null,}) {
  return _then(PlayUrlDashStream(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,backupUrl: null == backupUrl ? _self.backupUrl : backupUrl // ignore: cast_nullable_to_non_nullable
as List<String>,bandwidth: null == bandwidth ? _self.bandwidth : bandwidth // ignore: cast_nullable_to_non_nullable
as int,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,codecs: null == codecs ? _self.codecs : codecs // ignore: cast_nullable_to_non_nullable
as String,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,frameRate: null == frameRate ? _self.frameRate : frameRate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayUrlDashStream].
extension PlayUrlDashStreamPatterns on PlayUrlDashStream {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayUrlDashStream value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayUrlDashStream() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayUrlDashStream value)  $default,){
final _that = this;
switch (_that) {
case _PlayUrlDashStream():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayUrlDashStream value)?  $default,){
final _that = this;
switch (_that) {
case _PlayUrlDashStream() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'base_url', readValue: _readBaseUrl)  String baseUrl, @JsonKey(name: 'backup_url', readValue: _readBackupUrl)  List<String> backupUrl,  int bandwidth, @JsonKey(name: 'mime_type', readValue: _readMimeType)  String mimeType,  String codecs,  int width,  int height, @JsonKey(name: 'frame_rate', readValue: _readFrameRate)  String frameRate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayUrlDashStream() when $default != null:
return $default(_that.id,_that.baseUrl,_that.backupUrl,_that.bandwidth,_that.mimeType,_that.codecs,_that.width,_that.height,_that.frameRate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'base_url', readValue: _readBaseUrl)  String baseUrl, @JsonKey(name: 'backup_url', readValue: _readBackupUrl)  List<String> backupUrl,  int bandwidth, @JsonKey(name: 'mime_type', readValue: _readMimeType)  String mimeType,  String codecs,  int width,  int height, @JsonKey(name: 'frame_rate', readValue: _readFrameRate)  String frameRate)  $default,) {final _that = this;
switch (_that) {
case _PlayUrlDashStream():
return $default(_that.id,_that.baseUrl,_that.backupUrl,_that.bandwidth,_that.mimeType,_that.codecs,_that.width,_that.height,_that.frameRate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'base_url', readValue: _readBaseUrl)  String baseUrl, @JsonKey(name: 'backup_url', readValue: _readBackupUrl)  List<String> backupUrl,  int bandwidth, @JsonKey(name: 'mime_type', readValue: _readMimeType)  String mimeType,  String codecs,  int width,  int height, @JsonKey(name: 'frame_rate', readValue: _readFrameRate)  String frameRate)?  $default,) {final _that = this;
switch (_that) {
case _PlayUrlDashStream() when $default != null:
return $default(_that.id,_that.baseUrl,_that.backupUrl,_that.bandwidth,_that.mimeType,_that.codecs,_that.width,_that.height,_that.frameRate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayUrlDashStream implements PlayUrlDashStream {
  const _PlayUrlDashStream({this.id = 0, @JsonKey(name: 'base_url', readValue: _readBaseUrl) this.baseUrl = '', @JsonKey(name: 'backup_url', readValue: _readBackupUrl)  List<String> backupUrl = const <String>[], this.bandwidth = 0, @JsonKey(name: 'mime_type', readValue: _readMimeType) this.mimeType = '', this.codecs = '', this.width = 0, this.height = 0, @JsonKey(name: 'frame_rate', readValue: _readFrameRate) this.frameRate = ''}): _backupUrl = backupUrl;
  factory _PlayUrlDashStream.fromJson(Map<String, dynamic> json) => _$PlayUrlDashStreamFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey(name: 'base_url', readValue: _readBaseUrl) final  String baseUrl;
 final  List<String> _backupUrl;
@override@JsonKey(name: 'backup_url', readValue: _readBackupUrl) List<String> get backupUrl {
  if (_backupUrl is EqualUnmodifiableListView) return _backupUrl;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_backupUrl);
}

@override@JsonKey() final  int bandwidth;
@override@JsonKey(name: 'mime_type', readValue: _readMimeType) final  String mimeType;
@override@JsonKey() final  String codecs;
@override@JsonKey() final  int width;
@override@JsonKey() final  int height;
@override@JsonKey(name: 'frame_rate', readValue: _readFrameRate) final  String frameRate;

/// Create a copy of PlayUrlDashStream
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayUrlDashStreamCopyWith<_PlayUrlDashStream> get copyWith => __$PlayUrlDashStreamCopyWithImpl<_PlayUrlDashStream>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayUrlDashStreamToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayUrlDashStream&&(identical(other.id, id) || other.id == id)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&const DeepCollectionEquality().equals(other.backupUrl, _backupUrl)&&(identical(other.bandwidth, bandwidth) || other.bandwidth == bandwidth)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.codecs, codecs) || other.codecs == codecs)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.frameRate, frameRate) || other.frameRate == frameRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,baseUrl,const DeepCollectionEquality().hash(_backupUrl),bandwidth,mimeType,codecs,width,height,frameRate);
}

@override
String toString() {
    return 'PlayUrlDashStream(id: $id, baseUrl: $baseUrl, backupUrl: $backupUrl, bandwidth: $bandwidth, mimeType: $mimeType, codecs: $codecs, width: $width, height: $height, frameRate: $frameRate)';
}


}

/// @nodoc
abstract mixin class _$PlayUrlDashStreamCopyWith<$Res> implements $PlayUrlDashStreamCopyWith<$Res> {
  factory _$PlayUrlDashStreamCopyWith(_PlayUrlDashStream value, $Res Function(_PlayUrlDashStream) _then) = __$PlayUrlDashStreamCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'base_url', readValue: _readBaseUrl) String baseUrl,@JsonKey(name: 'backup_url', readValue: _readBackupUrl) List<String> backupUrl, int bandwidth,@JsonKey(name: 'mime_type', readValue: _readMimeType) String mimeType, String codecs, int width, int height,@JsonKey(name: 'frame_rate', readValue: _readFrameRate) String frameRate
});




}
/// @nodoc
class __$PlayUrlDashStreamCopyWithImpl<$Res>
    implements _$PlayUrlDashStreamCopyWith<$Res> {
  __$PlayUrlDashStreamCopyWithImpl(this._self, this._then);

  final _PlayUrlDashStream _self;
  final $Res Function(_PlayUrlDashStream) _then;

/// Create a copy of PlayUrlDashStream
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? baseUrl = null,Object? backupUrl = null,Object? bandwidth = null,Object? mimeType = null,Object? codecs = null,Object? width = null,Object? height = null,Object? frameRate = null,}) {
  return _then(_PlayUrlDashStream(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,backupUrl: null == backupUrl ? _self._backupUrl : backupUrl // ignore: cast_nullable_to_non_nullable
as List<String>,bandwidth: null == bandwidth ? _self.bandwidth : bandwidth // ignore: cast_nullable_to_non_nullable
as int,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,codecs: null == codecs ? _self.codecs : codecs // ignore: cast_nullable_to_non_nullable
as String,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,frameRate: null == frameRate ? _self.frameRate : frameRate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PlayUrlDash {

 List<PlayUrlDashStream> get video; List<PlayUrlDashStream> get audio;
/// Create a copy of PlayUrlDash
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayUrlDashCopyWith<PlayUrlDash> get copyWith => _$PlayUrlDashCopyWithImpl<PlayUrlDash>(this as PlayUrlDash, _$identity);

  /// Serializes this PlayUrlDash to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlayUrlDash;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayUrlDash&&const DeepCollectionEquality().equals(other.video, _this.video)&&const DeepCollectionEquality().equals(other.audio, _this.audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayUrlDash;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.video),const DeepCollectionEquality().hash(_this.audio));
}

@override
String toString() {
  final _this = this as PlayUrlDash;
  return 'PlayUrlDash(video: ${_this.video}, audio: ${_this.audio})';
}


}

/// @nodoc
abstract mixin class $PlayUrlDashCopyWith<$Res>  {
  factory $PlayUrlDashCopyWith(PlayUrlDash value, $Res Function(PlayUrlDash) _then) = _$PlayUrlDashCopyWithImpl;
@useResult
$Res call({
 List<PlayUrlDashStream> video, List<PlayUrlDashStream> audio
});




}
/// @nodoc
class _$PlayUrlDashCopyWithImpl<$Res>
    implements $PlayUrlDashCopyWith<$Res> {
  _$PlayUrlDashCopyWithImpl(this._self, this._then);

  final PlayUrlDash _self;
  final $Res Function(PlayUrlDash) _then;

/// Create a copy of PlayUrlDash
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? video = null,Object? audio = null,}) {
  return _then(PlayUrlDash(
video: null == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as List<PlayUrlDashStream>,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as List<PlayUrlDashStream>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayUrlDash].
extension PlayUrlDashPatterns on PlayUrlDash {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayUrlDash value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayUrlDash() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayUrlDash value)  $default,){
final _that = this;
switch (_that) {
case _PlayUrlDash():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayUrlDash value)?  $default,){
final _that = this;
switch (_that) {
case _PlayUrlDash() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PlayUrlDashStream> video,  List<PlayUrlDashStream> audio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayUrlDash() when $default != null:
return $default(_that.video,_that.audio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PlayUrlDashStream> video,  List<PlayUrlDashStream> audio)  $default,) {final _that = this;
switch (_that) {
case _PlayUrlDash():
return $default(_that.video,_that.audio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PlayUrlDashStream> video,  List<PlayUrlDashStream> audio)?  $default,) {final _that = this;
switch (_that) {
case _PlayUrlDash() when $default != null:
return $default(_that.video,_that.audio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayUrlDash implements PlayUrlDash {
  const _PlayUrlDash({ List<PlayUrlDashStream> video = const <PlayUrlDashStream>[],  List<PlayUrlDashStream> audio = const <PlayUrlDashStream>[]}): _video = video,_audio = audio;
  factory _PlayUrlDash.fromJson(Map<String, dynamic> json) => _$PlayUrlDashFromJson(json);

 final  List<PlayUrlDashStream> _video;
@override@JsonKey() List<PlayUrlDashStream> get video {
  if (_video is EqualUnmodifiableListView) return _video;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_video);
}

 final  List<PlayUrlDashStream> _audio;
@override@JsonKey() List<PlayUrlDashStream> get audio {
  if (_audio is EqualUnmodifiableListView) return _audio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audio);
}


/// Create a copy of PlayUrlDash
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayUrlDashCopyWith<_PlayUrlDash> get copyWith => __$PlayUrlDashCopyWithImpl<_PlayUrlDash>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayUrlDashToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayUrlDash&&const DeepCollectionEquality().equals(other.video, _video)&&const DeepCollectionEquality().equals(other.audio, _audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_video),const DeepCollectionEquality().hash(_audio));
}

@override
String toString() {
    return 'PlayUrlDash(video: $video, audio: $audio)';
}


}

/// @nodoc
abstract mixin class _$PlayUrlDashCopyWith<$Res> implements $PlayUrlDashCopyWith<$Res> {
  factory _$PlayUrlDashCopyWith(_PlayUrlDash value, $Res Function(_PlayUrlDash) _then) = __$PlayUrlDashCopyWithImpl;
@override @useResult
$Res call({
 List<PlayUrlDashStream> video, List<PlayUrlDashStream> audio
});




}
/// @nodoc
class __$PlayUrlDashCopyWithImpl<$Res>
    implements _$PlayUrlDashCopyWith<$Res> {
  __$PlayUrlDashCopyWithImpl(this._self, this._then);

  final _PlayUrlDash _self;
  final $Res Function(_PlayUrlDash) _then;

/// Create a copy of PlayUrlDash
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? video = null,Object? audio = null,}) {
  return _then(_PlayUrlDash(
video: null == video ? _self._video : video // ignore: cast_nullable_to_non_nullable
as List<PlayUrlDashStream>,audio: null == audio ? _self._audio : audio // ignore: cast_nullable_to_non_nullable
as List<PlayUrlDashStream>,
  ));
}


}


/// @nodoc
mixin _$PlayUrlData {

 int get quality; int get timelength; List<PlayUrlSegment> get durl; PlayUrlDash? get dash;@JsonKey(name: 'accept_quality') List<int> get acceptQuality;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayUrlData&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&(identical(other.timelength, _this.timelength) || other.timelength == _this.timelength)&&const DeepCollectionEquality().equals(other.durl, _this.durl)&&(identical(other.dash, _this.dash) || other.dash == _this.dash)&&const DeepCollectionEquality().equals(other.acceptQuality, _this.acceptQuality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayUrlData;
  return Object.hash(runtimeType,_this.quality,_this.timelength,const DeepCollectionEquality().hash(_this.durl),_this.dash,const DeepCollectionEquality().hash(_this.acceptQuality));
}

@override
String toString() {
  final _this = this as PlayUrlData;
  return 'PlayUrlData(quality: ${_this.quality}, timelength: ${_this.timelength}, durl: ${_this.durl}, dash: ${_this.dash}, acceptQuality: ${_this.acceptQuality})';
}


}

/// @nodoc
abstract mixin class $PlayUrlDataCopyWith<$Res>  {
  factory $PlayUrlDataCopyWith(PlayUrlData value, $Res Function(PlayUrlData) _then) = _$PlayUrlDataCopyWithImpl;
@useResult
$Res call({
 int quality, int timelength, List<PlayUrlSegment> durl, PlayUrlDash? dash,@JsonKey(name: 'accept_quality') List<int> acceptQuality
});


$PlayUrlDashCopyWith<$Res>? get dash;

}
/// @nodoc
class _$PlayUrlDataCopyWithImpl<$Res>
    implements $PlayUrlDataCopyWith<$Res> {
  _$PlayUrlDataCopyWithImpl(this._self, this._then);

  final PlayUrlData _self;
  final $Res Function(PlayUrlData) _then;

/// Create a copy of PlayUrlData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quality = null,Object? timelength = null,Object? durl = null,Object? dash = freezed,Object? acceptQuality = null,}) {
  return _then(PlayUrlData(
quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as int,timelength: null == timelength ? _self.timelength : timelength // ignore: cast_nullable_to_non_nullable
as int,durl: null == durl ? _self.durl : durl // ignore: cast_nullable_to_non_nullable
as List<PlayUrlSegment>,dash: freezed == dash ? _self.dash : dash // ignore: cast_nullable_to_non_nullable
as PlayUrlDash?,acceptQuality: null == acceptQuality ? _self.acceptQuality : acceptQuality // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}
/// Create a copy of PlayUrlData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayUrlDashCopyWith<$Res>? get dash {
    if (_self.dash == null) {
    return null;
  }

  return $PlayUrlDashCopyWith<$Res>(_self.dash!, (value) {
    return _then(_self.copyWith(dash: value));
  });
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int quality,  int timelength,  List<PlayUrlSegment> durl,  PlayUrlDash? dash, @JsonKey(name: 'accept_quality')  List<int> acceptQuality)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayUrlData() when $default != null:
return $default(_that.quality,_that.timelength,_that.durl,_that.dash,_that.acceptQuality);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int quality,  int timelength,  List<PlayUrlSegment> durl,  PlayUrlDash? dash, @JsonKey(name: 'accept_quality')  List<int> acceptQuality)  $default,) {final _that = this;
switch (_that) {
case _PlayUrlData():
return $default(_that.quality,_that.timelength,_that.durl,_that.dash,_that.acceptQuality);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int quality,  int timelength,  List<PlayUrlSegment> durl,  PlayUrlDash? dash, @JsonKey(name: 'accept_quality')  List<int> acceptQuality)?  $default,) {final _that = this;
switch (_that) {
case _PlayUrlData() when $default != null:
return $default(_that.quality,_that.timelength,_that.durl,_that.dash,_that.acceptQuality);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayUrlData implements PlayUrlData {
  const _PlayUrlData({this.quality = 0, this.timelength = 0,  List<PlayUrlSegment> durl = const <PlayUrlSegment>[], this.dash, @JsonKey(name: 'accept_quality')  List<int> acceptQuality = const <int>[]}): _durl = durl,_acceptQuality = acceptQuality;
  factory _PlayUrlData.fromJson(Map<String, dynamic> json) => _$PlayUrlDataFromJson(json);

@override@JsonKey() final  int quality;
@override@JsonKey() final  int timelength;
 final  List<PlayUrlSegment> _durl;
@override@JsonKey() List<PlayUrlSegment> get durl {
  if (_durl is EqualUnmodifiableListView) return _durl;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_durl);
}

@override final  PlayUrlDash? dash;
 final  List<int> _acceptQuality;
@override@JsonKey(name: 'accept_quality') List<int> get acceptQuality {
  if (_acceptQuality is EqualUnmodifiableListView) return _acceptQuality;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_acceptQuality);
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayUrlData&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.timelength, timelength) || other.timelength == timelength)&&const DeepCollectionEquality().equals(other.durl, _durl)&&(identical(other.dash, dash) || other.dash == dash)&&const DeepCollectionEquality().equals(other.acceptQuality, _acceptQuality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quality,timelength,const DeepCollectionEquality().hash(_durl),dash,const DeepCollectionEquality().hash(_acceptQuality));
}

@override
String toString() {
    return 'PlayUrlData(quality: $quality, timelength: $timelength, durl: $durl, dash: $dash, acceptQuality: $acceptQuality)';
}


}

/// @nodoc
abstract mixin class _$PlayUrlDataCopyWith<$Res> implements $PlayUrlDataCopyWith<$Res> {
  factory _$PlayUrlDataCopyWith(_PlayUrlData value, $Res Function(_PlayUrlData) _then) = __$PlayUrlDataCopyWithImpl;
@override @useResult
$Res call({
 int quality, int timelength, List<PlayUrlSegment> durl, PlayUrlDash? dash,@JsonKey(name: 'accept_quality') List<int> acceptQuality
});


@override $PlayUrlDashCopyWith<$Res>? get dash;

}
/// @nodoc
class __$PlayUrlDataCopyWithImpl<$Res>
    implements _$PlayUrlDataCopyWith<$Res> {
  __$PlayUrlDataCopyWithImpl(this._self, this._then);

  final _PlayUrlData _self;
  final $Res Function(_PlayUrlData) _then;

/// Create a copy of PlayUrlData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quality = null,Object? timelength = null,Object? durl = null,Object? dash = freezed,Object? acceptQuality = null,}) {
  return _then(_PlayUrlData(
quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as int,timelength: null == timelength ? _self.timelength : timelength // ignore: cast_nullable_to_non_nullable
as int,durl: null == durl ? _self._durl : durl // ignore: cast_nullable_to_non_nullable
as List<PlayUrlSegment>,dash: freezed == dash ? _self.dash : dash // ignore: cast_nullable_to_non_nullable
as PlayUrlDash?,acceptQuality: null == acceptQuality ? _self._acceptQuality : acceptQuality // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

/// Create a copy of PlayUrlData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayUrlDashCopyWith<$Res>? get dash {
    if (_self.dash == null) {
    return null;
  }

  return $PlayUrlDashCopyWith<$Res>(_self.dash!, (value) {
    return _then(_self.copyWith(dash: value));
  });
}
}

// dart format on
