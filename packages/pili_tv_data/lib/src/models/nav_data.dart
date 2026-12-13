import 'package:freezed_annotation/freezed_annotation.dart';

part 'nav_data.freezed.dart';
part 'nav_data.g.dart';

/// Account payload of `/x/web-interface/nav`.
@freezed
abstract class NavData with _$NavData {
  const factory NavData({
    @Default(false) bool isLogin,
    @Default(0) int mid,
    @Default('') String uname,
    @Default('') String face,
    @JsonKey(readValue: _readLevel) @Default(0) int level,
    @JsonKey(readValue: _readExperience) @Default(0) int experience,

    /// Level progress. `nav` nests these under `level_info`; the flat keys are
    /// kept as the first choice so `fromJson(toJson())` stays lossless.
    @JsonKey(readValue: _readCurrentExp) @Default(0) int currentExp,
    @JsonKey(readValue: _readNextExp) @Default(0) int nextExp,
    @JsonKey(name: 'is_senior_member') @Default(0) int isSeniorMember,

    /// Wallet balance (coins) reported by the account endpoint.
    @Default(0) double money,

    /// `0` for a regular account, `1` while a VIP subscription is active.
    @JsonKey(readValue: _readVipStatus) @Default(0) int vipStatus,

    /// `1` for an annual VIP, `2` for a monthly one; `0` when not a VIP.
    @JsonKey(readValue: _readVipType) @Default(0) int vipType,
  }) = _NavData;

  factory NavData.fromJson(Map<String, Object?> json) =>
      _$NavDataFromJson(json);
}

Object? _readLevel(Map json, String key) =>
    json[key] ?? (json['level_info'] as Map?)?['current_level'];

Object? _readExperience(Map json, String key) =>
    json[key] ?? (json['level_info'] as Map?)?['current_exp'];

Object? _readCurrentExp(Map json, String key) =>
    json[key] ?? (json['level_info'] as Map?)?['current_exp'];

Object? _readNextExp(Map json, String key) =>
    json[key] ?? (json['level_info'] as Map?)?['next_exp'];

Object? _readVipStatus(Map json, String key) =>
    json[key] ?? (json['vip'] as Map?)?['status'];

Object? _readVipType(Map json, String key) =>
    json[key] ?? (json['vip'] as Map?)?['vipType'];
