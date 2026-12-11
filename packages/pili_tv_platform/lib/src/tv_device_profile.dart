library;

/// Hardware budget tier of the host device.
///
/// Android TV boxes span roughly 1 GB to 4 GB of RAM, and the decoder, the
/// image pipeline and Skia all draw from the same pool. Everything that
/// allocates by area (cover decode, image cache, background blur) is sized
/// from this tier instead of a compile-time constant.
enum TvDeviceTier {
  /// 1 GB class boxes: ~280 MB is the whole practical heap for the process.
  low,

  /// 2 GB class boxes.
  mid,

  /// 3 GB and up.
  high;

  /// Maps a total-RAM reading (in MB) onto a tier.
  static TvDeviceTier fromRam(int totalRamMb) {
    if (totalRamMb <= 0) return TvDeviceTier.mid;
    if (totalRamMb <= 1536) return TvDeviceTier.low;
    if (totalRamMb <= 2560) return TvDeviceTier.mid;
    return TvDeviceTier.high;
  }
}

/// Immutable description of what the host TV can afford.
class TvDeviceProfile {
  const TvDeviceProfile({
    this.totalRamMb = 0,
    this.memoryClassMb = 0,
    this.isLowRamDevice = false,
    this.sdkInt = 0,
    this.tier = TvDeviceTier.mid,
    this.source = TvProfileSource.fallback,
  });

  /// Physical RAM in megabytes; `0` when the platform did not report it.
  final int totalRamMb;

  /// `ActivityManager.getMemoryClass()`, in megabytes.
  final int memoryClassMb;

  /// `ActivityManager.isLowRamDevice()`.
  final bool isLowRamDevice;

  /// Android API level; `0` on non-Android hosts.
  final int sdkInt;

  final TvDeviceTier tier;

  /// Where the numbers came from, surfaced for logging only.
  final TvProfileSource source;

  /// Byte budget for Flutter's [ImageCache].
  ///
  /// Flutter ships 100 MB / 1000 entries, which is a phone default: on a 1 GB
  /// TV that alone can be a third of the usable heap once Skia and the video
  /// decoder are counted.
  int get imageCacheBytes => switch (tier) {
    TvDeviceTier.low => 40 << 20,
    TvDeviceTier.mid => 72 << 20,
    TvDeviceTier.high => 128 << 20,
  };

  /// Entry budget for [ImageCache]. A cover at [maxDecodeWidth] is roughly
  /// 0.3–1.2 MB, so the byte budget stays the binding constraint.
  int get imageCacheEntries => switch (tier) {
    TvDeviceTier.low => 120,
    TvDeviceTier.mid => 220,
    TvDeviceTier.high => 320,
  };

  /// Hard ceiling for a cover's decoded width in device pixels.
  ///
  /// A 1080p TV at device pixel ratio 2.0 shows a four-up card roughly 460 px
  /// wide; decoding the CDN's 1280 px source for it wastes ~6x the memory.
  int get maxDecodeWidth => switch (tier) {
    TvDeviceTier.low => 640,
    TvDeviceTier.mid => 1024,
    TvDeviceTier.high => 1600,
  };

  /// Blur radius for the full-screen focus backdrop.
  ///
  /// `ImageFiltered` runs a saveLayer over the whole screen every time the
  /// backdrop changes — once per focused card. On a low tier the visual
  /// difference between sigma 10 and 18 is invisible under the dimming
  /// gradient, but the raster cost is not.
  double get backdropBlurSigma => switch (tier) {
    TvDeviceTier.low => 10,
    TvDeviceTier.mid => 14,
    TvDeviceTier.high => 18,
  };

  TvDeviceProfile copyWith({
    int? totalRamMb,
    int? memoryClassMb,
    bool? isLowRamDevice,
    int? sdkInt,
    TvDeviceTier? tier,
    TvProfileSource? source,
  }) {
    return TvDeviceProfile(
      totalRamMb: totalRamMb ?? this.totalRamMb,
      memoryClassMb: memoryClassMb ?? this.memoryClassMb,
      isLowRamDevice: isLowRamDevice ?? this.isLowRamDevice,
      sdkInt: sdkInt ?? this.sdkInt,
      tier: tier ?? this.tier,
      source: source ?? this.source,
    );
  }

  @override
  String toString() =>
      'TvDeviceProfile(tier: ${tier.name}, ram: ${totalRamMb}MB, '
      'lowRam: $isLowRamDevice, source: ${source.name})';
}

/// Where a [TvDeviceProfile] came from.
enum TvProfileSource {
  /// Reported over the platform channel.
  native,

  /// The channel was missing, threw, or timed out.
  fallback,
}
