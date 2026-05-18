enum Skill { FLUTTER, DART, OTHER }
//Ex1 employee class
class Address {
  final String street;
  final String city;
  final String zipCode;

  Address({required this.street, required this.city, required this.zipCode});

  @override
  String toString() => '$street, $city, $zipCode';
}
//Q1
class Employee {
  final String _name;
  final List<Skill> _skills;
  final Address _address;
  final int _yearsOfExperience;

  Employee({
    required String name,
    required List<Skill> skills,
    required Address address,
    required int yearsOfExperience,
  }) : _name = name,
       _skills = skills,
       _address = address,
       _yearsOfExperience = yearsOfExperience;

  //Q2
  Employee.mobileDeveloper({
    required String name,
    required Address address,
    required int yearsOfExperience,
  }) : _name = name,
       _skills = [Skill.FLUTTER, Skill.DART],
       _address = address,
       _yearsOfExperience = yearsOfExperience;


  Employee.otherDeveloper({
    required String name,
    required Address address,
    required int yearsOfExperience,
  }) : _name = name,
       _skills = [Skill.OTHER],
       _address = address,
       _yearsOfExperience = yearsOfExperience;

  //Q3
  String get name => _name;
  List<Skill> get skills => _skills;
  Address get address => _address;
  int get yearsOfExperience => _yearsOfExperience;

  // Q4
  double computeSalary() {
    const double baseSalary = 40000;
    double salary = baseSalary;

    salary += _yearsOfExperience * 2000;

    for (var skill in _skills) {
      if (skill == Skill.FLUTTER) {
        salary += 5000;
      } else if (skill == Skill.DART) {
        salary += 3000;
      } else {
        salary += 1000;
      }
    }

    return salary;
  }

  @override
  String toString() {
    return 'Employee: $_name | Experience: $_yearsOfExperience yrs | '
        'Skills: $_skills | Address: $_address | Salary: \$${computeSalary()}';
  }
}

//Ex2 

class BankAccount {
  int accountId;
  String accountOwner;
  double money = 0;


  BankAccount(this.accountId, this.accountOwner);


  double balance() {
    return money;
  }


  void credit(double amount) {
    money = money + amount;
  }


  void withdraw(double amount) {
    if (money - amount < 0) {
      throw Exception("Not money");
    }

    money = money - amount;
  }
}

class Bank {
  List<BankAccount> accounts = [];

  
  BankAccount createAccount(int accountId, String accountOwner) {
  
    for (var acc in accounts) {
      if (acc.accountId == accountId) {
        throw Exception("Account ID already exists");
      }
    }

    BankAccount newAccount = BankAccount(accountId, accountOwner);


    accounts.add(newAccount);

    return newAccount;
  }
}

void main() {
  Bank bank = Bank();

  var acc1 = bank.createAccount(1, "virak");

  acc1.credit(100);

  print("Balance: \$${acc1.balance()}");

  acc1.withdraw(50);

  print("Balance now: \$${acc1.balance()}");
}
