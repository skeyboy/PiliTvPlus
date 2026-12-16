library;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Pure focus decisions for the detail page's nested panes.
///
/// The page wires its panes by explicit [FocusNode] hand-offs instead of
/// relying on Flutter's geometric traversal: the player is a texture inside a
/// Stack, the tab content lives behind a nested router, and the episode sheet
/// is a modal above both. Keeping the decisions here makes the edge behaviour
/// unit-testable without pumping a media session.

/// Up from the first row of the active tab returns to the tab rail.
///
/// Deeper rows must keep normal in-list movement, so the check is against the
/// exact node the host assigned to row 0 of the visible tab.
bool exitsTabPaneUp({
  required LogicalKeyboardKey key,
  required FocusNode? primary,
  required FocusNode firstRow,
}) => key == LogicalKeyboardKey.arrowUp && primary == firstRow;

/// Whether [key] would move the remote out of the full-screen episode sheet.
///
/// The sheet is a single column over the player: Right has nowhere to go, and
/// Up only escapes when the remote is on the top row. Left and Menu are
/// handled separately as "close the sheet".
bool escapesSheet({
  required LogicalKeyboardKey key,
  required FocusNode? primary,
  required FocusNode topRow,
}) =>
    key == LogicalKeyboardKey.arrowRight ||
    (key == LogicalKeyboardKey.arrowUp && primary == topRow);
