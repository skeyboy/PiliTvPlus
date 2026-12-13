/// Compares dotted version labels such as `0.1.1`, `v0.2.0+3` and `1.2`.
///
/// Release tags and the app's `pubspec.yaml` version do not always use the
/// same notation: tags may carry a `v` prefix or a `+buildNumber` suffix.
/// Only the numeric `major.minor.patch` part participates in the comparison,
/// so a rebuild (`0.1.1+2` → `0.1.1+3`) does not look like an update.
abstract final class AppVersion {
  /// Returns a positive number when [a] is newer than [b], a negative number
  /// when [a] is older, and zero when the numeric parts are equal.
  static int compare(String a, String b) {
    final List<int> left = _parts(a);
    final List<int> right = _parts(b);
    final int length = left.length > right.length ? left.length : right.length;
    for (int i = 0; i < length; i++) {
      final int lhs = i < left.length ? left[i] : 0;
      final int rhs = i < right.length ? right[i] : 0;
      if (lhs != rhs) return lhs > rhs ? 1 : -1;
    }
    return 0;
  }

  /// Whether [candidate] is a strictly newer release than [current].
  static bool isNewer(String candidate, String current) =>
      compare(candidate, current) > 0;

  /// Strips a leading `v`, pre-release/build suffixes and non-numeric noise.
  static List<int> _parts(String value) {
    String core = value.trim();
    if (core.startsWith('v') || core.startsWith('V')) {
      core = core.substring(1);
    }
    // `0.1.1+2`, `0.1.1-beta.1` → `0.1.1`.
    final int cut = core.indexOf(RegExp(r'[+\-]'));
    if (cut >= 0) core = core.substring(0, cut);
    return core
        .split('.')
        .map((String part) => int.tryParse(part.trim()) ?? 0)
        .toList(growable: false);
  }
}
