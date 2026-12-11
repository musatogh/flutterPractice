class Animal {
  String name = "Unknown";
  void breathe() => print("$name is breathing...");
}

// RESTRICTED: Only an Animal can use this mixin!
mixin Barking on Animal {
  void bark() {
    breathe(); // ALLOWED! Dart knows 'this' is guaranteed to be an Animal
    print("$name says: Woof!");
  }
}

class Dog extends Animal with Barking {
  Dog(String dogName) {
    name = dogName;
  }
}

void main() {
  var myDog = Dog("Buddy");
  myDog.bark();
}
