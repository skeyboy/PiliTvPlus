// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nav_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NavData {

 bool get isLogin; int get mid; String get uname; String get face;@JsonKey(readValue: _readLevel) int get level;@JsonKey(readValue: _readExperience) int get experience;/// Level progress. `nav` nests these under `level_info`; the flat keys are
/// kept as the first choice so `fromJson(toJson())` stays lossless.
@JsonKey(readValue: _readCurrentExp) int get currentExp;@JsonKey(readValue: _readNextExp) int get nextExp;@JsonKey(name: 'is_senior_member') int get isSeniorMember;/// Wallet balance (coins) reported by the account endpoint.
 double get money;/// `0` for a regular account, `1` while a VIP subscription is active.
@JsonKey(readValue: _readVipStatus) int get vipStatus;/// `1` for an annual VIP, `2` for a monthly one; `0` when not a VIP.
@JsonKey(readValue: _readVipType) int get vipType;
/// Create a copy of NavData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavDataCopyWith<NavData> get copyWith => _$NavDataCopyWithImpl<NavData>(this as NavData, _$identity);

  /// Serializes this NavData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NavData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavData&&(identical(other.isLogin, _this.isLogin) || other.isLogin == _this.isLogin)&&(identical(other.mid, _this.mid) || other.mid == _this.mid)&&(identical(other.uname, _this.uname) || other.uname == _this.uname)&&(identical(other.face, _this.face) || other.face == _this.face)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.experience, _this.experience) || other.experience == _this.experience)&&(identical(other.currentExp, _this.currentExp) || other.currentExp == _this.currentExp)&&(identical(other.nextExp, _this.nextExp) || other.nextExp == _this.nextExp)&&(identical(other.isSeniorMember, _this.isSeniorMember) || other.isSeniorMember == _this.isSeniorMember)&&(identical(other.money, _this.money) || other.money == _this.money)&&(identical(other.vipStatus, _this.vipStatus) || other.vipStatus == _this.vipStatus)&&(identical(other.vipType, _this.vipType) || other.vipType == _this.vipType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NavData;
  return Object.hash(runtimeType,_this.isLogin,_this.mid,_this.uname,_this.face,_this.level,_this.experience,_this.currentExp,_this.nextExp,_this.isSeniorMember,_this.money,_this.vipStatus,_this.vipType);
}

@override
String toString() {
  final _this = this as NavData;
  return 'NavData(isLogin: ${_this.isLogin}, mid: ${_this.mid}, uname: ${_this.uname}, face: ${_this.face}, level: ${_this.level}, experience: ${_this.experience}, currentExp: ${_this.currentExp}, nextExp: ${_this.nextExp}, isSeniorMember: ${_this.isSeniorMember}, money: ${_this.money}, vipStatus: ${_this.vipStatus}, vipType: ${_this.vipType})';
}


}

