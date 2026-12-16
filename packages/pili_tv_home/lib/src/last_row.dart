/// Whether [index] sits in the last (possibly partial) row of a grid.
///
/// Paging prefetch fires on entry to that row, independent of which direction
/// the remote arrived from, so this is a pure row comparison: it never tracks
/// a previous focus position or step path. Row maths follow the live column
/// count instead of a hard-coded "tail three" threshold, which missed the
/// first cell of the last row in the 4-column layout.
bool isInLastRow(int index, int itemCount, int columns) {
  if (index < 0 || itemCount <= 0 || columns <= 0) return false;
  return index ~/ columns >= (itemCount - 1) ~/ columns;
}
