/// One APK asset of a release, classified by the ABI it was built for.
class TvApkAsset {
  const TvApkAsset({
    required this.name,
    required this.url,
    this.size,
    this.abi,
  });

  final String name;
  final String url;
  final int? size;

  /// `armeabi-v7a`, `arm64-v8a`, `universal`, or `null` when the file name
  /// carries no ABI hint (for example a legacy single APK).
  final String? abi;

  bool get isUniversal => abi == 'universal';
}

/// The subset of a GitHub Release the updater needs.
class TvRelease {
  const TvRelease({
    required this.version,
    required this.notes,
    required this.htmlUrl,
    this.name,
    this.apkAssets = const <TvApkAsset>[],
    this.publishedAt,
  });

  final String version;

  /// Release title, when the author supplied one.
  final String? name;

  /// Markdown body, trimmed to a sane length by the repository.
  final String notes;

  /// Human-facing release page, used when no compatible APK is available.
  final String htmlUrl;

  /// Every `.apk` asset of the release, ordered as GitHub returned them.
  final List<TvApkAsset> apkAssets;

  final DateTime? publishedAt;

  bool get hasApk => apkAssets.isNotEmpty;

  /// Picks the asset that can actually be installed on a device with [abi].
  ///
  /// An exact ABI match wins, then a universal APK, then the only asset when
  /// the release has exactly one APK. With several split packages and no
  /// match we return `null` instead of guessing: installing the wrong ABI is
  /// guaranteed to fail, and a silent wrong download is worse than a clear
  /// "no compatible package" message.
  TvApkAsset? apkForAbi(String? abi) {
    if (abi != null && abi.isNotEmpty) {
      for (final TvApkAsset asset in apkAssets) {
        if (asset.abi == abi) return asset;
      }
    }
    for (final TvApkAsset asset in apkAssets) {
      if (asset.isUniversal) return asset;
    }
    if (apkAssets.length == 1) return apkAssets.first;
    return null;
  }

  factory TvRelease.fromGitHubJson(Map<String, dynamic> json) {
    final String tag = (json['tag_name'] as String?)?.trim() ?? '';
    final List<dynamic> assets =
        (json['assets'] as List<dynamic>?) ?? const <dynamic>[];

    return TvRelease(
      version: tag,
      name: (json['name'] as String?)?.trim().isEmpty ?? true
          ? null
          : (json['name'] as String).trim(),
      notes: (json['body'] as String?)?.trim() ?? '',
      htmlUrl: (json['html_url'] as String?)?.trim() ?? '',
      apkAssets: _parseApks(assets),
      publishedAt: _parseTime(json['published_at'] as String?),
    );
  }

  static List<TvApkAsset> _parseApks(List<dynamic> assets) {
    final List<TvApkAsset> parsed = <TvApkAsset>[];
    for (final Map<String, dynamic> asset
        in assets.whereType<Map<String, dynamic>>()) {
      final String name = (asset['name'] as String?)?.trim() ?? '';
      final String url =
          (asset['browser_download_url'] as String?)?.trim() ?? '';
      if (!name.toLowerCase().endsWith('.apk') || url.isEmpty) continue;
      parsed.add(
        TvApkAsset(
          name: name,
          url: url,
          size: asset['size'] as int?,
          abi: _abiOf(name),
        ),
      );
    }
    return parsed;
  }

  /// Reads the ABI out of the asset name produced by CI:
  /// `PiliTvPlus-v0.1.2-armeabi-v7a.apk` / `…-arm64-v8a.apk`.
  static String? _abiOf(String name) {
    final String lower = name.toLowerCase();
    if (lower.contains('universal')) return 'universal';
    // Check 64-bit first: "arm64-v8a" also contains "arm".
    if (lower.contains('arm64') || lower.contains('aarch64')) {
      return 'arm64-v8a';
    }
    if (lower.contains('armeabi') ||
        lower.contains('armv7') ||
        lower.contains('arm32')) {
      return 'armeabi-v7a';
    }
    return null;
  }

  static DateTime? _parseTime(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw)?.toLocal();
  }
}
