class User {
  final String id;
  final String name;

  User(this.id, this.name);

  @override
  bool operator ==(Object other) {
    // 1. Check if identical memory reference
    if (identical(this, other)) return true;

    // 2. Check type and compare fields
    return other is User && other.id == id && other.name == name;
  }

  @override
  int get hashCode => Object.hash(id, name); // Combines fields into one hash
}

void main() {
  var u1 = User("1", "Toghrul");
  var u2 = User("1", "Toghrul");

  print(u1 == u2); // TRUE! Same values.
  print({u1, u2}.length); // 1 (Set properly removes the duplicate)
}
