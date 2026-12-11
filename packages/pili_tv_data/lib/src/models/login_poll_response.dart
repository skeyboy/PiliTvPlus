import 'package:freezed_annotation/freezed_annotation.dart';

import 'login_poll_data.dart';

part 'login_poll_response.freezed.dart';
part 'login_poll_response.g.dart';

/// Envelope returned by `/x/passport-login/web/qrcode/poll`.
@freezed
abstract class LoginPollResponse with _$LoginPollResponse {
  const factory LoginPollResponse({
    @Default(0) int code,
    @Default('') String message,
    LoginPollData? data,
  }) = _LoginPollResponse;

  factory LoginPollResponse.fromJson(Map<String, Object?> json) =>
      _$LoginPollResponseFromJson(json);
}
