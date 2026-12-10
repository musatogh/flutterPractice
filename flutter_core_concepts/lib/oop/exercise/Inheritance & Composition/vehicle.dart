// PARENT CLASS (Superclass)
class Vehicle {
  final String brand;
  int speed = 0;

  Vehicle(this.brand);

  void accelerate() {
    speed += 10;
    print('$brand moving at $speed km/h');
  }
}

// CHILD CLASS (Subclass)
class ElectricCar extends Vehicle {
  final int batteryLevel;

  // 'super.brand' passes brand straight up to Vehicle's constructor!
  ElectricCar(super.brand, this.batteryLevel);

  void charge() {
    print('$brand charging... Battery at $batteryLevel%');
  }
}

void main() {
  final tesla = ElectricCar('Tesla', 85);
  tesla.accelerate(); // Inherited from Vehicle -> "Tesla moving at 10 km/h"
  tesla
      .charge(); // Defined on ElectricCar -> "Tesla charging... Battery at 85%"
}
