class BankAccount {
  // Private to this file
  double _balance;

  BankAccount(this._balance);

  // Public getter: allows reading _balance safely from outside
  double get balance => _balance;

  void deposit(double amount) {
    if (amount > 0) _balance += amount;
  }
}

void auditAccount(BankAccount acc) {
  // ALLOWED: same file/library
  print('Audit log - exact balance: \$${acc._balance}');
}

void main() {
  var myAccount = BankAccount(100.0);

  myAccount.deposit(50.0);
  auditAccount(myAccount); // Works! Prints: Audit log - exact balance: $150.0
  print('Public balance check: \$${myAccount.balance}');
}