/// @nodoc
abstract mixin class $NavDataCopyWith<$Res>  {
  factory $NavDataCopyWith(NavData value, $Res Function(NavData) _then) = _$NavDataCopyWithImpl;
@useResult
$Res call({
 bool isLogin, int mid, String uname, String face,@JsonKey(readValue: _readLevel) int level,@JsonKey(readValue: _readExperience) int experience,@JsonKey(readValue: _readCurrentExp) int currentExp,@JsonKey(readValue: _readNextExp) int nextExp,@JsonKey(name: 'is_senior_member') int isSeniorMember, double money,@JsonKey(readValue: _readVipStatus) int vipStatus,@JsonKey(readValue: _readVipType) int vipType
});




}
/// @nodoc
class _$NavDataCopyWithImpl<$Res>
    implements $NavDataCopyWith<$Res> {
  _$NavDataCopyWithImpl(this._self, this._then);

  final NavData _self;
  final $Res Function(NavData) _then;

/// Create a copy of NavData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLogin = null,Object? mid = null,Object? uname = null,Object? face = null,Object? level = null,Object? experience = null,Object? currentExp = null,Object? nextExp = null,Object? isSeniorMember = null,Object? money = null,Object? vipStatus = null,Object? vipType = null,}) {
  return _then(NavData(
isLogin: null == isLogin ? _self.isLogin : isLogin // ignore: cast_nullable_to_non_nullable
as bool,mid: null == mid ? _self.mid : mid // ignore: cast_nullable_to_non_nullable
as int,uname: null == uname ? _self.uname : uname // ignore: cast_nullable_to_non_nullable
as String,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,experience: null == experience ? _self.experience : experience // ignore: cast_nullable_to_non_nullable
as int,currentExp: null == currentExp ? _self.currentExp : currentExp // ignore: cast_nullable_to_non_nullable
as int,nextExp: null == nextExp ? _self.nextExp : nextExp // ignore: cast_nullable_to_non_nullable
as int,isSeniorMember: null == isSeniorMember ? _self.isSeniorMember : isSeniorMember // ignore: cast_nullable_to_non_nullable
as int,money: null == money ? _self.money : money // ignore: cast_nullable_to_non_nullable
as double,vipStatus: null == vipStatus ? _self.vipStatus : vipStatus // ignore: cast_nullable_to_non_nullable
as int,vipType: null == vipType ? _self.vipType : vipType // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NavData].
extension NavDataPatterns on NavData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NavData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NavData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NavData value)  $default,){
final _that = this;
switch (_that) {
case _NavData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NavData value)?  $default,){
final _that = this;
switch (_that) {
case _NavData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLogin,  int mid,  String uname,  String face, @JsonKey(readValue: _readLevel)  int level, @JsonKey(readValue: _readExperience)  int experience, @JsonKey(readValue: _readCurrentExp)  int currentExp, @JsonKey(readValue: _readNextExp)  int nextExp, @JsonKey(name: 'is_senior_member')  int isSeniorMember,  double money, @JsonKey(readValue: _readVipStatus)  int vipStatus, @JsonKey(readValue: _readVipType)  int vipType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NavData() when $default != null:
return $default(_that.isLogin,_that.mid,_that.uname,_that.face,_that.level,_that.experience,_that.currentExp,_that.nextExp,_that.isSeniorMember,_that.money,_that.vipStatus,_that.vipType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLogin,  int mid,  String uname,  String face, @JsonKey(readValue: _readLevel)  int level, @JsonKey(readValue: _readExperience)  int experience, @JsonKey(readValue: _readCurrentExp)  int currentExp, @JsonKey(readValue: _readNextExp)  int nextExp, @JsonKey(name: 'is_senior_member')  int isSeniorMember,  double money, @JsonKey(readValue: _readVipStatus)  int vipStatus, @JsonKey(readValue: _readVipType)  int vipType)  $default,) {final _that = this;
switch (_that) {
case _NavData():
return $default(_that.isLogin,_that.mid,_that.uname,_that.face,_that.level,_that.experience,_that.currentExp,_that.nextExp,_that.isSeniorMember,_that.money,_that.vipStatus,_that.vipType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLogin,  int mid,  String uname,  String face, @JsonKey(readValue: _readLevel)  int level, @JsonKey(readValue: _readExperience)  int experience, @JsonKey(readValue: _readCurrentExp)  int currentExp, @JsonKey(readValue: _readNextExp)  int nextExp, @JsonKey(name: 'is_senior_member')  int isSeniorMember,  double money, @JsonKey(readValue: _readVipStatus)  int vipStatus, @JsonKey(readValue: _readVipType)  int vipType)?  $default,) {final _that = this;
switch (_that) {
case _NavData() when $default != null:
return $default(_that.isLogin,_that.mid,_that.uname,_that.face,_that.level,_that.experience,_that.currentExp,_that.nextExp,_that.isSeniorMember,_that.money,_that.vipStatus,_that.vipType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NavData implements NavData {
  const _NavData({this.isLogin = false, this.mid = 0, this.uname = '', this.face = '', @JsonKey(readValue: _readLevel) this.level = 0, @JsonKey(readValue: _readExperience) this.experience = 0, @JsonKey(readValue: _readCurrentExp) this.currentExp = 0, @JsonKey(readValue: _readNextExp) this.nextExp = 0, @JsonKey(name: 'is_senior_member') this.isSeniorMember = 0, this.money = 0, @JsonKey(readValue: _readVipStatus) this.vipStatus = 0, @JsonKey(readValue: _readVipType) this.vipType = 0});
  factory _NavData.fromJson(Map<String, dynamic> json) => _$NavDataFromJson(json);

@override@JsonKey() final  bool isLogin;
@override@JsonKey() final  int mid;
@override@JsonKey() final  String uname;
@override@JsonKey() final  String face;
@override@JsonKey(readValue: _readLevel) final  int level;
@override@JsonKey(readValue: _readExperience) final  int experience;
/// Level progress. `nav` nests these under `level_info`; the flat keys are
/// kept as the first choice so `fromJson(toJson())` stays lossless.
@override@JsonKey(readValue: _readCurrentExp) final  int currentExp;
@override@JsonKey(readValue: _readNextExp) final  int nextExp;
@override@JsonKey(name: 'is_senior_member') final  int isSeniorMember;
/// Wallet balance (coins) reported by the account endpoint.
@override@JsonKey() final  double money;
/// `0` for a regular account, `1` while a VIP subscription is active.
@override@JsonKey(readValue: _readVipStatus) final  int vipStatus;
/// `1` for an annual VIP, `2` for a monthly one; `0` when not a VIP.
@override@JsonKey(readValue: _readVipType) final  int vipType;

/// Create a copy of NavData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavDataCopyWith<_NavData> get copyWith => __$NavDataCopyWithImpl<_NavData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NavDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavData&&(identical(other.isLogin, isLogin) || other.isLogin == isLogin)&&(identical(other.mid, mid) || other.mid == mid)&&(identical(other.uname, uname) || other.uname == uname)&&(identical(other.face, face) || other.face == face)&&(identical(other.level, level) || other.level == level)&&(identical(other.experience, experience) || other.experience == experience)&&(identical(other.currentExp, currentExp) || other.currentExp == currentExp)&&(identical(other.nextExp, nextExp) || other.nextExp == nextExp)&&(identical(other.isSeniorMember, isSeniorMember) || other.isSeniorMember == isSeniorMember)&&(identical(other.money, money) || other.money == money)&&(identical(other.vipStatus, vipStatus) || other.vipStatus == vipStatus)&&(identical(other.vipType, vipType) || other.vipType == vipType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isLogin,mid,uname,face,level,experience,currentExp,nextExp,isSeniorMember,money,vipStatus,vipType);
}

@override
String toString() {
    return 'NavData(isLogin: $isLogin, mid: $mid, uname: $uname, face: $face, level: $level, experience: $experience, currentExp: $currentExp, nextExp: $nextExp, isSeniorMember: $isSeniorMember, money: $money, vipStatus: $vipStatus, vipType: $vipType)';
}


}

/// @nodoc
abstract mixin class _$NavDataCopyWith<$Res> implements $NavDataCopyWith<$Res> {
  factory _$NavDataCopyWith(_NavData value, $Res Function(_NavData) _then) = __$NavDataCopyWithImpl;
@override @useResult
$Res call({
 bool isLogin, int mid, String uname, String face,@JsonKey(readValue: _readLevel) int level,@JsonKey(readValue: _readExperience) int experience,@JsonKey(readValue: _readCurrentExp) int currentExp,@JsonKey(readValue: _readNextExp) int nextExp,@JsonKey(name: 'is_senior_member') int isSeniorMember, double money,@JsonKey(readValue: _readVipStatus) int vipStatus,@JsonKey(readValue: _readVipType) int vipType
});




}
/// @nodoc
class __$NavDataCopyWithImpl<$Res>
    implements _$NavDataCopyWith<$Res> {
  __$NavDataCopyWithImpl(this._self, this._then);

  final _NavData _self;
  final $Res Function(_NavData) _then;

/// Create a copy of NavData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLogin = null,Object? mid = null,Object? uname = null,Object? face = null,Object? level = null,Object? experience = null,Object? currentExp = null,Object? nextExp = null,Object? isSeniorMember = null,Object? money = null,Object? vipStatus = null,Object? vipType = null,}) {
  return _then(_NavData(
isLogin: null == isLogin ? _self.isLogin : isLogin // ignore: cast_nullable_to_non_nullable
as bool,mid: null == mid ? _self.mid : mid // ignore: cast_nullable_to_non_nullable
as int,uname: null == uname ? _self.uname : uname // ignore: cast_nullable_to_non_nullable
as String,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,experience: null == experience ? _self.experience : experience // ignore: cast_nullable_to_non_nullable
as int,currentExp: null == currentExp ? _self.currentExp : currentExp // ignore: cast_nullable_to_non_nullable
as int,nextExp: null == nextExp ? _self.nextExp : nextExp // ignore: cast_nullable_to_non_nullable
as int,isSeniorMember: null == isSeniorMember ? _self.isSeniorMember : isSeniorMember // ignore: cast_nullable_to_non_nullable
as int,money: null == money ? _self.money : money // ignore: cast_nullable_to_non_nullable
as double,vipStatus: null == vipStatus ? _self.vipStatus : vipStatus // ignore: cast_nullable_to_non_nullable
as int,vipType: null == vipType ? _self.vipType : vipType // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
