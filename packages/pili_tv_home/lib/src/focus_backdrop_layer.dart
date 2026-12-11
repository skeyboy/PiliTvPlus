library;

import 'package:flutter/material.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

/// Cross-fades the cover of the currently focused tile behind the whole page.
///
/// Passing a `null` [coverUrl] fades the backdrop out, which is how a paged
/// feed returns to a plain background once the remote scrolls past the second
/// row.
class TvBackdropLayer extends StatelessWidget {
  const TvBackdropLayer({required this.coverUrl, super.key});

  static const Duration _duration = Duration(milliseconds: 400);

  final String? coverUrl;

  @override
  Widget build(BuildContext context) {
    final String? url = coverUrl;
    return IgnorePointer(
      child: AnimatedSwitcher(
        duration: _duration,
        layoutBuilder: (Widget? current, List<Widget> previous) =>
            Stack(
              fit: StackFit.expand,
              children: <Widget>[
                ...previous,
                if (current != null) current,
              ],
            ),
        child: url == null
            ? const SizedBox.expand(key: ValueKey<String>('no-backdrop'))
            : TvFocusBackdrop(key: ValueKey<String>(url), coverUrl: url),
      ),
    );
  }
}
