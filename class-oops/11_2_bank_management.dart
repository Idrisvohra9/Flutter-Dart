import 'dart:io';

class BankAccount {
  double bankBalance = 0.0;
  int usrID;
  // A list to store a log of all transactions.
  List<String> transactions = [];

  BankAccount(this.bankBalance, this.usrID) {
    // Record the account creation as the first transaction.
    transactions.add(
        'Account created with initial balance: $bankBalance on ${DateTime.now()}');
  }

  // withdraw function
  double? withDraw(int? userId, double amount) {
    if (userId != null && userId == usrID) {
      if (bankBalance < amount) {
        stdout.write(
          'Insufficient Bank Balance. Your current balance is $bankBalance',
        );
        return null;
      } else if (amount <= 0) {
        stdout.write('Amount should be more than zero.');
        return null;
      } else if (amount > 100000) {
        stdout.write('Max amount exceeded.');
        return null;
      } else {
        bankBalance = bankBalance - amount;
        // Record the transaction.
        transactions.add(
            'Withdrawn: $amount | New Balance: $bankBalance on ${DateTime.now()}');
        return bankBalance;
      }
    } else {
      stdout.write('Incorrect user id.');
      return null;
    }
  }

  // deposit function
  double? deposit(int? userId, double amount) {
    if (userId != null && userId == usrID) {
      if (amount <= 0) {
        stdout.write('Amount should be more than zero.');
        return null;
      } else if (amount > 200000) {
        stdout.write('Amount deposit limit exceed.');
        return null; // Return null on failure
      } else {
        bankBalance = bankBalance + amount;
        // Record the transaction.
        transactions.add(
            'Deposited: $amount | New Balance: $bankBalance on ${DateTime.now()}');
        return bankBalance;
      }
    } else {
      stdout.write('Incorrect user id.');
      return null;
    }
  }

  // checkBalance function
  double? checkBalance(int? userID) {
    if (userID != null && userID == usrID) {
      return bankBalance;
    } else {
      stdout.write("User doesn't exist.");
      return null;
    }
  }

  // A new method to display transaction history for this account.
  void showHistory() {
    print('\n--- Transaction History for User ID: $usrID ---');
    if (transactions.isEmpty) {
      print('No transactions found.');
    } else {
      for (var transaction in transactions) {
        print('- $transaction');
      }
    }
    print('-------------------------------------------');
  }
}

void main() {
  // Use a Map to store multiple bank accounts with the user ID as the key.
  Map<int, BankAccount> accounts = {};
  bool running = true;

  do {
    print('\n=============== Bank Menu ==============');
    print('1. Create user account.');
    print('2. Check Balance.');
    print('3. Deposit Money.');
    print('4. Withdraw Money.');
    print('5. Transfer Money.');
    print('6. Show Transaction History.'); // New Feature
    print('7. Exit.');

    print('Choose one of the Options from the menu.');
    var line = stdin.readLineSync();
    if (line == null) {
      print("Invalid input. Please try again.");
      continue;
    }
    int? input = int.tryParse(line);

    if (input == null) {
      print("Invalid input. Please enter a number.");
      continue;
    }

    switch (input) {
      case 1:
        print('Enter a new User ID.');
        int uID = int.parse(stdin.readLineSync()!);

        if (accounts.containsKey(uID)) {
          print('Account with this User ID already exists!');
        } else {
          print('Enter initial Amount.');
          double initAmount = double.parse(stdin.readLineSync()!);
          if (initAmount <= 0) {
            stdout.write('Amount should be greater than Zero.');
          } else {
            accounts[uID] = BankAccount(initAmount, uID);
            print(
                'Your account created successfully, Your user ID is $uID and Your current balance is $initAmount.');
          }
        }
        break;
      case 2:
        print('Enter User ID.');
        int uID = int.parse(stdin.readLineSync()!);
        BankAccount? account = accounts[uID];

        if (account == null) {
          print("Account with User ID $uID doesn't exist.");
        } else {
          var balance = account.checkBalance(uID);
          if (balance != null) {
            stdout.write('Your current Balance: $balance');
          }
        }
        break;
      case 3:
        print('Enter User ID.');
        int uID = int.parse(stdin.readLineSync()!);
        BankAccount? account = accounts[uID];

        if (account == null) {
          print("Account with User ID $uID doesn't exist.");
        } else {
          print('Enter Amount to Deposit:');
          double amount = double.parse(stdin.readLineSync()!);
          double? newBalance = account.deposit(uID, amount);

          if (newBalance != null) {
            stdout.write(
                "Amount deposited successfully. Your new balance is $newBalance");
          }
        }
        break;
      case 4:
        print('Enter User ID.');
        int uID = int.parse(stdin.readLineSync()!);
        BankAccount? account = accounts[uID];

        if (account == null) {
          print("Account with User ID $uID doesn't exist.");
        } else {
          print('Enter Amount to Withdraw:');
          double amount = double.parse(stdin.readLineSync()!);
          double? newBalance = account.withDraw(uID, amount);

          if (newBalance != null) {
            stdout.write(
                "Amount withdrawn successfully. Your new balance is $newBalance");
          }
        }
        break;

      case 5:
        print('Enter Your User ID (Sender):');
        int senderID = int.parse(stdin.readLineSync()!);
        BankAccount? senderAccount = accounts[senderID];

        if (senderAccount == null) {
          print("Sender account with User ID $senderID doesn't exist.");
          break;
        }

        print('Enter Recipient\'s User ID:');
        int recipientID = int.parse(stdin.readLineSync()!);
        BankAccount? recipientAccount = accounts[recipientID];

        if (recipientAccount == null) {
          print("Recipient account with User ID $recipientID doesn't exist.");
          break;
        }

        if (senderID == recipientID) {
          print("Sender and recipient cannot be the same.");
          break;
        }

        print('Enter Amount to Transfer:');
        double amount = double.parse(stdin.readLineSync()!);

        double? senderNewBalance = senderAccount.withDraw(senderID, amount);

        if (senderNewBalance != null) {
          // Log the transfer out on the sender's account
          senderAccount.transactions.add(
              'Transferred $amount to User ID $recipientID on ${DateTime.now()}');

          recipientAccount.deposit(recipientID, amount);
          // Log the transfer in on the recipient's account
          recipientAccount.transactions.add(
              'Received $amount from User ID $senderID on ${DateTime.now()}');

          print(
              'Transfer successful! Your new balance is: $senderNewBalance');
        } else {
          print('Transfer failed. Please check the details and try again.');
        }
        break;

      case 6: // New Feature: Show Transaction History
        print('Enter User ID to see transaction history:');
        int uID = int.parse(stdin.readLineSync()!);
        BankAccount? account = accounts[uID];

        if (account == null) {
          print("Account with User ID $uID doesn't exist.");
        } else {
          account.showHistory();
        }
        break;

      case 7:
        running = false;
        print("Exiting Bank Application. Goodbye!");
        break;

      default:
        print("Invalid option. Please choose a number from the menu.");
        break;
    }
  } while (running);
}
