import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show debugPrint;

import 'release_info.dart';

/// Reads release metadata from the public GitHub Releases API.
///
/// The token is optional: unauthenticated requests are limited to 60/hour per
/// IP, and the app checks at most once every six hours. Builds that want the
/// higher limit can pass `--dart-define=PILI_GITHUB_TOKEN=…` without shipping
/// a secret in the repository.
class UpdateRepository {
  UpdateRepository({
    Dio? dio,
    this.owner = 'skeyboy',
    this.repo = 'PiliTvPlus',
  }) : _dio = dio ?? _defaultDio();

  static const String _apiBase = 'https://api.github.com';
  static const String _token = String.fromEnvironment('PILI_GITHUB_TOKEN');

  final Dio _dio;
  final String owner;
  final String repo;

  static Dio _defaultDio() => Dio(
        BaseOptions(
          baseUrl: _apiBase,
          connectTimeout: const Duration(seconds: 8),
          receiveTimeout: const Duration(seconds: 15),
          headers: <String, dynamic>{
            'Accept': 'application/vnd.github+json',
            'X-GitHub-Api-Version': '2022-11-28',
            'User-Agent': 'PiliTvPlus-Updater',
            if (_token.isNotEmpty) 'Authorization': 'Bearer $_token',
          },
        ),
      );

  /// Latest non-draft, non-prerelease release, or `null` on any failure.
  ///
  /// An updater must never break startup: every network/parse error is logged
  /// and swallowed so callers can simply stay quiet and carry on.
  Future<TvRelease?> latestRelease() async {
    try {
      final Response<dynamic> response = await _dio.get<dynamic>(
        '/repos/$owner/$repo/releases/latest',
      );
      final Object? data = response.data;
      if (data is! Map<String, dynamic>) return null;
      if (data['draft'] == true || data['prerelease'] == true) return null;

      final TvRelease release = TvRelease.fromGitHubJson(data);
      if (release.version.isEmpty) return null;
      return release;
    } on DioException catch (error) {
      debugPrint('[pili_tv] update check failed: ${error.message}');
      return null;
    } catch (error) {
      debugPrint('[pili_tv] update parse failed: $error');
      return null;
    }
  }

  /// Streams the APK to an app-private file and returns its path.
  ///
  /// No storage permission is needed: `directory` is app-private, which is
  /// visible to the package installer through open_filex's FileProvider on
  /// every supported Android version.
  Future<String> downloadApk({
    required TvRelease release,
    required TvApkAsset apk,
    required String directory,
    required void Function(int received, int total) onProgress,
    CancelToken? cancelToken,
  }) async {
    final String url = apk.url;
    final String abiSuffix = apk.abi == null ? '' : '-${apk.abi}';
    final String target =
        '$directory/pili-tv-${release.version}$abiSuffix.apk';
    // A failed download stays as `.part` and never looks like a finished one.
    final String partial = '$target.part';

    await _dio.download(
      url,
      partial,
      cancelToken: cancelToken,
      options: Options(
        headers: const <String, dynamic>{
          'Accept': 'application/octet-stream',
          'User-Agent': 'PiliTvPlus-Updater',
        },
        // A TV on Wi-Fi can take a while; the metadata timeout is too short.
        receiveTimeout: const Duration(seconds: 120),
        followRedirects: true,
      ),
      onReceiveProgress: onProgress,
    );

    final File downloaded = File(partial);
    final int actualSize = await downloaded.length();
    if (actualSize == 0) {
      await downloaded.delete();
      throw const FileSystemException('downloaded APK is empty');
    }
    final int? expected = apk.size;
    if (expected != null && expected > 0 && actualSize != expected) {
      await downloaded.delete();
      throw FileSystemException(
        'APK size mismatch: expected $expected, got $actualSize',
        partial,
      );
    }
    // The installer decides the file type by its extension, so the temp
    // suffix must disappear before the file is handed over.
    if (await File(target).exists()) await File(target).delete();
    await downloaded.rename(target);
    return target;
  }
}
