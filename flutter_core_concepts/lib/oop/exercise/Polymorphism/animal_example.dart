abstract class Animal {
  void speak();
}

class Dog extends Animal {
  @override
  void speak() => print("Dog: Woof!");
}

class Cat extends Animal {
  @override
  void speak() => print("Cat: Meow!");
}

class Cow extends Animal {
  @override
  void speak() => print("Cow: Moo!");
}

// One function handles ALL animals without knowing which one it is
void makeAnimalSpeak(Animal pet) {
  pet.speak();
}

void main() {
  List<Animal> zoo = [Dog(), Cat(), Cow()];

  for (var animal in zoo) {
    makeAnimalSpeak(animal);
  }
}
