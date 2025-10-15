enum Skill { FLUTTER, DART, OTHER }

const Map<Skill,double> skillBonus = {
  Skill.DART : 2000,
  Skill.FLUTTER : 2500,
  Skill.OTHER :1000
};

class Address{
  final String _street;
  final String _city;
  final String _zipCode;

  String get street => _street;
  String get city => _city;
  String get zipCode => _zipCode;

  Address(this._street,this._city,this._zipCode);

  @override
  toString(){
    return ('Street : ${_street} , City :${_city} , Zipcode : ${_zipCode}');
  }
}

class Employee {
  final String _name;
  final double _baseSalary;
  final List<Skill> _skills;
  final int _yearOfExperience;
  final Address _address;

  Employee.mobileDeveloper(this._name,this._address,this._yearOfExperience) :
    _skills = [Skill.FLUTTER,Skill.DART],
    _baseSalary = 4000 
    ;
  
  String get name => _name;
  double get baseSalary => _baseSalary;
  List<Skill> get skills => _skills;
  int get yearOfExperience => _yearOfExperience;
  Address get address => _address;

  double CoputeSalary(){
    double total = baseSalary + (yearOfExperience * 500);
    
    for(var skill in _skills){
      if(skillBonus.containsKey(skill)){
        total += skillBonus[skill]!;
      }

    }
    return total;

  }


  Employee(this._name, this._baseSalary,this._skills,this._yearOfExperience,this._address);

  void printDetails() {
    print('Employee: $_name, Base Salary: \$${_baseSalary}\nSkill:');
    for(var skill in skills){
      print('${skill.name} : \$${skillBonus[skill]}');
    }
    print('Year of Experience : $yearOfExperience');
    print('Total Salary : \$${CoputeSalary()}');
    print(_address.toString());

  }
}

void main() {
  var emp1 = Employee('Sokea', 40000,[Skill.DART,Skill.FLUTTER],1,Address('pp','22','32'));
  emp1.printDetails();
  print('---------');
  var emp2 = Employee.mobileDeveloper('Lyming',Address('02','Phnom Penh','20303'),1);
  emp2.printDetails();
}