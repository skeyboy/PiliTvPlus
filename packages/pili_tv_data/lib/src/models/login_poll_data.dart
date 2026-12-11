import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_poll_data.freezed.dart';
part 'login_poll_data.g.dart';

/// `data` payload of `/x/passport-login/web/qrcode/poll`.
///
/// [code] is the *inner* scan state, not the envelope code:
/// `0` confirmed, `86101` not scanned yet, `86090` scanned but not confirmed,
/// `86038` expired.
@freezed
abstract class LoginPollData with _$LoginPollData {
  const factory LoginPollData({
    /// Redirect URL carrying the session cookies as query parameters.
    @Default('') String url,
    @JsonKey(name: 'refresh_token') @Default('') String refreshToken,
    @Default(0) int timestamp,
    @Default(0) int code,
    @Default('') String message,
  }) = _LoginPollData;

  factory LoginPollData.fromJson(Map<String, Object?> json) =>
      _$LoginPollDataFromJson(json);
}
