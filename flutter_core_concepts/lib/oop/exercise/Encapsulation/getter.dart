class ShoppingCart {
  final List<double> _itemPrices = [];

  // 1. Read-only view: callers can read items, but cannot modify the list
  List<double> get items => List.unmodifiable(_itemPrices);

  // 2. Computed property: calculated on the fly
  double get totalPrice => _itemPrices.fold(0, (sum, price) => sum + price);

  void addItem(double price) {
    if (price > 0) _itemPrices.add(price);
  }
}

void main() {
  var cart = ShoppingCart();

  // Add valid items (negative/zero values are safely ignored)
  cart.addItem(19.99);
  cart.addItem(5.50);
  cart.addItem(-10.0); // Ignored

  // Read the unmodifiable list and computed total
  print('Items in cart: ${cart.items}');
  print('Total price: \$${cart.totalPrice.toStringAsFixed(2)}');

  // Demonstrate protection: trying to mutate the getter throws an error
  try {
    cart.items.clear();
  } catch (e) {
    print('Blocked external modification: $e');
  }
}
