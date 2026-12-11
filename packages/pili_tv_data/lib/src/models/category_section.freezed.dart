// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_section.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategorySection {

 int get rid; String get name; int get sortOrder;
/// Create a copy of CategorySection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategorySectionCopyWith<CategorySection> get copyWith => _$CategorySectionCopyWithImpl<CategorySection>(this as CategorySection, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategorySection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategorySection&&(identical(other.rid, _this.rid) || other.rid == _this.rid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder));
}


@override
int get hashCode {
  final _this = this as CategorySection;
  return Object.hash(runtimeType,_this.rid,_this.name,_this.sortOrder);
}

@override
String toString() {
  final _this = this as CategorySection;
  return 'CategorySection(rid: ${_this.rid}, name: ${_this.name}, sortOrder: ${_this.sortOrder})';
}


}

/// @nodoc
abstract mixin class $CategorySectionCopyWith<$Res>  {
  factory $CategorySectionCopyWith(CategorySection value, $Res Function(CategorySection) _then) = _$CategorySectionCopyWithImpl;
@useResult
$Res call({
 int rid, String name, int sortOrder
});




}
/// @nodoc
class _$CategorySectionCopyWithImpl<$Res>
    implements $CategorySectionCopyWith<$Res> {
  _$CategorySectionCopyWithImpl(this._self, this._then);

  final CategorySection _self;
  final $Res Function(CategorySection) _then;

/// Create a copy of CategorySection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rid = null,Object? name = null,Object? sortOrder = null,}) {
  return _then(CategorySection(
rid: null == rid ? _self.rid : rid // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CategorySection].
extension CategorySectionPatterns on CategorySection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategorySection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategorySection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategorySection value)  $default,){
final _that = this;
switch (_that) {
case _CategorySection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategorySection value)?  $default,){
final _that = this;
switch (_that) {
case _CategorySection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rid,  String name,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategorySection() when $default != null:
return $default(_that.rid,_that.name,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rid,  String name,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _CategorySection():
return $default(_that.rid,_that.name,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rid,  String name,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _CategorySection() when $default != null:
return $default(_that.rid,_that.name,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc


class _CategorySection implements CategorySection {
  const _CategorySection({required this.rid, required this.name, this.sortOrder = 0});
  

@override final  int rid;
@override final  String name;
@override@JsonKey() final  int sortOrder;

/// Create a copy of CategorySection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategorySectionCopyWith<_CategorySection> get copyWith => __$CategorySectionCopyWithImpl<_CategorySection>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategorySection&&(identical(other.rid, rid) || other.rid == rid)&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rid,name,sortOrder);
}

@override
String toString() {
    return 'CategorySection(rid: $rid, name: $name, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$CategorySectionCopyWith<$Res> implements $CategorySectionCopyWith<$Res> {
  factory _$CategorySectionCopyWith(_CategorySection value, $Res Function(_CategorySection) _then) = __$CategorySectionCopyWithImpl;
@override @useResult
$Res call({
 int rid, String name, int sortOrder
});




}
/// @nodoc
class __$CategorySectionCopyWithImpl<$Res>
    implements _$CategorySectionCopyWith<$Res> {
  __$CategorySectionCopyWithImpl(this._self, this._then);

  final _CategorySection _self;
  final $Res Function(_CategorySection) _then;

/// Create a copy of CategorySection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rid = null,Object? name = null,Object? sortOrder = null,}) {
  return _then(_CategorySection(
rid: null == rid ? _self.rid : rid // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
