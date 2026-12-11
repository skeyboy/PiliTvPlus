import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_qr_data.freezed.dart';
part 'login_qr_data.g.dart';

/// `data` payload of `/x/passport-login/web/qrcode/generate`.
@freezed
abstract class LoginQrData with _$LoginQrData {
  const factory LoginQrData({
    /// Content that has to be rendered as a QR code.
    @Default('') String url,

    /// Opaque key polled until the user confirms the login.
    @JsonKey(name: 'qrcode_key')
    @Default('')
    String qrcodeKey,
  }) = _LoginQrData;

  factory LoginQrData.fromJson(Map<String, Object?> json) =>
      _$LoginQrDataFromJson(json);
}
