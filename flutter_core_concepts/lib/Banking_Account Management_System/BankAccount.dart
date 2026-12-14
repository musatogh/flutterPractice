import 'TransactionResult.dart';

abstract class BankAccount {
  static int _idCounter = 0;
  static int totalAccounts = 0;
  static double totalMoney = 0.00;
  static const String bankName = "Dart Bank";
  static String generateAccountId() {
    return "ACC-${++_idCounter}";
  }

  final String id;
  final String owner;
  double _balance = 0.0;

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
      totalMoney += _balance;
    }
    totalAccounts++;
  }
  TransactionResult deposit(double amount) {
    if (amount <= 0) {
      return TransactionRejected(reason: "Cant return negative amount");
    }
    totalMoney += amount;
    _balance += amount;
    return TransactionSuccess(amount: amount, newBalance: _balance);
  }

  TransactionResult withdraw(double amount) {
    if (amount <= 0) {
      return TransactionRejected(reason: "Withdrawal amount must be positive.");
    }
    if (_balance < amount) {
      return InsufficientFunds(
        requestedAmount: amount,
        currentBalance: _balance,
      );
    }
    totalMoney -= amount;
    _balance -= amount;
    return TransactionSuccess(amount: amount, newBalance: _balance);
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
    required this.interestRate,
  });

  // Change 'void' to 'TransactionResult' and add 'return':
  TransactionResult addInterest() {
    double interest = balance * interestRate;
    return deposit(interest);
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
  TransactionResult withdraw(double amount) {
    if (amount > withdrawalLimit) {
      return TransactionRejected(
        reason: "Cannot withdraw more than \$$withdrawalLimit.",
      );
    }
    return super.withdraw(amount);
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
  TransactionResult withdraw(double amount) {
    double totalAmount = amount + (amount * transactionFee);
    return super.withdraw(totalAmount);
  }
}
