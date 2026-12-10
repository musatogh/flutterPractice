// 1. PARENT CLASS (Normal concrete class)
class Order {
  final String item;
  final double basePrice;

  Order(this.item, this.basePrice);

  double calculateTotal() {
    return basePrice + 5.0; // Standard $5 delivery fee
  }

  void printReceipt() {
    print('Order: $item | Total: \$${calculateTotal()}');
  }
}

// 2. CHILD CLASS (Inherits everything from Order)
class ExpressOrder extends Order {
  final double priorityFee;

  // 'super.item, super.basePrice' sends those 2 values up to Order's constructor
  ExpressOrder(super.item, super.basePrice, this.priorityFee);

  // @override replaces Order's calculateTotal() with ExpressOrder's version
  @override
  double calculateTotal() {
    // Calls parent's calculateTotal() first, then adds priorityFee
    return super.calculateTotal() + priorityFee;
  }
}

void main() {
  final normal = Order('Burger', 12.0);
  normal.printReceipt();
  // Output: Order: Burger | Total: $17.0

  final fast = ExpressOrder('Pizza', 20.0, 4.0);
  fast.printReceipt(); // Inherited from Order, but calls ExpressOrder's calculateTotal()!
  // Output: Order: Pizza | Total: $29.0
}
