class BankAccount {
    // TODO
    final int _holderID;
    final String _holderName;
    double _amountbalance;
    final DateTime _createdAt;

    BankAccount(this._holderID,this._holderName): _createdAt = DateTime.now(), _amountbalance = 0;


    double get balance=> _amountbalance;
    DateTime get createdAt => _createdAt;
    

    double withdraw(double amount){

      (amount <= _amountbalance)? {_amountbalance -= amount}: throw Exception('Your balance is not enough');
      return _amountbalance;
    }

    double credit(double amount){
      return _amountbalance += amount;
    }

}

class Bank {
    // TODO
    final String _name;
    Map<int,BankAccount> _bankAccount = {};

    Bank({required String name}) : _name = name;

    BankAccount createAccount(int iD,String holderName){
      if(_bankAccount.containsKey(iD)){
        throw Exception('ID already exist!');
      }
      else{
        BankAccount newAcc = BankAccount(iD,holderName);
        _bankAccount[iD] = newAcc;
        return newAcc;
      }

    }




}
 
void main() {

  Bank myBank = Bank(name: "CADT Bank");
  BankAccount ronanAccount = myBank.createAccount(100, 'Ronan');
  
  print(ronanAccount.createdAt); // test my create date

  print(ronanAccount.balance); // Balance: $0
  ronanAccount.credit(100);
  print(ronanAccount.balance); // Balance: $100
  ronanAccount.withdraw(50);
  print(ronanAccount.balance); // Balance: $50

  try {
    ronanAccount.withdraw(75); // This will throw an exception
  } catch (e) {
    print(e); // Output: Insufficient balance for withdrawal!
  }

  try {
    myBank.createAccount(100, 'Honlgy'); // This will throw an exception
  } catch (e) {
    print(e); // Output: Account with ID 100 already exists!
  }
}
