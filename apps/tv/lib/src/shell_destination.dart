library;

import 'package:pili_tv_data/pili_tv_data.dart';

/// Stable identity of one shell destination.
///
/// The sidebar is driven by an online region list that can shrink or reorder.
/// Storing a raw index would then point at a different page; storing identity
/// lets us remap to the new index before handing routes to `AutoTabsRouter`.
typedef ShellDestination = ({String kind, int? rid});

/// Reads the destination at [index] from the current [sections] list.
ShellDestination destinationAt(
  int index,
  List<CategorySection> sections,
) {
  if (index <= 0) return (kind: 'home', rid: null);
  final int categoryIndex = index - 1;
  if (categoryIndex < sections.length) {
    return (kind: 'category', rid: sections[categoryIndex].rid);
  }
  return (kind: 'mine', rid: null);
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
      return sections.length + 1;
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
