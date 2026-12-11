class User {
  final String id;
  final String name;
  User(this.id, this.name);

  @override
  String toString() => 'User(id: $id, name: $name)';
}

void main() {
  print(User("1", "Toghrul")); // Prints: User(id: 1, name: Toghrul)
}
