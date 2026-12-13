import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart' show TvPalette, TvSpacing;
import 'package:url_launcher/url_launcher.dart';

import 'release_info.dart';
import 'update_controller.dart';
import 'update_strings.dart';

/// Shows the update prompt once the controller reports a newer release.
Future<void> showUpdateDialog(BuildContext context) => showDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (BuildContext context) => const UpdateDialog(),
);

class UpdateDialog extends ConsumerStatefulWidget {
  const UpdateDialog({super.key});

  @override
  ConsumerState<UpdateDialog> createState() => _UpdateDialogState();
}

class _UpdateDialogState extends ConsumerState<UpdateDialog> {
  Future<void> _openReleasePage(TvRelease release) async {
    final Uri url = Uri.tryParse(release.htmlUrl) ?? Uri.https('github.com');
    final bool opened = await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );
    if (!opened && mounted) {
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(content: Text(release.htmlUrl)),
      );
    }
  }

  void _close() {
    ref.read(updateControllerProvider.notifier).dismiss();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final UpdateState state = ref.watch(updateControllerProvider);
    final TvRelease? release = state.release;

    return AlertDialog(
      backgroundColor: TvPalette.surface,
      surfaceTintColor: TvPalette.surface,
      title: Text(
        state.phase == UpdatePhase.needPermission
            ? UpdateStrings.permissionTitle
            : UpdateStrings.title,
        style: const TextStyle(color: TvPalette.onBackground),
      ),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (release != null) ...<Widget>[
                _Line(
                  label: UpdateStrings.latestVersion,
                  value: release.version,
                ),
                if (state.apk != null) ...<Widget>[
                  const SizedBox(height: TvSpacing.xs),
                  _Line(
                    label: UpdateStrings.packageType,
                    value: state.apk!.abi ?? UpdateStrings.universal,
                  ),
                ],
                const SizedBox(height: TvSpacing.sm),
              ],
              if (state.phase == UpdatePhase.needPermission) ...<Widget>[
                Text(
                  UpdateStrings.permissionHint,
                  style: TextStyle(color: TvPalette.onBackgroundMuted),
                ),
              ] else if (state.phase == UpdatePhase.downloading ||
                  state.phase == UpdatePhase.downloaded) ...<Widget>[
                LinearProgressIndicator(
                  value: state.phase == UpdatePhase.downloaded
                      ? 1
                      : state.progress / 100,
                  color: TvPalette.primary,
                  backgroundColor: TvPalette.outline,
                ),
                const SizedBox(height: TvSpacing.sm),
                Text(
                  state.phase == UpdatePhase.downloaded
                      ? UpdateStrings.preparing
                      : UpdateStrings.progress(
                          state.progress,
                          _formatBytes(state.received),
                          state.total > 0 ? _formatBytes(state.total) : '—',
                        ),
                  style: const TextStyle(color: TvPalette.onBackgroundMuted),
                ),
              ] else if (state.message != null &&
                  state.message!.isNotEmpty) ...<Widget>[
                Text(
                  state.message!,
                  style: const TextStyle(color: TvPalette.error),
                ),
              ] else ...<Widget>[
                Text(
                  UpdateStrings.releaseNotes,
                  style: TextStyle(
                    color: TvPalette.onBackground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: TvSpacing.xs),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 240),
                  child: SingleChildScrollView(
                    child: MarkdownBody(
                      // CHANGELOG / GitHub Release bodies are Markdown, and
                      // are rendered as such instead of showing raw hashes
                      // and asterisks in the TV dialog.
                      data: release == null || release.notes.isEmpty
                          ? UpdateStrings.noNotes
                          : release.notes,
                      shrinkWrap: true,
                      styleSheet: MarkdownStyleSheet.fromTheme(
                        Theme.of(context),
                      ).copyWith(
                        p: const TextStyle(
                          color: TvPalette.onBackgroundMuted,
                          fontSize: 14,
                          height: 1.4,
                        ),
                        h1: const TextStyle(
                          color: TvPalette.onBackground,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                        h2: const TextStyle(
                          color: TvPalette.onBackground,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                        h3: const TextStyle(
                          color: TvPalette.primary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                        strong: const TextStyle(
                          color: TvPalette.onBackground,
                          fontWeight: FontWeight.w700,
                        ),
                        a: const TextStyle(color: TvPalette.secondary),
                        code: const TextStyle(
                          color: TvPalette.secondary,
                          backgroundColor: TvPalette.surfaceRaised,
                        ),
                        listBullet: const TextStyle(color: TvPalette.primary),
                      ),
                      onTapLink: (String text, String? href, String title) {
                        if (href == null) return;
                        final Uri? uri = Uri.tryParse(href);
                        if (uri != null) {
                          unawaited(
                            launchUrl(uri, mode: LaunchMode.externalApplication),
                          );
                        }
                      },
                    ),
                  ),
                ),
                if (release != null && !release.hasApk) ...<Widget>[
                  const SizedBox(height: TvSpacing.md),
                  Text(
                    UpdateStrings.noApk,
                    style: TextStyle(color: TvPalette.error),
                  ),
                ] else if (release != null && state.apk == null) ...<Widget>[
                  const SizedBox(height: TvSpacing.md),
                  Text(
                    UpdateStrings.noCompatibleApk,
                    style: TextStyle(color: TvPalette.error),
                  ),
                ],
              ],
              if (state.phase == UpdatePhase.needPermission &&
                  state.message != null) ...<Widget>[
                const SizedBox(height: TvSpacing.sm),
                Text(
                  state.message!,
                  style: const TextStyle(color: TvPalette.error),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: <Widget>[
        for (final Widget action in _actions(state, release)) action,
      ],
    );
  }

  List<Widget> _actions(UpdateState state, TvRelease? release) {
    final UpdateController controller = ref.read(updateControllerProvider.notifier);
    switch (state.phase) {
      case UpdatePhase.available:
        return <Widget>[
          if (state.apk != null)
            ElevatedButton(
              autofocus: true,
              onPressed: controller.download,
              child: Text(UpdateStrings.download),
            ),
          if (release != null && state.apk == null)
            ElevatedButton(
              autofocus: true,
              onPressed: () => _openReleasePage(release),
              child: Text(UpdateStrings.openReleasePage),
            ),
          TextButton(
            onPressed: controller.skipCurrent,
            child: Text(UpdateStrings.skip),
          ),
          TextButton(
            onPressed: _close,
            child: Text(UpdateStrings.later),
          ),
        ];
      case UpdatePhase.downloading:
        return <Widget>[
          TextButton(
            autofocus: true,
            onPressed: controller.cancelDownload,
            child: Text(UpdateStrings.cancel),
          ),
        ];
      case UpdatePhase.downloaded:
        return <Widget>[
          ElevatedButton(
            autofocus: true,
            onPressed: controller.install,
            child: Text(UpdateStrings.install),
          ),
          TextButton(
            onPressed: _close,
            child: Text(UpdateStrings.later),
          ),
        ];
      case UpdatePhase.needPermission:
        return <Widget>[
          ElevatedButton(
            autofocus: true,
            onPressed: controller.openInstallSettings,
            child: Text(UpdateStrings.openSettings),
          ),
          TextButton(
            onPressed: _close,
            child: Text(UpdateStrings.later),
          ),
        ];
      case UpdatePhase.error:
        return <Widget>[
          TextButton(
            autofocus: true,
            onPressed: state.apk != null
                ? controller.download
                : controller.check,
            child: Text(UpdateStrings.retry),
          ),
          TextButton(
            onPressed: _close,
            child: Text(UpdateStrings.close),
          ),
        ];
      default:
        return <Widget>[
          TextButton(
            autofocus: true,
            onPressed: _close,
            child: Text(UpdateStrings.close),
          ),
        ];
    }
  }

  static String _formatBytes(int bytes) {
    if (bytes <= 0) return '0 B';
    const List<String> units = <String>['B', 'KB', 'MB', 'GB'];
    double value = bytes.toDouble();
    int unit = 0;
    while (value >= 1024 && unit < units.length - 1) {
      value /= 1024;
      unit++;
    }
    return '${value.toStringAsFixed(unit == 0 ? 0 : 1)} ${units[unit]}';
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      Text(
        '$label：',
        style: const TextStyle(color: TvPalette.onBackgroundMuted),
      ),
      Text(value, style: const TextStyle(color: TvPalette.secondary)),
    ],
  );
}
