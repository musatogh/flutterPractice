interface class Animal {
  void walk() => print("Generic animal walking...");
  void makeSound() => print("Generic animal noise...");
}

class Dog implements Animal {
  @override
  void walk() => print("Dog running on 4 legs...");

  @override
  void makeSound() => print("Bark!");
}

void main() {
  // WORKS: Can instantiate directly because it is NOT abstract
  var genericAnimal = Animal();
  genericAnimal.walk();
  genericAnimal.makeSound();

  print("---");

  // WORKS: Dog uses 'implements' (still cannot use 'extends Animal')
  var dog = Dog();
  dog.walk();
  dog.makeSound();
}
