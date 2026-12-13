import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_update/pili_tv_update.dart';

void main() {
  group('AppVersion', () {
    test('ignores tag prefixes and build numbers', () {
      expect(AppVersion.compare('v0.1.1', '0.1.1+2'), 0);
      expect(AppVersion.compare('0.1.1+3', '0.1.1+2'), 0);
    });

    test('compares numeric parts without string ordering traps', () {
      expect(AppVersion.isNewer('0.1.10', '0.1.9'), isTrue);
      expect(AppVersion.isNewer('0.2.0', '0.1.99'), isTrue);
      expect(AppVersion.isNewer('0.1.0', '0.1.1'), isFalse);
      expect(AppVersion.isNewer('1.0', '0.9.9'), isTrue);
    });

    test('handles pre-release suffixes by their stable part', () {
      expect(AppVersion.compare('v1.2.0-rc.1', '1.2.0'), 0);
    });
  });
}
