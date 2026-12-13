// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthSession {

 bool get isLogin; int get mid; String get uname; String get face; int get level; int get experience; int get currentExp; int get nextExp; int get isSeniorMember;/// Coin balance mirrored from `/x/web-interface/nav`.
 double get money;/// `0` for a regular account, `1` while a VIP subscription is active.
 int get vipStatus;/// `1` for an annual VIP, `2` for a monthly one; `0` when not a VIP.
 int get vipType; Map<String, String> get cookies;
/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthSessionCopyWith<AuthSession> get copyWith => _$AuthSessionCopyWithImpl<AuthSession>(this as AuthSession, _$identity);

  /// Serializes this AuthSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthSession&&(identical(other.isLogin, _this.isLogin) || other.isLogin == _this.isLogin)&&(identical(other.mid, _this.mid) || other.mid == _this.mid)&&(identical(other.uname, _this.uname) || other.uname == _this.uname)&&(identical(other.face, _this.face) || other.face == _this.face)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.experience, _this.experience) || other.experience == _this.experience)&&(identical(other.currentExp, _this.currentExp) || other.currentExp == _this.currentExp)&&(identical(other.nextExp, _this.nextExp) || other.nextExp == _this.nextExp)&&(identical(other.isSeniorMember, _this.isSeniorMember) || other.isSeniorMember == _this.isSeniorMember)&&(identical(other.money, _this.money) || other.money == _this.money)&&(identical(other.vipStatus, _this.vipStatus) || other.vipStatus == _this.vipStatus)&&(identical(other.vipType, _this.vipType) || other.vipType == _this.vipType)&&const DeepCollectionEquality().equals(other.cookies, _this.cookies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthSession;
  return Object.hash(runtimeType,_this.isLogin,_this.mid,_this.uname,_this.face,_this.level,_this.experience,_this.currentExp,_this.nextExp,_this.isSeniorMember,_this.money,_this.vipStatus,_this.vipType,const DeepCollectionEquality().hash(_this.cookies));
}

@override
String toString() {
  final _this = this as AuthSession;
  return 'AuthSession(isLogin: ${_this.isLogin}, mid: ${_this.mid}, uname: ${_this.uname}, face: ${_this.face}, level: ${_this.level}, experience: ${_this.experience}, currentExp: ${_this.currentExp}, nextExp: ${_this.nextExp}, isSeniorMember: ${_this.isSeniorMember}, money: ${_this.money}, vipStatus: ${_this.vipStatus}, vipType: ${_this.vipType}, cookies: ${_this.cookies})';
}


}

