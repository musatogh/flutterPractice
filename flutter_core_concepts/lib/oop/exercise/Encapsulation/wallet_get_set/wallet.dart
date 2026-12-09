// FILE 1: wallet.dart
class Wallet {
  // 1. PRIVATE FIELD: Starts with '_'.
  // Only code inside 'wallet.dart' can read or change '_balance'.
  double _balance;

  // 2. CONSTRUCTOR: Sets initial balance when Wallet is created.
  // If someone creates Wallet(100), _balance becomes 100.
  Wallet([double initialBalance = 0]) : _balance = initialBalance;

  // 3. PUBLIC GETTER (Read-Only):
  // Outside files can read 'wallet.balance', e.g., print(wallet.balance).
  // Because there is NO 'set balance', outside files CANNOT write 'wallet.balance = 500'.
  double get balance => _balance;

  // 4. COMPUTED GETTER:
  // Doesn't store a variable in RAM; calculates true/false on the fly when accessed.
  bool get canAffordCoffee => _balance >= 15.0;

  // 5. PUBLIC METHODS (Controlled Actions):
  // Instead of letting outside code touch _balance directly, we force them
  // through rules (validation).
  void deposit(double amount) {
    if (amount <= 0) {
      print('Error: Deposit must be positive.');
      return;
    }
    _balance += amount;
  }

  bool withdraw(double amount) {
    if (amount <= 0 || amount > _balance) {
      print('Error: Invalid amount or insufficient funds.');
      return false; // Rejected!
    }
    print('Can withdraw $amount');
    _balance -= amount;
    return true; // Approved!
  }
}
