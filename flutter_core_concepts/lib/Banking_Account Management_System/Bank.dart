import 'BankAccount.dart';

class Bank {
  final List<BankAccount> _accounts = [];

  void registerAccount(BankAccount account) {
    for (var existing in _accounts) {
      if (existing.id == account.id) {
        print("Account with ID ${account.id} is already registered.");
        return;
      }
    }
    _accounts.add(account);
    print(
      "Registered account ${account.runtimeType} ${account.id} for ${account.owner}.",
    );
  }

  void findAccountById(String id) {
    for (var account in _accounts) {
      if (account.id == id) {
        print("Account found: ${account.getAccountInfo()}");
        return;
      }
    }
    print("Account with ID $id not found.");
  }

  void displayAllAccounts() {
    if (_accounts.isEmpty) {
      print("No accounts registered.");
      return;
    }
    print("\n--- Registered Accounts (${BankAccount.bankName}) ---");
    for (final account in _accounts) {
      print(account.getAccountInfo());
    }
  }

  void displayBankStats() {
    print("\n--- ${BankAccount.bankName} Overall Statistics ---");
    print("Total Accounts: ${BankAccount.totalAccounts}");
    print(
      "Total Money in Bank: \$${BankAccount.totalMoney.toStringAsFixed(2)}",
    );
  }
}
