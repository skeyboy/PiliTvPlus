/// The subset of a GitHub Release the updater needs.
class TvRelease {
  const TvRelease({
    required this.version,
    required this.notes,
    required this.htmlUrl,
    this.name,
    this.apkUrl,
    this.apkName,
    this.apkSize,
    this.publishedAt,
  });

  final String version;

  /// Release title, when the author supplied one.
  final String? name;

  /// Markdown body, trimmed to a sane length by the repository.
  final String notes;

  /// Human-facing release page, used when no APK asset is available.
  final String htmlUrl;

  /// `browser_download_url` of the chosen `.apk` asset.
  final String? apkUrl;

  final String? apkName;

  final int? apkSize;

  final DateTime? publishedAt;

  bool get hasApk => apkUrl != null && apkUrl!.isNotEmpty;

  factory TvRelease.fromGitHubJson(Map<String, dynamic> json) {
    final String tag = (json['tag_name'] as String?)?.trim() ?? '';
    final List<dynamic> assets =
        (json['assets'] as List<dynamic>?) ?? const <dynamic>[];
    final Map<String, dynamic>? apk = _pickApk(assets);

    return TvRelease(
      version: tag,
      name: (json['name'] as String?)?.trim().isEmpty ?? true
          ? null
          : (json['name'] as String).trim(),
      notes: (json['body'] as String?)?.trim() ?? '',
      htmlUrl: (json['html_url'] as String?)?.trim() ?? '',
      apkUrl: apk == null ? null : apk['browser_download_url'] as String?,
      apkName: apk == null ? null : apk['name'] as String?,
      apkSize: apk == null ? null : apk['size'] as int?,
      publishedAt: _parseTime(json['published_at'] as String?),
    );
  }

  /// Release assets are unordered; prefer a universal APK so a TV box does
  /// not end up with an ABI-specific build it cannot install.
  static Map<String, dynamic>? _pickApk(List<dynamic> assets) {
    final List<Map<String, dynamic>> apks = assets
        .whereType<Map<String, dynamic>>()
        .where(
          (Map<String, dynamic> asset) =>
              (asset['name'] as String?)?.toLowerCase().endsWith('.apk') ??
              false,
        )
        .toList(growable: false);
    if (apks.isEmpty) return null;
    for (final Map<String, dynamic> asset in apks) {
      final String name = (asset['name'] as String?)?.toLowerCase() ?? '';
      if (name.contains('universal')) return asset;
    }
    return apks.first;
  }

  static DateTime? _parseTime(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw)?.toLocal();
  }
}
