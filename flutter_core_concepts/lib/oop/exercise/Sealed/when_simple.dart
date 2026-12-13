sealed class Payment {}

class Cash extends Payment {}

class Card extends Payment {
  final double amount;
  Card(this.amount);
}

class Coupon extends Payment {
  final bool isExpired;
  Coupon(this.isExpired);
}

String checkPayment(Payment p) {
  return switch (p) {
    Cash() => "Accepted: Cash",

    // Matches Card ONLY when amount is over 500
    Card(:final amount) when amount > 500 =>
      "Verify ID for \$$amount card payment",
    Card(:final amount) => "Accepted: \$$amount by Card",

    // Matches Coupon ONLY when isExpired is true
    Coupon(:final isExpired) when isExpired => "Rejected: Coupon expired",
    Coupon() => "Accepted: Valid Coupon",
  };
}

void main() {
  print(checkPayment(Cash()));
  print(checkPayment(Card(800))); // Triggers 'when amount > 500'
  print(checkPayment(Card(50))); // Skips 'when', hits normal Card case
  print(checkPayment(Coupon(true))); // Triggers 'when isExpired'
}
