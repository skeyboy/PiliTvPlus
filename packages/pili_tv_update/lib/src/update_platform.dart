import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Bridge to the Android host for the "install unknown apps" permission.
///
/// The APK itself goes through `open_filex`, which exposes a FileProvider for
/// an app-private directory. The only runtime permission the updater needs is
/// the installer permission on Android 8+, which cannot be requested with a
/// normal runtime prompt — the user has to toggle it in system settings.
abstract final class UpdatePlatform {
  static const MethodChannel _channel = MethodChannel('pili_tv/update');

  static bool get isAndroid => !kIsWeb && Platform.isAndroid;

  static String? _cachedAbi;

  /// Primary ABI of this device, as reported by the Android host.
  ///
  /// TV boxes are split between 32-bit (`armeabi-v7a`) and 64-bit
  /// (`arm64-v8a`) builds, and a package built for the other ABI cannot be
  /// installed. Returns `null` on non-Android hosts or when the probe fails,
  /// in which case only a universal APK is accepted.
  static Future<String?> deviceAbi() async {
    if (!isAndroid) return null;
    final String? cached = _cachedAbi;
    if (cached != null && cached.isNotEmpty) return cached;
    try {
      final String? abi = await _channel.invokeMethod<String>('abi');
      if (abi != null && abi.isNotEmpty) _cachedAbi = abi;
      return abi;
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Whether the system currently allows this app to install an APK.
  ///
  /// Returns `false` on non-Android hosts and when the channel is missing, so
  /// callers never assume a permission that cannot be verified.
  static Future<bool> canInstallApk() async {
    if (!isAndroid) return false;
    try {
      return await _channel.invokeMethod<bool>('canInstallApk') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Opens the system "install unknown apps" page for this app.
  ///
  /// Returns whether the settings activity was actually started. The host
  /// falls back to the generic application-details screen on old Android.
  static Future<bool> openInstallSettings() async {
    if (!isAndroid) return false;
    try {
      return await _channel.invokeMethod<bool>('openInstallSettings') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}
