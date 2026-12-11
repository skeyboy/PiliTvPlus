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
    @Default(0) int level,
  }) = _NavData;

  factory NavData.fromJson(Map<String, Object?> json) =>
      _$NavDataFromJson(json);
}
