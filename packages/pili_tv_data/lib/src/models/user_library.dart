/// One created favourites folder of the signed-in account.
class UserFolder {
  const UserFolder({
    required this.id,
    required this.name,
    required this.coverUrl,
    required this.count,
  });

  final int id;
  final String name;
  final String coverUrl;
  final int count;

  @override
  bool operator ==(Object other) =>
      other is UserFolder && other.id == id && other.name == name;

  @override
  int get hashCode => Object.hash(id, name);
}
