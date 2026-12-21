library;

import 'package:flutter/material.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';

/// Asks the viewer to confirm leaving the app. Returns `true` only when the
/// exit button is activated; Back and Cancel both return `false`.
Future<bool> showExitConfirmation(BuildContext context) async {
  final bool? confirmed = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => const ExitConfirmationDialog(),
  );
  return confirmed ?? false;
}

class ExitConfirmationDialog extends StatelessWidget {
  const ExitConfirmationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.common;
    return Dialog(
      backgroundColor: TvPalette.surface,
      surfaceTintColor: TvPalette.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      // The dialog route lives in the root Overlay, outside the shell's
      // TvNavigation, so it needs its own remote-key handling.
      child: TvNavigation(
        child: Padding(
          padding: const EdgeInsets.all(TvSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                t.exitConfirmTitle,
                style: const TextStyle(
                  color: TvPalette.onBackground,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: TvSpacing.sm),
              SizedBox(
                width: 420,
                child: Text(
                  t.exitConfirmMessage,
                  style: const TextStyle(
                    color: TvPalette.onBackgroundMuted,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: TvSpacing.lg),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  // Cancel is the safe default: a stray OK press on the
                  // remote must not close the TV app.
                  TvFocusable(
                    autofocus: true,
                    onActivate: () => Navigator.of(context).pop(false),
                    child: _Action(label: t.cancel, primary: false),
                  ),
                  const SizedBox(width: TvSpacing.md),
                  TvFocusable(
                    onActivate: () => Navigator.of(context).pop(true),
                    child: _Action(label: t.exit, primary: true),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({required this.label, required this.primary});

  final String label;
  final bool primary;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minWidth: 140),
    padding: const EdgeInsets.symmetric(
      horizontal: TvSpacing.md,
      vertical: TvSpacing.sm,
    ),
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: primary ? TvPalette.primary : TvPalette.surfaceRaised,
      borderRadius: BorderRadius.circular(12),
      border: primary ? null : Border.all(color: TvPalette.outline),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: primary ? TvPalette.onBackground : TvPalette.onBackgroundMuted,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
