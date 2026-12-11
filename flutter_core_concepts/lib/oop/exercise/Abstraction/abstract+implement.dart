// 1. The Blueprint (Treated purely as a checklist when using 'implements')
abstract class Animal {
  void walk();
  void eat();
  void makeSound();
}

// 2. Classes using 'implements' (Must write ALL methods from scratch)
class Dog implements Animal {
  @override
  void walk() => print("Dog running on 4 legs...");

  @override
  void eat() => print("Dog eating kibble...");

  @override
  void makeSound() => print("Bark!");
}

class RobotDog implements Animal {
  @override
  void walk() => print("Robot rolling on wheels...");

  @override
  void eat() => print("Robot charging battery...");

  @override
  void makeSound() => print("Beep Bark!");
}

// 3. Using them in your app
void main() {
  // Both still share the 'Animal' type!
  List<Animal> shelter = [Dog(), RobotDog()];

  for (var pet in shelter) {
    pet.walk();
    pet.eat();
    pet.makeSound();
    print("---");
  }
}
