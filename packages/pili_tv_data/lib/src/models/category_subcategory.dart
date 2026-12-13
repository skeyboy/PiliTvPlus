/// A second-level region discovered inside one top-level TV sidebar region.
///
/// Bilibili's `newlist` endpoint only accepts top-level region ids, but each
/// returned archive carries its own `tid`/`tname`. Grouping those gives a real
/// sub-category list without depending on an undocumented region-tree API.
class CategorySubcategory {
  const CategorySubcategory({
    required this.rid,
    required this.name,
    required this.count,
  });

  final int rid;
  final String name;

  /// How many sampled archives belonged to this sub-category. Used to rank the
  /// rail so the entries users are most likely to want come first.
  final int count;

  @override
  bool operator ==(Object other) =>
      other is CategorySubcategory && other.rid == rid && other.name == name;

  @override
  int get hashCode => Object.hash(rid, name);
}
