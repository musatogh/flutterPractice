// FILE 2: checkout_screen.dart
import 'shopping_cart.dart';

void main() {
  final cart = ShoppingCart();
  cart.addItem('Helmet Visor', 120.0);

  print(cart.items); // ✅ ['Helmet Visor']
  print(cart.totalPrice); // ✅ 120.0

  // If someone tries to bypass addItem() and add directly to the list:
  cart.items.add('Free Jacket'); // 💥 THROWS UnsupportedError at runtime!
  // Prevents getting a 'Free Jacket' with totalPrice still 120.0!

  // cart.addItem('Free Jacket', 130.0);

  // print(cart.items);
  // print(cart.totalPrice);
}
