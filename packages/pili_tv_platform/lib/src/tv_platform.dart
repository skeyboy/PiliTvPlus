library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';

import 'tv_device_profile.dart';

/// The single place that knows what the host TV can afford.
///
/// Reads RAM, memory class and the low-RAM flag from the Android host over
/// [channel], then hands out a [TvDeviceProfile] that the image, player and
/// backdrop layers size themselves from. Every consumer must survive
/// [profile] being the fallback: the channel is absent on desktop, web, tests
/// and any host that has not implemented it yet.
abstract final class TvPlatform {
  /// Host channel implemented by `MainActivity`.
  static const MethodChannel channel = MethodChannel('pili_tv/device');

  /// How long startup waits for the host before using the fallback.
  ///
  /// Probing is a single binder call (~1 ms in practice). The timeout only
  /// exists so a broken host can never push the first frame out.
  static const Duration _probeTimeout = Duration(milliseconds: 400);

  static TvDeviceProfile _profile = const TvDeviceProfile();

  static bool _initialized = false;

  /// What the host reported, or the mid-tier fallback before [initialize].
  static TvDeviceProfile get profile => _profile;

  /// Probes the host once and applies the runtime budgets it implies.
  ///
  /// Safe to call more than once and safe to call before `runApp`: this is the
  /// only moment where shrinking [ImageCache] costs nothing, because no image
  /// has been decoded yet.
  static Future<TvDeviceProfile> initialize({bool force = false}) async {
    if (_initialized && !force) return _profile;
    _initialized = true;

    TvDeviceProfile profile;
    try {
      final Map<Object?, Object?>? raw = await channel
          .invokeMapMethod<Object?, Object?>('info')
          .timeout(_probeTimeout);
      profile = _fromNative(raw);
    } catch (_) {
      // MissingPluginException, PlatformException or a timeout: keep the
      // fallback rather than degrading the start of a device we cannot read.
      profile = const TvDeviceProfile();
    }

    _profile = profile;
    applyImageCachePolicy(profile);
    if (kDebugMode) {
      debugPrint('[pili_tv] $profile imageCache=${profile.imageCacheBytes >> 20}MB');
    }
    return profile;
  }

  /// Overrides the profile; used by tests and by manual device overrides.
  @visibleForTesting
  static void debugOverride(TvDeviceProfile profile) {
    _initialized = true;
    _profile = profile;
    applyImageCachePolicy(profile);
  }

  /// Sizes Flutter's global image cache to [profile].
  ///
  /// Must run after `WidgetsFlutterBinding.ensureInitialized()`; lowering the
  /// byte limit also evicts whatever no longer fits, so call it once at start.
  static void applyImageCachePolicy(TvDeviceProfile profile) {
    final ImageCache cache = PaintingBinding.instance.imageCache;
    cache.maximumSizeBytes = profile.imageCacheBytes;
    cache.maximumSize = profile.imageCacheEntries;
  }

  static TvDeviceProfile _fromNative(Map<Object?, Object?>? raw) {
    if (raw == null) return const TvDeviceProfile();
    final int totalRamMb = _asInt(raw['totalRamMb']);
    if (totalRamMb <= 0) return const TvDeviceProfile();
    return TvDeviceProfile(
      totalRamMb: totalRamMb,
      memoryClassMb: _asInt(raw['memoryClassMb']),
      isLowRamDevice: raw['isLowRamDevice'] == true,
      sdkInt: _asInt(raw['sdkInt']),
      tier: TvDeviceTier.fromRam(totalRamMb),
      source: TvProfileSource.native,
    );
  }

  static int _asInt(Object? value) => switch (value) {
    final int v => v,
    final num v => v.round(),
    final String v => int.tryParse(v) ?? 0,
    _ => 0,
  };
}
