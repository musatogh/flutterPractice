abstract interface class PaymentMethod {
  void pay(double amount);
}

class CreditCard implements PaymentMethod {
  final String cardNumber;
  CreditCard(this.cardNumber);

  @override
  void pay(double amount) => print("Paid \$$amount using Card $cardNumber");
}

class ApplePay implements PaymentMethod {
  @override
  void pay(double amount) => print("Paid \$$amount via FaceID Apple Pay");
}

class CryptoWallet implements PaymentMethod {
  @override
  void pay(double amount) => print("Transferred \$$amount in USDT");
}

// Checkout logic NEVER changes when you add new payment methods later
class CheckoutService {
  void processOrder(double total, PaymentMethod method) {
    print("Starting checkout...");
    method.pay(total); // Polymorphism in action!
    print("Order complete!\n");
  }
}

void main() {
  var checkout = CheckoutService();

  checkout.processOrder(25.0, CreditCard("**** 4242"));
  checkout.processOrder(50.0, ApplePay());
  checkout.processOrder(99.9, CryptoWallet());
}
