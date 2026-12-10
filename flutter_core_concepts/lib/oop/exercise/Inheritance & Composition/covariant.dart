class Food {}

class Bone extends Food {}

class Grass extends Food {}

class Animal {
  // 'covariant' tells Dart: subclasses are allowed to tighten 'Food'
  // to a more specific subtype (like Bone or Grass)
  void eat(covariant Food food) {
    print('Animal eats generic food');
  }
}

class Dog extends Animal {
  @override
  // Allowed because of 'covariant'—Dog narrows Food down to Bone
  void eat(Bone food) {
    print('Crunch crunch!');
  }
}

void main() {
  Dog dog = Dog();
  dog.eat(Bone()); // ✅ Works: prints "Crunch crunch!"

  // --- THE RUNTIME TRADE-OFF ---
  // Polymorphism: treating a Dog through an Animal variable
  Animal animal = Dog();

  animal.eat(Bone()); // ✅ Works at runtime: prints "Crunch crunch!"

  // Compiles because Animal.eat accepts any Food,
  // BUT throws a TypeError at runtime because Dog.eat requires a Bone!
  try {
    animal.eat(Grass());
  } on TypeError catch (e) {
    print('Runtime TypeError caught: $e');
  }
}
