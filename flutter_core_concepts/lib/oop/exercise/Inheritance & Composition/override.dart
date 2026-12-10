class Vehicle {
  void honk() => print('Beep beep!');
}

class Truck extends Vehicle {
  @override
  void honk() {
    super.honk(); // Runs Vehicle's honk() first
    print('HONK HOOOOONK!'); // Then runs Truck's custom code
  }
}

void main() {
  var car = Vehicle();
  car.honk(); // Output: Beep beep!

  print('---');

  var semi = Truck();
  semi.honk(); // Output: Beep beep! \n HONK HOOOOONK!
}
