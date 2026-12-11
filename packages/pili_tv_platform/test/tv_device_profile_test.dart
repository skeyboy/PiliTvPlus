import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_platform/src/tv_device_profile.dart';

void main() {
  group('TvDeviceTier.fromRam', () {
    test('treats 1 GB boxes as low tier', () {
      expect(TvDeviceTier.fromRam(1024), TvDeviceTier.low);
      expect(TvDeviceTier.fromRam(1536), TvDeviceTier.low);
    });

    test('treats 2 GB boxes as mid tier', () {
      expect(TvDeviceTier.fromRam(2048), TvDeviceTier.mid);
      expect(TvDeviceTier.fromRam(2560), TvDeviceTier.mid);
    });

    test('treats 3 GB and up as high tier', () {
      expect(TvDeviceTier.fromRam(3072), TvDeviceTier.high);
      expect(TvDeviceTier.fromRam(4096), TvDeviceTier.high);
    });

    test('falls back to mid when the host reported nothing', () {
      expect(TvDeviceTier.fromRam(0), TvDeviceTier.mid);
      expect(TvDeviceTier.fromRam(-1), TvDeviceTier.mid);
    });
  });

  group('TvDeviceProfile budgets', () {
    const TvDeviceProfile low = TvDeviceProfile(tier: TvDeviceTier.low);
    const TvDeviceProfile mid = TvDeviceProfile(tier: TvDeviceTier.mid);
    const TvDeviceProfile high = TvDeviceProfile(tier: TvDeviceTier.high);

    test('image cache grows with the tier and stays under the app budget', () {
      expect(low.imageCacheBytes, 40 << 20);
      expect(mid.imageCacheBytes, 72 << 20);
      expect(high.imageCacheBytes, 128 << 20);
      expect(low.imageCacheEntries, lessThan(mid.imageCacheEntries));
      expect(mid.imageCacheEntries, lessThan(high.imageCacheEntries));
    });

    test('decode ceiling grows with the tier', () {
      expect(low.maxDecodeWidth, lessThan(mid.maxDecodeWidth));
      expect(mid.maxDecodeWidth, lessThan(high.maxDecodeWidth));
    });

    test('backdrop blur grows with the tier', () {
      expect(low.backdropBlurSigma, lessThan(mid.backdropBlurSigma));
      expect(mid.backdropBlurSigma, lessThan(high.backdropBlurSigma));
    });

    test('default profile is the mid fallback', () {
      const TvDeviceProfile fallback = TvDeviceProfile();
      expect(fallback.tier, TvDeviceTier.mid);
      expect(fallback.source, TvProfileSource.fallback);
      expect(fallback.totalRamMb, 0);
    });

    test('copyWith only replaces the named fields', () {
      const TvDeviceProfile base = TvDeviceProfile(totalRamMb: 1024);
      final TvDeviceProfile updated = base.copyWith(
        tier: TvDeviceTier.low,
        source: TvProfileSource.native,
      );
      expect(updated.totalRamMb, 1024);
      expect(updated.tier, TvDeviceTier.low);
      expect(updated.source, TvProfileSource.native);
    });
  });
}
