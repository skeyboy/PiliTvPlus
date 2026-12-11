// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'region_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RegionData {

@JsonKey(name: 'archives') List<PopularItem> get archives;
/// Create a copy of RegionData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegionDataCopyWith<RegionData> get copyWith => _$RegionDataCopyWithImpl<RegionData>(this as RegionData, _$identity);

  /// Serializes this RegionData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RegionData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegionData&&const DeepCollectionEquality().equals(other.archives, _this.archives));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RegionData;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.archives));
}

@override
String toString() {
  final _this = this as RegionData;
  return 'RegionData(archives: ${_this.archives})';
}


}

/// @nodoc
abstract mixin class $RegionDataCopyWith<$Res>  {
  factory $RegionDataCopyWith(RegionData value, $Res Function(RegionData) _then) = _$RegionDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'archives') List<PopularItem> archives
});




}
/// @nodoc
class _$RegionDataCopyWithImpl<$Res>
    implements $RegionDataCopyWith<$Res> {
  _$RegionDataCopyWithImpl(this._self, this._then);

  final RegionData _self;
  final $Res Function(RegionData) _then;

/// Create a copy of RegionData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? archives = null,}) {
  return _then(RegionData(
archives: null == archives ? _self.archives : archives // ignore: cast_nullable_to_non_nullable
as List<PopularItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [RegionData].
extension RegionDataPatterns on RegionData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegionData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegionData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegionData value)  $default,){
final _that = this;
switch (_that) {
case _RegionData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegionData value)?  $default,){
final _that = this;
switch (_that) {
case _RegionData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'archives')  List<PopularItem> archives)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegionData() when $default != null:
return $default(_that.archives);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'archives')  List<PopularItem> archives)  $default,) {final _that = this;
switch (_that) {
case _RegionData():
return $default(_that.archives);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'archives')  List<PopularItem> archives)?  $default,) {final _that = this;
switch (_that) {
case _RegionData() when $default != null:
return $default(_that.archives);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegionData implements RegionData {
  const _RegionData({@JsonKey(name: 'archives')  List<PopularItem> archives = const <PopularItem>[]}): _archives = archives;
  factory _RegionData.fromJson(Map<String, dynamic> json) => _$RegionDataFromJson(json);

 final  List<PopularItem> _archives;
@override@JsonKey(name: 'archives') List<PopularItem> get archives {
  if (_archives is EqualUnmodifiableListView) return _archives;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_archives);
}


/// Create a copy of RegionData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegionDataCopyWith<_RegionData> get copyWith => __$RegionDataCopyWithImpl<_RegionData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegionDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegionData&&const DeepCollectionEquality().equals(other.archives, _archives));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_archives));
}

@override
String toString() {
    return 'RegionData(archives: $archives)';
}


}

/// @nodoc
abstract mixin class _$RegionDataCopyWith<$Res> implements $RegionDataCopyWith<$Res> {
  factory _$RegionDataCopyWith(_RegionData value, $Res Function(_RegionData) _then) = __$RegionDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'archives') List<PopularItem> archives
});




}
/// @nodoc
class __$RegionDataCopyWithImpl<$Res>
    implements _$RegionDataCopyWith<$Res> {
  __$RegionDataCopyWithImpl(this._self, this._then);

  final _RegionData _self;
  final $Res Function(_RegionData) _then;

/// Create a copy of RegionData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? archives = null,}) {
  return _then(_RegionData(
archives: null == archives ? _self._archives : archives // ignore: cast_nullable_to_non_nullable
as List<PopularItem>,
  ));
}


}

// dart format on
