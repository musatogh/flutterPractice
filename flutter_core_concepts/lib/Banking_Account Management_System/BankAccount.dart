import 'TransactionResult.dart'; // Make sure this matches your exact filename in VS Code

abstract class BankAccount {
  final String id;
  final String owner;
  double _balance =
      0.0; // Initialized to 0.0 so Dart allows assigning inside { ... }

  double get balance => _balance;

  BankAccount({
    required this.id,
    required this.owner,
    required double balance,
  }) {
    if (balance < 0) {
      _balance = 0.0;
      print("Balance cannot be negative. Initialized to 0.0.");
    } else {
      _balance = balance;
    }
  } // <-- Added the missing closing brace for the constructor

  void deposit(double amount) {
    if (amount <= 0) {
      print("Cant deposit negative amount");
      return;
    }
    _balance += amount;
    print("Amount of \$$amount deposited");
  }

  void withdraw(double amount) {
    if (amount <= 0) {
      print("Withdrawal amount must be positive.");
      return;
    }
    if (_balance < amount) {
      print("Insufficient funds.");
      return;
    }
    _balance -= amount;
    print("Amount of \$$amount withdrawn from account $id.");
  }

  String getAccountInfo() {
    return "ID: $id | Owner: $owner | Balance: \$${_balance.toStringAsFixed(2)}";
  }
}

class SavingsAccount extends BankAccount {
  double interestRate;

  SavingsAccount({
    required super.id,
    required super.owner,
    required super.balance,
    this.interestRate = 0.05,
  });

  void addInterest() {
    double interest = balance * interestRate;
    deposit(interest);
  }
}

class CheckingAccount extends BankAccount {
  double withdrawalLimit;

  CheckingAccount({
    required super.id,
    required super.owner,
    required super.balance,
    this.withdrawalLimit = 100,
  });

  @override
  void withdraw(double amount) {
    if (amount > withdrawalLimit) {
      print("Cannot withdraw more than \$$withdrawalLimit.");
      return;
    }
    super.withdraw(amount);
  }
}

class BusinessAccount extends BankAccount {
  double transactionFee;

  BusinessAccount({
    required super.id,
    required super.owner,
    required super.balance,
    this.transactionFee = 0.01,
  });

  @override
  void withdraw(double amount) {
    double totalAmount = amount + (amount * transactionFee);
    super.withdraw(totalAmount);
  }
}
