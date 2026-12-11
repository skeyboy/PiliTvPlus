import 'package:freezed_annotation/freezed_annotation.dart';

import 'login_qr_data.dart';

part 'login_qr_response.freezed.dart';
part 'login_qr_response.g.dart';

/// Envelope returned by `/x/passport-login/web/qrcode/generate`.
@freezed
abstract class LoginQrResponse with _$LoginQrResponse {
  const factory LoginQrResponse({
    @Default(0) int code,
    @Default('') String message,
    LoginQrData? data,
  }) = _LoginQrResponse;

  factory LoginQrResponse.fromJson(Map<String, Object?> json) =>
      _$LoginQrResponseFromJson(json);
}
