class User {
  final String name;
  const User(this.name); // Must be 'const' to allow const instances
}

void main() {
  // Standard (non-const) instances
  var u1 = User("Toghrul");
  var u2 = User("Toghrul");
  print(u1 == u2); // false — Two separate objects in memory.

  // Constant instances with different variable names but identical values
  const c1 = User("Toghrul");
  const c2 = User("Toghrul");
  print(c1 == c2); // true  — Canonicalized to the exact same object in memory!
}
