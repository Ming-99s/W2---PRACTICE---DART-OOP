import 'dart:io';
enum OrderStatus {delivered,pickedUp}


class Address{
  String? _street;
  String? _city;

  Address([this._street,this._city]);


}

Address getUserAddress() {
  stdout.write('Enter street: ');
  String? street = stdin.readLineSync();

  stdout.write('Enter city: ');
  String? city = stdin.readLineSync();

  return Address(street, city);
}

class Account{
  static int _nextID = 0;
  final int _iD;
  final String _userName;
  final Address? _address;
  List<Order> _order = [];

  Account(this._userName,[this._address]) : 
  _iD = ++_nextID ;

  void addOrder(Order order){
    _order.add(order);
  }

  void showOrders(){
    if(_order.isEmpty){
      print('Not orders yet.');
    }else{
      for(Order order in _order){
        order.displayOrder();
        print('---------------');
      }
    }
  }



}

class Order{
  static int _nextID = 0;
  final DateTime _orderedDate;
  final int _iD;
  final List<Product> _items;
  double total = 0;
  OrderStatus _status;

  Order(this._items,this._status) :
  _iD = ++_nextID,
   _orderedDate = DateTime.now(){
  for(int i=0;i<this._items.length ; i++){
    total += _items[i]._price * _items[i]._quantity;
  }
  }  

  void displayOrder(){
    print('Order ID : $_iD ');
    print('Order status : ${_status.name}');
    print('Order Date : $_orderedDate');
    for(Product product in _items){
      product.displayProduct(); 
    }
    print('total spent : $total' );
  }
  

}

class Product{
  static int _nextID = 0;
  final int _iD;
  final String _name;
  final double _price;
  final int _quantity;
  final double _total;

  Product(this._name,this._price,this._quantity) :
  _iD = ++_nextID, _total = _quantity * _price;

  void displayProduct(){
     print('Product Name : ${_name}');
      print('Product ID : ${_iD}');
      print('Product Price : \$${_price}');
      print('Product Quantity : ${_quantity}');
      print('total : ${_total}');

  }



}




void main(){
  OrderStatus status = OrderStatus.delivered;


  print('++============Welcome to our store==============++');
  stdout.write('Enter your username : ');
  String name = stdin.readLineSync() ?? 'guest';

  stdout.write('Do want to add your Address to order?');
  String? choice = stdin.readLineSync();

  Address? address;
  if (choice?.toLowerCase() == 'y') {
    address = getUserAddress();
  }

  Account account = Account(name, address);


  while (true) {
    print('\n=== Menu ===');
    print('1. See your orders');
    print('2. Add an order');
    print('3. Exit');
    
    stdout.write('Choose an option: ');
    String? input = stdin.readLineSync();

    switch (input) {
      case '1':
        account.showOrders();
        break;
      case '2':
        if(account._address == null){
          print('must add address first!');
          address = getUserAddress();
          account = Account(name, address);

        }

        List<Product> products = [];

          stdout.write('Enter product name: ');
          String? pname = stdin.readLineSync();

          stdout.write('Enter price: ');
          double price = double.parse(stdin.readLineSync() ?? '0');

          stdout.write('Enter quantity: ');
          int qty = int.parse(stdin.readLineSync() ?? '1');

          stdout.write('Do you want Pickup or Delivered? [P/D]: ');
          String? input = stdin.readLineSync();

            if (input?.toUpperCase() == 'P') {
              status = OrderStatus.pickedUp;
            } else if (input?.toUpperCase() == 'D') {
              status = OrderStatus.delivered;
            } else {
              print('Invalid choice, defaulting to Delivered.');
              status = OrderStatus.delivered;
            }

          products.add(Product(pname ?? 'Unknown', price, qty));
          
        

        if (products.isNotEmpty) {
          Order order = Order(products,status);
          account.addOrder(order);
          print('Order added successfully!');
          break;
        } else {
          print('No products added, order canceled.');
        }
      case '3':
        print('Good bye!');
        break;

    }
  }





}