library;

import 'package:flutter/foundation.dart';

/// Page density shared by every grid-driven page.
///
/// The value lives in memory only: it resets to [defaultColumns] when the app
/// restarts, which keeps the TV experience predictable until a persistent
/// settings store is added.
abstract final class TvLayoutSettings {
  /// Tiles per row in the loose layout.
  static const int looseColumns = 3;

  /// Tiles per row in the compact layout.
  static const int compactColumns = 4;

  static const int defaultColumns = compactColumns;

  /// Selectable densities, loose first.
  static const List<int> columnOptions = <int>[looseColumns, compactColumns];

  /// Currently selected tiles-per-row.
  static final ValueNotifier<int> gridColumns = ValueNotifier<int>(
    defaultColumns,
  );

  /// Gap between tiles for a given density.
  static double spacingFor(int columns) => columns >= compactColumns ? 16 : 8;

  /// Cell width / height that keeps the cover close to 16:9 in both densities.
  static double aspectRatioFor(int columns) => columns >= compactColumns
      ? 0.9
      : 1.0;
}
