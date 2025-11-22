import 'dart:io';

// Transaction class to represent individual bank transactions
class Transaction {
  final String type; // Type of transaction (DEPOSIT, WITHDRAWAL, etc.)
  final double amount; // Amount of money involved in transaction
  final DateTime timestamp; // When the transaction occurred
  final double balanceAfter; // Account balance after this transaction

  // Constructor to create a new transaction record
  Transaction({
    required this.type,
    required this.amount,
    required this.timestamp,
    required this.balanceAfter,
  });

  // Override toString method to format transaction display
  @override
  String toString() {
    // Format date to show only YYYY-MM-DD HH:MM:SS (remove milliseconds)
    String formattedDate = timestamp.toUtc().toString().substring(0, 19);
    return '$formattedDate | $type | ₹ ${amount.toStringAsFixed(2)} | Balance: ₹ ${balanceAfter.toStringAsFixed(2)}';
  }
}

// BankAccount class to manage account operations
class BankAccount {
  // Private fields (underscore makes them private in Dart)
  double _balance; // Current account balance
  final List<Transaction> _transactionHistory; // List to store all transactions
  final String accountHolder; // Name of account owner

  // Class constants for validation limits
  static const double MAX_WITHDRAWAL_AMOUNT =
      10000.00; // Maximum single withdrawal
  static const double MIN_TRANSACTION_AMOUNT =
      0.01; // Minimum transaction amount
  static const double MAX_DEPOSIT_AMOUNT = 50000.00; // Maximum single deposit

  // Constructor to create new bank account
  BankAccount({required this.accountHolder, double initialBalance = 0.0})
    : _balance = initialBalance,
      _transactionHistory = [] {
    // If starting with initial balance, record it as first transaction
    if (initialBalance > 0) {
      _transactionHistory.add(
        Transaction(
          type: 'INITIAL DEPOSIT',
          amount: initialBalance,
          timestamp: DateTime.now().toUtc(),
          balanceAfter: _balance,
        ),
      );
    }
  }

  // Getter method to access balance (read-only access from outside)
  double get balance => _balance;

  // Getter method to access transaction history (unmodifiable copy)
  List<Transaction> get transactionHistory =>
      List.unmodifiable(_transactionHistory);

  // Method to deposit money into account
  bool deposit(double amount) {
    // Validate deposit amount - must be positive
    if (amount <= 0) {
      print('Error: Deposit amount must be positive!');
      return false;
    }

    // Check if amount is at least minimum required
    if (amount < MIN_TRANSACTION_AMOUNT) {
      print(
        'Error: Minimum deposit amount is ₹ ${MIN_TRANSACTION_AMOUNT.toStringAsFixed(2)}',
      );
      return false;
    }

    // Check if amount exceeds maximum allowed deposit
    if (amount > MAX_DEPOSIT_AMOUNT) {
      print(
        'Error: Maximum deposit amount is ₹ ${MAX_DEPOSIT_AMOUNT.toStringAsFixed(2)}',
      );
      return false;
    }

    // Add amount to current balance
    _balance += amount;

    // Create transaction record and add to history
    _transactionHistory.add(
      Transaction(
        type: 'DEPOSIT',
        amount: amount,
        timestamp: DateTime.now().toUtc(),
        balanceAfter: _balance,
      ),
    );

    // Display success message
    print('Successfully deposited ₹ ${amount.toStringAsFixed(2)}');
    print('New balance: ₹ ${_balance.toStringAsFixed(2)}');
    return true; // Return true to indicate successful operation
  }

  // Method to withdraw money from account
  bool withdraw(double amount) {
    // Validate withdrawal amount - must be positive
    if (amount <= 0) {
      print('Error: Withdrawal amount must be positive!');
      return false;
    }

    // Check if amount is at least minimum required
    if (amount < MIN_TRANSACTION_AMOUNT) {
      print(
        'Error: Minimum withdrawal amount is ₹ ${MIN_TRANSACTION_AMOUNT.toStringAsFixed(2)}',
      );
      return false;
    }

    // Check if amount exceeds maximum allowed withdrawal
    if (amount > MAX_WITHDRAWAL_AMOUNT) {
      print(
        'Error: Maximum withdrawal amount is ₹ ${MAX_WITHDRAWAL_AMOUNT.toStringAsFixed(2)}',
      );
      print('Please contact bank for larger withdrawals.');
      return false;
    }

    // Check if sufficient funds available
    if (amount > _balance) {
      print('Error: Insufficient funds!');
      print('Current balance: ₹ ${_balance.toStringAsFixed(2)}');
      print('Requested amount: ₹ ${amount.toStringAsFixed(2)}');
      print('Shortfall: ₹ ${(amount - _balance).toStringAsFixed(2)}');
      return false;
    }

    // Subtract amount from current balance
    _balance -= amount;

    // Create transaction record and add to history
    _transactionHistory.add(
      Transaction(
        type: 'WITHDRAWAL',
        amount: amount,
        timestamp: DateTime.now().toUtc(),
        balanceAfter: _balance,
      ),
    );

    // Display success message
    print('Successfully withdrew ₹ ${amount.toStringAsFixed(2)}');
    print('New balance: ₹ ${_balance.toStringAsFixed(2)}');
    return true; // Return true to indicate successful operation
  }

  // Method to display current account balance
  void displayBalance() {
    print(
      '\nAccount Balance for $accountHolder: ₹ ${_balance.toStringAsFixed(2)}',
    );
  }

