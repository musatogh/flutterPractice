sealed class TransactionResult {}

class TransactionSuccess extends TransactionResult {
  final double amount;
  final double newBalance;

  TransactionSuccess({required this.amount, required this.newBalance});
}

class InsufficientFunds extends TransactionResult {
  final double requestedAmount;
  final double currentBalance;

  InsufficientFunds({
    required this.requestedAmount,
    required this.currentBalance,
  });
}

class TransactionRejected extends TransactionResult {
  final double transactAmount;
  final double balance;

  TransactionRejected({required this.transactAmount, required this.balance});
}

String checkTransaction(TransactionResult t) {
  return switch (t) {
    TransactionResult() => "Yes",
    InsufficientFunds() => "no",
    TransactionRejected() => "yesnt",
  };
}
