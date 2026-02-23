import 'dart:io';

class ATM {
  double balance = 10000;
  final int correctPin = 1234;

  void checkPin() {
    print("Enter your PIN:");
    int pin = int.parse(stdin.readLineSync()!);

    if (pin == correctPin) {
      print("Login Successful");
      showMenu();
    } else {
      print("Wrong PIN");
    }
  }

  void showMenu() {
    while (true) {
      print("1. Check Balance");
      print("2. Deposit");
      print("3. Withdraw");
      print("4. Exit");

      String? choice = stdin.readLineSync();

      if (choice == "1") {
        checkBalance();
      } else if (choice == "2") {
        deposit();
      } else if (choice == "3") {
        withdraw();
      } else if (choice == "4") {
        break;
      } else {
        print("Invalid option");
      }
    }
  }

  void checkBalance() {
    print("Your balance is: ₹$balance");
  }

  void deposit() {
    print("Enter amount:");
    double amount = double.parse(stdin.readLineSync()!);
    balance += amount;
  }

  void withdraw() {
    print("Enter amount:");
    double amount = double.parse(stdin.readLineSync()!);

    if (amount <= balance) {
      balance -= amount;
    } else {
      print("Insufficient balance");
    }
  }
}

void main() {
  ATM atm = ATM();
  atm.checkPin();
}
