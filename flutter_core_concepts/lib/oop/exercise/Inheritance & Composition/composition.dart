class Address {
  final String city;
  final String country;

  Address(this.city, this.country);
}

class Wallet {
  double balance;
  Wallet(this.balance);

  void spend(double amount) {
    if (amount <= balance) balance -= amount;
  }
}

// COMPOSITION: UserProfile HAS-A Address and HAS-A Wallet
class UserProfile {
  final String name;
  final Address address; // Composition
  final Wallet wallet; // Composition

  UserProfile({
    required this.name,
    required this.address,
    required this.wallet,
  });

  void buyCoffee() {
    wallet.spend(4.50);
    print(
      '$name in ${address.city} bought coffee. Remaining: \$${wallet.balance}',
    );
  }
}

void main() {
  final user = UserProfile(
    name: 'Toghrul',
    address: Address('Petaling Jaya', 'Malaysia'),
    wallet: Wallet(20.0),
  );

  user.buyCoffee();
  // Output: Toghrul in Petaling Jaya bought coffee. Remaining: $15.5
}
