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

    /// Wallet balance (coins) reported by the account endpoint.
    @Default(0) double money,

    /// `0` for a regular account, `1` while a VIP subscription is active.
    @JsonKey(readValue: _readVipStatus) @Default(0) int vipStatus,
  }) = _NavData;

  factory NavData.fromJson(Map<String, Object?> json) =>
      _$NavDataFromJson(json);
}

Object? _readLevel(Map json, String key) =>
    json[key] ?? (json['level_info'] as Map?)?['current_level'];

Object? _readExperience(Map json, String key) =>
    json[key] ?? (json['level_info'] as Map?)?['current_exp'];

Object? _readVipStatus(Map json, String key) =>
    json[key] ?? (json['vip'] as Map?)?['status'];