/// @nodoc
abstract mixin class $AuthSessionCopyWith<$Res>  {
  factory $AuthSessionCopyWith(AuthSession value, $Res Function(AuthSession) _then) = _$AuthSessionCopyWithImpl;
@useResult
$Res call({
 bool isLogin, int mid, String uname, String face, int level, int experience, int currentExp, int nextExp, int isSeniorMember, double money, int vipStatus, int vipType, Map<String, String> cookies
});




}
/// @nodoc
class _$AuthSessionCopyWithImpl<$Res>
    implements $AuthSessionCopyWith<$Res> {
  _$AuthSessionCopyWithImpl(this._self, this._then);

  final AuthSession _self;
  final $Res Function(AuthSession) _then;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLogin = null,Object? mid = null,Object? uname = null,Object? face = null,Object? level = null,Object? experience = null,Object? currentExp = null,Object? nextExp = null,Object? isSeniorMember = null,Object? money = null,Object? vipStatus = null,Object? vipType = null,Object? cookies = null,}) {
  return _then(AuthSession(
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
as int,cookies: null == cookies ? _self.cookies : cookies // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthSession].
extension AuthSessionPatterns on AuthSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthSession value)  $default,){
final _that = this;
switch (_that) {
case _AuthSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthSession value)?  $default,){
final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLogin,  int mid,  String uname,  String face,  int level,  int experience,  int currentExp,  int nextExp,  int isSeniorMember,  double money,  int vipStatus,  int vipType,  Map<String, String> cookies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
return $default(_that.isLogin,_that.mid,_that.uname,_that.face,_that.level,_that.experience,_that.currentExp,_that.nextExp,_that.isSeniorMember,_that.money,_that.vipStatus,_that.vipType,_that.cookies);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLogin,  int mid,  String uname,  String face,  int level,  int experience,  int currentExp,  int nextExp,  int isSeniorMember,  double money,  int vipStatus,  int vipType,  Map<String, String> cookies)  $default,) {final _that = this;
switch (_that) {
case _AuthSession():
return $default(_that.isLogin,_that.mid,_that.uname,_that.face,_that.level,_that.experience,_that.currentExp,_that.nextExp,_that.isSeniorMember,_that.money,_that.vipStatus,_that.vipType,_that.cookies);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLogin,  int mid,  String uname,  String face,  int level,  int experience,  int currentExp,  int nextExp,  int isSeniorMember,  double money,  int vipStatus,  int vipType,  Map<String, String> cookies)?  $default,) {final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
return $default(_that.isLogin,_that.mid,_that.uname,_that.face,_that.level,_that.experience,_that.currentExp,_that.nextExp,_that.isSeniorMember,_that.money,_that.vipStatus,_that.vipType,_that.cookies);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthSession implements AuthSession {
  const _AuthSession({this.isLogin = false, this.mid = 0, this.uname = '', this.face = '', this.level = 0, this.experience = 0, this.currentExp = 0, this.nextExp = 0, this.isSeniorMember = 0, this.money = 0, this.vipStatus = 0, this.vipType = 0,  Map<String, String> cookies = const <String, String>{}}): _cookies = cookies;
  factory _AuthSession.fromJson(Map<String, dynamic> json) => _$AuthSessionFromJson(json);

@override@JsonKey() final  bool isLogin;
@override@JsonKey() final  int mid;
@override@JsonKey() final  String uname;
@override@JsonKey() final  String face;
@override@JsonKey() final  int level;
@override@JsonKey() final  int experience;
@override@JsonKey() final  int currentExp;
@override@JsonKey() final  int nextExp;
@override@JsonKey() final  int isSeniorMember;
/// Coin balance mirrored from `/x/web-interface/nav`.
@override@JsonKey() final  double money;
/// `0` for a regular account, `1` while a VIP subscription is active.
@override@JsonKey() final  int vipStatus;
/// `1` for an annual VIP, `2` for a monthly one; `0` when not a VIP.
@override@JsonKey() final  int vipType;
 final  Map<String, String> _cookies;
@override@JsonKey() Map<String, String> get cookies {
  if (_cookies is EqualUnmodifiableMapView) return _cookies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_cookies);
}


/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthSessionCopyWith<_AuthSession> get copyWith => __$AuthSessionCopyWithImpl<_AuthSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthSession&&(identical(other.isLogin, isLogin) || other.isLogin == isLogin)&&(identical(other.mid, mid) || other.mid == mid)&&(identical(other.uname, uname) || other.uname == uname)&&(identical(other.face, face) || other.face == face)&&(identical(other.level, level) || other.level == level)&&(identical(other.experience, experience) || other.experience == experience)&&(identical(other.currentExp, currentExp) || other.currentExp == currentExp)&&(identical(other.nextExp, nextExp) || other.nextExp == nextExp)&&(identical(other.isSeniorMember, isSeniorMember) || other.isSeniorMember == isSeniorMember)&&(identical(other.money, money) || other.money == money)&&(identical(other.vipStatus, vipStatus) || other.vipStatus == vipStatus)&&(identical(other.vipType, vipType) || other.vipType == vipType)&&const DeepCollectionEquality().equals(other.cookies, _cookies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isLogin,mid,uname,face,level,experience,currentExp,nextExp,isSeniorMember,money,vipStatus,vipType,const DeepCollectionEquality().hash(_cookies));
}

@override
String toString() {
    return 'AuthSession(isLogin: $isLogin, mid: $mid, uname: $uname, face: $face, level: $level, experience: $experience, currentExp: $currentExp, nextExp: $nextExp, isSeniorMember: $isSeniorMember, money: $money, vipStatus: $vipStatus, vipType: $vipType, cookies: $cookies)';
}


}

/// @nodoc
abstract mixin class _$AuthSessionCopyWith<$Res> implements $AuthSessionCopyWith<$Res> {
  factory _$AuthSessionCopyWith(_AuthSession value, $Res Function(_AuthSession) _then) = __$AuthSessionCopyWithImpl;
@override @useResult
$Res call({
 bool isLogin, int mid, String uname, String face, int level, int experience, int currentExp, int nextExp, int isSeniorMember, double money, int vipStatus, int vipType, Map<String, String> cookies
});




}
/// @nodoc
class __$AuthSessionCopyWithImpl<$Res>
    implements _$AuthSessionCopyWith<$Res> {
  __$AuthSessionCopyWithImpl(this._self, this._then);

  final _AuthSession _self;
  final $Res Function(_AuthSession) _then;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLogin = null,Object? mid = null,Object? uname = null,Object? face = null,Object? level = null,Object? experience = null,Object? currentExp = null,Object? nextExp = null,Object? isSeniorMember = null,Object? money = null,Object? vipStatus = null,Object? vipType = null,Object? cookies = null,}) {
  return _then(_AuthSession(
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
as int,cookies: null == cookies ? _self._cookies : cookies // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
