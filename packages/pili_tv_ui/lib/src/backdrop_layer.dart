library;

import 'package:flutter/material.dart';

import 'widgets/focus_backdrop.dart';

/// Cross-fades the full-screen backdrop as the focused tile changes.
///
/// `null` fades the cover out and leaves only the dimming gradient, which is
/// how a feed returns to the plain background once the remote scrolls past the
/// backdrop rows. The gradient is painted once outside the switcher so
/// overlapping layers cannot briefly double-darken the page.
class TvBackdropLayer extends StatelessWidget {
  const TvBackdropLayer({required this.coverUrl, super.key});

  /// Long enough to read as a soft dissolve on a 10-foot screen; the cover
  /// still settles before the next deliberate D-pad selection.
  static const Duration _duration = Duration(milliseconds: 560);

  final String? coverUrl;

  @override
  Widget build(BuildContext context) {
    final String? url = coverUrl;
    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          AnimatedSwitcher(
            duration: _duration,
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            layoutBuilder:
                (Widget? current, List<Widget> previous) => Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    ...previous,
                    if (current != null) current,
                  ],
                ),
            child:
                url == null
                    ? const SizedBox.expand(
                      key: ValueKey<String>('no-backdrop'),
                    )
                    : TvFocusBackdrop(
                      key: ValueKey<String>(url),
                      coverUrl: url,
                      includeDimming: false,
                    ),
          ),
          const TvBackdropDimming(),
        ],
      ),
    );
  }
}
