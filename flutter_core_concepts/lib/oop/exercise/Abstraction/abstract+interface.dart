abstract interface class Animal {
  void walk();
  void makeSound();
}

class Dog implements Animal {
  @override
  void walk() => print("Dog running on 4 legs...");

  @override
  void makeSound() => print("Bark!");
}

class Cat implements Animal {
  @override
  void walk() => print("Cat sneaking quietly...");

  @override
  void makeSound() => print("Meow!");
}

void main() {
  // var a = Animal(); // ERROR: Cannot instantiate an abstract class
  // class Bird extends Animal {} // ERROR: Cannot 'extends' an interface

  List<Animal> pets = [Dog(), Cat()];

  for (var pet in pets) {
    pet.walk();
    pet.makeSound();
    print("---");
  }
}
