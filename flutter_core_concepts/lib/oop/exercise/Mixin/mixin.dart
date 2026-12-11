// 1. Parent Classes ("What it IS")
class Animal {
  void breathe() => print("Breathing...");
}

class Vehicle {
  void startEngine() => print("Engine started...");
}

// 2. Mixins ("What it CAN DO" - reusable plugins)
mixin Flyable {
  void fly() => print("Flying high!");
}

mixin Swimmable {
  void swim() => print("Swimming fast!");
}

// 3. Combining Parent + Mixins
class Duck extends Animal with Flyable, Swimmable {
  void quack() => print("Quack!");
}

class Airplane extends Vehicle with Flyable {
  void deployWheels() => print("Landing gear down.");
}

// 4. Running the code
void main() {
  var duck = Duck();
  duck.breathe(); // From Animal (extends)
  duck.fly(); // From Flyable (mixin)
  duck.swim(); // From Swimmable (mixin)
  duck.quack(); // From Duck itself

  print("---");

  var plane = Airplane();
  plane.startEngine(); // From Vehicle (extends)
  plane.fly(); // From Flyable (mixin)
  plane.deployWheels(); // From Airplane itself
}
