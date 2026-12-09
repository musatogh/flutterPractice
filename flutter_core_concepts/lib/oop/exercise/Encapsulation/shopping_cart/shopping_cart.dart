// FILE 1: shopping_cart.dart
class ShoppingCart {
  // Private list storing item names
  final List<String> _items = [];

  // Private total price kept in sync with _items
  double _totalPrice = 0.0;

  // 1. SAFE LIST GETTER:
  // Wraps '_items' in List.unmodifiable() so outside files can read/loop over it,
  // but CANNOT call .add(), .remove(), or .clear() on it!
  List<String> get items => List.unmodifiable(_items);

  // 2. READ-ONLY TOTAL GETTER:
  double get totalPrice => _totalPrice;

  // 3. COMPUTED GETTER:
  int get itemCount => _items.length;

  // 4. CONTROLLED MUTATION:
  // Both '_items' and '_totalPrice' update together atomically.
  void addItem(String itemName, double price) {
    if (price < 0) return;
    _items.add(itemName);
    _totalPrice += price;
  }

  void clearCart() {
    _items.clear();
    _totalPrice = 0.0;
  }
}