  // Method to display complete transaction history
  void displayTransactionHistory() {
    print('\nTransaction History for $accountHolder:');
    print('=' * 80);

    // Check if any transactions exist
    if (_transactionHistory.isEmpty) {
      print('No transactions found.');
      return;
    }

    // Display table headers
    print('DATE & TIME (UTC)    | TYPE        | AMOUNT     | BALANCE AFTER');
    print('-' * 80);

    // Loop through each transaction and display it
    for (var transaction in _transactionHistory) {
      print(transaction);
    }

    // Display summary information
    print('=' * 80);
    print('Total transactions: ${_transactionHistory.length}');
    print(
      'Account limits: Max withdrawal: ₹ ${MAX_WITHDRAWAL_AMOUNT.toStringAsFixed(2)}, Max deposit: ₹ ${MAX_DEPOSIT_AMOUNT.toStringAsFixed(2)}',
    );
  }
}

// Function to display the main menu options
void displayMenu() {
  print('\n=== BANK ACCOUNT MANAGEMENT SYSTEM ===');
  print('1. Check Balance');
  print('2. Deposit Money');
  print('3. Withdraw Money');
  print('4. View Transaction History');
  print('5. Exit');
  print('=======================================');
  stdout.write('Please select an option (1-5): ');
}

// Function to get and validate amount input from user
double? getAmountInput(String operation) {
  stdout.write('Enter amount to $operation: ₹ ');
  String? input = stdin.readLineSync(); // Read user input as string

  // Check if user entered anything
  if (input == null || input.trim().isEmpty) {
    print('Error: Please enter a valid amount!');
    return null; // Return null to indicate invalid input
  }

  try {
    // Try to parse the string input as a double
    double amount = double.parse(input.trim());

    // Additional validation - amount must be positive
    if (amount <= 0) {
      print('Error: Amount must be greater than 0!');
      return null;
    }

    return amount; // Return the valid amount
  } catch (e) {
    // If parsing fails, show error message
    print('Error: Please enter a valid number!');
    return null;
  }
}

// Function to get and validate menu choice from user
int? getMenuChoice() {
  String? input = stdin.readLineSync(); // Read user input

  // Check if user entered anything
  if (input == null || input.trim().isEmpty) {
    return null;
  }

  try {
    // Try to parse the input as integer
    return int.parse(input.trim());
  } catch (e) {
    // If parsing fails, return null
    return null;
  }
}

// Main function - entry point of the program
void main() {
  // Welcome message and get account holder name
  print('Welcome to Dart Bank!');
  stdout.write('Enter account holder name: ');
  String? accountName = stdin.readLineSync();

  // Handle case where no name is entered
  if (accountName == null || accountName.trim().isEmpty) {
    accountName = 'Anonymous User';
  }

  // Ask if user wants to start with initial deposit
  print('\nDo you want to start with an initial deposit? (y/n): ');
  String? initialChoice = stdin.readLineSync();

  double initialBalance = 0.0; // Default to zero balance

  // If user wants initial deposit, get the amount
  if (initialChoice?.toLowerCase() == 'y') {
    double? initial = getAmountInput('deposit initially');
    if (initial != null) {
      // Validate initial deposit against limits
      if (initial > BankAccount.MAX_DEPOSIT_AMOUNT) {
        print(
          'Initial deposit exceeds maximum limit of ₹ ${BankAccount.MAX_DEPOSIT_AMOUNT.toStringAsFixed(2)}',
        );
        print('Setting initial balance to maximum allowed amount.');
        initialBalance = BankAccount.MAX_DEPOSIT_AMOUNT;
      } else {
        initialBalance = initial;
      }
    }
  }

  // Create new bank account instance
  BankAccount account = BankAccount(
    accountHolder: accountName.trim(),
    initialBalance: initialBalance,
  );

  print('\nAccount created successfully for ${account.accountHolder}!');
  print(
    'Transaction limits: Max withdrawal: ₹ ${BankAccount.MAX_WITHDRAWAL_AMOUNT.toStringAsFixed(2)}, Max deposit: ₹ ${BankAccount.MAX_DEPOSIT_AMOUNT.toStringAsFixed(2)}',
  );

  // Variable to control the main program loop
  bool continueApp = false;

  // Main program loop using do-while
  do {
    displayMenu(); // Show menu options
    int? choice = getMenuChoice(); // Get user's menu selection

    // Switch statement to handle different menu options
    switch (choice) {
      case 1:
        // Option 1: Check balance
        account.displayBalance();
        break;

      case 2:
        // Option 2: Deposit money
        double? depositAmount = getAmountInput('deposit');
        if (depositAmount != null) {
          account.deposit(depositAmount);
        }
        break;

      case 3:
        // Option 3: Withdraw money
        double? withdrawAmount = getAmountInput('withdraw');
        if (withdrawAmount != null) {
          account.withdraw(withdrawAmount);
        }
        break;

      case 4:
        // Option 4: View transaction history
        account.displayTransactionHistory();
        break;

      case 5:
        // Option 5: Exit the program
        print('\nThank you for using Dart Bank!');
        print('Final balance: ₹ ${account.balance.toStringAsFixed(2)}');
        print('Total transactions: ${account.transactionHistory.length}');
        print('Goodbye, ${account.accountHolder}!');
        continueApp = false; // Set flag to exit loop
        break;

      default:
        // Handle invalid menu selections
        print('Invalid option! Please select a number between 1-5.');
        continueApp = true; // Continue the loop
        break;
    }

    // If user didn't choose exit, continue the program
    if (choice != 5) {
      continueApp = true;
      print('\nPress Enter to continue...');
      stdin.readLineSync(); // Wait for user to press Enter
    }
  } while (continueApp); // Continue loop while continueApp is true
}
