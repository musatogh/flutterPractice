// FILE 2: main.dart
import 'wallet.dart';

void main() {
  final myWallet = Wallet(50.0);

  print(myWallet.balance); // ✅ 50.0 (Calls getter)
  print(myWallet.canAffordCoffee); // ✅ true (Calls computed getter)

  // myWallet._balance = 999999;   // ❌ COMPILE ERROR: '_balance' isn't defined for 'Wallet'
  // myWallet.balance = 999999;    // ❌ COMPILE ERROR: There isn't a setter named 'balance'

  myWallet.withdraw(100.0); // ❌ Prints error, balance stays 50.0
  myWallet.deposit(25.0); // ✅ Balance safely becomes 75.0

  myWallet.withdraw(50.0);
}
