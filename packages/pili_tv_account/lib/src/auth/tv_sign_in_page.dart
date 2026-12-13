import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../providers/auth_providers.dart';
import 'auth_labels.dart';

/// Full-screen QR sign-in, shared by every "this needs an account" entry point.
///
/// It is a root route rather than a panel inside the account page so that any
/// action anywhere in the app can push it: [AuthController.ensureSignedIn]
/// resolves the result and the caller simply continues when it returns `true`.
@RoutePage()
class TvSignInPage extends ConsumerStatefulWidget {
  const TvSignInPage({super.key});

  @override
  ConsumerState<TvSignInPage> createState() => _TvSignInPageState();
}

class _TvSignInPageState extends ConsumerState<TvSignInPage> {
  final FocusNode _refreshNode = FocusNode(debugLabel: 'TvSignIn-refresh');
  final FocusNode _cancelNode = FocusNode(debugLabel: 'TvSignIn-cancel');

  AuthLabels get _labels => AuthLabels.current();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(ref.read(loginQrProvider.notifier).start());
      _refreshNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _refreshNode.dispose();
    _cancelNode.dispose();
    // Leaving the page must stop the 2s poll; the handshake is worthless once
    // the QR is off screen.
    ref.read(loginQrProvider.notifier).cancel();
    super.dispose();
  }

  void _close({required bool signedIn}) {
    if (!mounted) return;
    if (context.router.canPop()) {
      context.router.pop(signedIn);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AuthSession session = ref.watch(authSessionProvider);
    final LoginQrState qrState = ref.watch(loginQrProvider);
    final Translations t = Translations.of(context);

    // A successful poll flips the session; hand the result back to whoever
    // asked for it so the pending action can continue.
    if (session.isLogin) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _close(signedIn: true),
      );
    }

    return TvPageRoot(
      child: TvBackScope(
        onBack: () {
          _close(signedIn: false);
          return true;
        },
        child: FocusTraversalGroup(
          // Material: this is a root route, so nothing above provides a
          // DefaultTextStyle; without it every label renders underlined.
          child: Material(
            color: TvPalette.background,
            child: Padding(
              padding: const EdgeInsets.all(TvSpacing.xl),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Align(
                    alignment: Alignment.centerLeft,
                    child: _buildQrTile(qrState),
                  ),
                  const SizedBox(width: TvSpacing.xl),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          _labels.loginTitle,
                          style: const TextStyle(
                            color: TvPalette.onBackground,
                            fontSize: 34,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: TvSpacing.xs),
                        Text(
                          _labels.loginHint,
                          style: const TextStyle(
                            color: TvPalette.onBackgroundMuted,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: TvSpacing.lg),
                        _buildStatusLine(qrState),
                        const SizedBox(height: TvSpacing.xl),
                        Wrap(
                          spacing: TvSpacing.md,
                          runSpacing: TvSpacing.sm,
                          children: <Widget>[
                            _buildButton(
                              node: _refreshNode,
                              label: _labels.refresh,
                              onActivate: () => unawaited(
                                ref.read(loginQrProvider.notifier).refresh(),
                              ),
                            ),
                            _buildButton(
                              node: _cancelNode,
                              label: _labels.cancel,
                              onActivate: () => _close(signedIn: false),
                            ),
                          ],
                        ),
                        const SizedBox(height: TvSpacing.lg),
                        Text(
                          t.mine.loginHint,
                          style: const TextStyle(
                            color: TvPalette.onBackgroundMuted,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// White QR tile; keeps a stable size while the handshake is loading or
  /// when the code expired (the code itself is dimmed behind a badge).
  Widget _buildQrTile(LoginQrState qrState) {
    final LoginQrData? qr = qrState.qr;
    final bool expired = qrState.status == LoginQrStatus.expired;
    return Container(
      width: 360,
      height: 360,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: qr == null
          ? Center(
              child: qrState.status == LoginQrStatus.loading
                  ? const SizedBox(
                      width: 36,
                      height: 36,
                      child: CircularProgressIndicator(strokeWidth: 3),
                    )
                  : const Icon(
                      Icons.qr_code_2,
                      size: 140,
                      color: TvPalette.outline,
                    ),
            )
          : Stack(
              fit: StackFit.expand,
              children: <Widget>[
                Opacity(
                  opacity: expired ? 0.2 : 1,
                  // Center, not expand: the code keeps its square aspect ratio.
                  child: Center(
                    child: QrImageView(
                      data: qr.url,
                      size: 336,
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.all(12),
                    ),
                  ),
                ),
                if (expired)
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: TvSpacing.md,
                        vertical: TvSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: TvPalette.surfaceRaised,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _labels.expiredShort,
                        style: const TextStyle(
                          color: TvPalette.onBackground,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _buildStatusLine(LoginQrState qrState) {
    final String? detail = qrState.status == LoginQrStatus.failed
        ? qrState.message
        : null;
    final (
      IconData icon,
      Color color,
      String message,
    ) = switch (qrState.status) {
      LoginQrStatus.idle || LoginQrStatus.loading => (
        Icons.hourglass_top,
        TvPalette.onBackgroundMuted,
        Translations.of(context).common.loading,
      ),
      LoginQrStatus.ready => (
        Icons.qr_code_scanner,
        TvPalette.secondary,
        _labels.waiting,
      ),
      LoginQrStatus.scanned => (
        Icons.phonelink_ring,
        TvPalette.primary,
        _labels.scanned,
      ),
      LoginQrStatus.expired => (
        Icons.timer_off_outlined,
        TvPalette.error,
        _labels.expired,
      ),
      LoginQrStatus.failed => (
        Icons.error_outline,
        TvPalette.error,
        _labels.failed,
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(icon, size: 26, color: color),
            const SizedBox(width: TvSpacing.sm),
            Expanded(
              child: Text(
                message,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: color, fontSize: 20),
              ),
            ),
          ],
        ),
        if (detail != null && detail.isNotEmpty) ...<Widget>[
          const SizedBox(height: TvSpacing.xs),
          Text(
            detail,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: TvPalette.onBackgroundMuted,
              fontSize: 14,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildButton({
    required FocusNode node,
    required String label,
    required VoidCallback onActivate,
  }) => TvFocusable(
    focusNode: node,
    onActivate: onActivate,
    child: Container(
      constraints: const BoxConstraints(minWidth: 132, minHeight: 56),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(
        horizontal: TvSpacing.lg,
        vertical: TvSpacing.md,
      ),
      decoration: BoxDecoration(
        color: TvPalette.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TvPalette.outline),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: TvPalette.onBackground,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
