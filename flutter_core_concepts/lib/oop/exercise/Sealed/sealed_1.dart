// Everything MUST live in the same file:
sealed class Animal {}

class Dog extends Animal {}

class Cat extends Animal {}

class Bird extends Animal {}

// Dart knows ONLY Dog, Cat, and Bird exist:
String describe(Animal pet) {
  return switch (pet) {
    Dog() => "Runs on 4 legs",
    Cat() => "Sleeps all day",
    Bird() => "Flies in the sky", // Delete this line -> COMPILE ERROR!
  };
}

void main() {
  Animal myDog = Dog();
  Animal myCat = Cat();
  Animal myBird = Bird();

  print("Dog: ${describe(myDog)}");
  print("Cat: ${describe(myCat)}");
  print("Bird: ${describe(myBird)}");
}
