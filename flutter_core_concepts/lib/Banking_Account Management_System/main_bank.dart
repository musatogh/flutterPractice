import 'BankAccount.dart';
import 'Bank.dart';
import 'TransactionResult.dart';

void main() {
  // 1. Create a bank
  var bank = Bank();

  // 2. Create two SavingsAccount instances
  var savings1 = SavingsAccount(
    id: BankAccount.generateAccountId(),
    owner: "Alice",
    balance: 1000.0,
    interestRate: 0.05,
  );

  var savings2 = SavingsAccount(
    id: BankAccount.generateAccountId(),
    owner: "Bob",
    balance: 500.0,
    interestRate: 0.03,
  );

  // 3. Create one CheckingAccount
  var checking = CheckingAccount(
    id: BankAccount.generateAccountId(),
    owner: "Charlie",
    balance: 300.0,
    withdrawalLimit: 150.0,
  );

  // 4. Create one BusinessAccount
  var business = BusinessAccount(
    id: BankAccount.generateAccountId(),
    owner: "TechCorp",
    balance: 2000.0,
    transactionFee: 0.02,
  );

  // Register all accounts in the bank
  bank.registerAccount(savings1);
  bank.registerAccount(savings2);
  bank.registerAccount(checking);
  bank.registerAccount(business);

  // 5. Deposit different amounts into each account (and process via switch)
  print("\n--- Deposits ---");
  print(checkTransaction(savings1.deposit(250.0)));
  print(checkTransaction(savings2.deposit(100.0)));
  print(checkTransaction(checking.deposit(200.0)));
  print(checkTransaction(business.deposit(500.0)));
  print(checkTransaction(checking.deposit(-50.0))); // Tests TransactionRejected

  // 6. Attempt withdrawals from every account type (and process via switch)
  print("\n--- Withdrawals ---");
  print(checkTransaction(savings1.withdraw(200.0))); // TransactionSuccess
  print(checkTransaction(savings2.withdraw(900.0))); // InsufficientFunds
  print(
    checkTransaction(checking.withdraw(180.0)),
  ); // TransactionRejected (exceeds 150 limit)
  print(checkTransaction(checking.withdraw(100.0))); // TransactionSuccess
  print(
    checkTransaction(business.withdraw(500.0)),
  ); // TransactionSuccess (deducts 500 + 2% fee)

  // 7. Add interest to savings accounts
  print("\n--- Interest Payments ---");
  print(checkTransaction(savings1.addInterest()));
  print(checkTransaction(savings2.addInterest()));

  // Test finding an account by ID (using your void findAccountById method)
  print("\n--- Lookup Test ---");
  bank.findAccountById(checking.id);
  bank.findAccountById("ACC-999");

  // 8. Display information about all accounts
  bank.displayAllAccounts();

  // 9. Display the bank's statistics
  bank.displayBankStats();
}
