// 1. THE CLASS (Blueprint)
class CoffeeOrder {
  String size;
  bool hasMilk;

  // Constructor (builds the object)
  CoffeeOrder(this.size, this.hasMilk);

  void brew() {
    print('Brewing a $size coffee${hasMilk ? ' with milk' : ''}');
  }
}

void main() {
  // 2. THE OBJECTS (Actual instances in Heap RAM)
  final order1 = CoffeeOrder('Large', true);
  final order2 = CoffeeOrder('Small', false);

  order1.brew(); // Brewing a Large coffee with milk
  order2.brew(); // Brewing a Small coffee
}
