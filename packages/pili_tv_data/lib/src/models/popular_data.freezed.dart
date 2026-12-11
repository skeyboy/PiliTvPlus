// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'popular_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PopularData {

@JsonKey(name: 'list') List<PopularItem> get list;
/// Create a copy of PopularData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PopularDataCopyWith<PopularData> get copyWith => _$PopularDataCopyWithImpl<PopularData>(this as PopularData, _$identity);

  /// Serializes this PopularData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PopularData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PopularData&&const DeepCollectionEquality().equals(other.list, _this.list));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PopularData;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.list));
}

@override
String toString() {
  final _this = this as PopularData;
  return 'PopularData(list: ${_this.list})';
}


}

/// @nodoc
abstract mixin class $PopularDataCopyWith<$Res>  {
  factory $PopularDataCopyWith(PopularData value, $Res Function(PopularData) _then) = _$PopularDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'list') List<PopularItem> list
});




}
/// @nodoc
class _$PopularDataCopyWithImpl<$Res>
    implements $PopularDataCopyWith<$Res> {
  _$PopularDataCopyWithImpl(this._self, this._then);

  final PopularData _self;
  final $Res Function(PopularData) _then;

/// Create a copy of PopularData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? list = null,}) {
  return _then(PopularData(
list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<PopularItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [PopularData].
extension PopularDataPatterns on PopularData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PopularData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PopularData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PopularData value)  $default,){
final _that = this;
switch (_that) {
case _PopularData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PopularData value)?  $default,){
final _that = this;
switch (_that) {
case _PopularData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'list')  List<PopularItem> list)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PopularData() when $default != null:
return $default(_that.list);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'list')  List<PopularItem> list)  $default,) {final _that = this;
switch (_that) {
case _PopularData():
return $default(_that.list);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'list')  List<PopularItem> list)?  $default,) {final _that = this;
switch (_that) {
case _PopularData() when $default != null:
return $default(_that.list);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PopularData implements PopularData {
  const _PopularData({@JsonKey(name: 'list')  List<PopularItem> list = const <PopularItem>[]}): _list = list;
  factory _PopularData.fromJson(Map<String, dynamic> json) => _$PopularDataFromJson(json);

 final  List<PopularItem> _list;
@override@JsonKey(name: 'list') List<PopularItem> get list {
  if (_list is EqualUnmodifiableListView) return _list;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_list);
}


/// Create a copy of PopularData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PopularDataCopyWith<_PopularData> get copyWith => __$PopularDataCopyWithImpl<_PopularData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PopularDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PopularData&&const DeepCollectionEquality().equals(other.list, _list));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_list));
}

@override
String toString() {
    return 'PopularData(list: $list)';
}


}

/// @nodoc
abstract mixin class _$PopularDataCopyWith<$Res> implements $PopularDataCopyWith<$Res> {
  factory _$PopularDataCopyWith(_PopularData value, $Res Function(_PopularData) _then) = __$PopularDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'list') List<PopularItem> list
});




}
/// @nodoc
class __$PopularDataCopyWithImpl<$Res>
    implements _$PopularDataCopyWith<$Res> {
  __$PopularDataCopyWithImpl(this._self, this._then);

  final _PopularData _self;
  final $Res Function(_PopularData) _then;

/// Create a copy of PopularData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? list = null,}) {
  return _then(_PopularData(
list: null == list ? _self._list : list // ignore: cast_nullable_to_non_nullable
as List<PopularItem>,
  ));
}


}

// dart format on
