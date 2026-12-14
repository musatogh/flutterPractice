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
  final String reason;

  TransactionRejected({required this.reason});
}

String checkTransaction(TransactionResult t) {
  return switch (t) {
    TransactionSuccess(:var amount, :var newBalance) =>
      "Success: \$${amount.toStringAsFixed(2)} | New balance: \$${newBalance.toStringAsFixed(2)}",
    InsufficientFunds(:var requestedAmount, :var currentBalance) =>
      "Insufficient funds: tried \$${requestedAmount.toStringAsFixed(2)}, available \$${currentBalance.toStringAsFixed(2)}",
    TransactionRejected(:var reason) => "Rejected: $reason",
  };
}
