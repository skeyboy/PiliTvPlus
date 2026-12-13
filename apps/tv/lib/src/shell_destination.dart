library;

import 'package:pili_tv_data/pili_tv_data.dart';

/// Stable identity of one shell destination.
///
/// The sidebar is driven by an online region list that can shrink or reorder.
/// Storing a raw index would then point at a different page; storing identity
/// lets us remap to the new index before handing routes to `AutoTabsRouter`.
typedef ShellDestination = ({String kind, int? rid});

/// Reads the destination at [index] from the current [sections] list.
///
/// Only reachable tab indexes are meaningful: the account centre is a pushed
/// page (not a tab), so anything past the regions falls back to home instead of
/// pretending to be a destination the router can activate.
ShellDestination destinationAt(
  int index,
  List<CategorySection> sections,
) {
  if (index <= 0) return (kind: 'home', rid: null);
  final int categoryIndex = index - 1;
  if (categoryIndex < sections.length) {
    return (kind: 'category', rid: sections[categoryIndex].rid);
  }
  return (kind: 'home', rid: null);
}

/// Maps a destination identity back to an index in a possibly changed list.
///
/// A removed region returns home rather than silently landing on whichever
/// region now occupies its old position.
int indexFor(
  ShellDestination destination,
  List<CategorySection> sections,
) {
  switch (destination.kind) {
    case 'home':
      return 0;
    case 'mine':
      // Both pinned entries are outside the tab list now: the account centre is
      // a pushed page, so any stale 'mine' destination resolves to home.
      return 0;
    default:
      if (destination.rid == null) return 0;
      final int index = sections.indexWhere(
        (CategorySection section) => section.rid == destination.rid,
      );
      return index < 0 ? 0 : index + 1;
  }
}

/// Stable key for a region list; used to decide when to rebuild the tab router.
String sectionKeyOf(List<CategorySection> sections) =>
    sections.map((CategorySection section) => section.rid).join(',');
