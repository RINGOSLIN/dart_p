void main () {
//instruction to execute function for car age
  var car1 = Car("Toyota", "Camry", 1960);
    car1.calcAge();

//instruction to execute function for balance
  var kudirat = BankAccount(230000000.34);
    kudirat.withdraw(2300000000.45);

//instruction to execute function divide with zero
  int numerator = 13;
  int denominator = 0;
try {
    if(denominator != 0){
      var result = divide(numerator, denominator);
      print("$numerator/$denominator = $result");
    }
      } catch (error){
      print("Denomitor can't be 0");
    } finally{
      print("No value left");
}

//instruction to execute function for password length
  var cynthia = User("Cynthia", "12345");
try{
    cynthia.passwordCheck();
    }on Exception catch(e) {
    print(e.toString());
  }
}

class Car{
  String brand;
  String model;
  int year = 1960;

  Car(this.brand, this.model, this.year);
  
  void calcAge() {
  int carAge = 2025 - year;
  print("Car age is $carAge");
}

}

class BankAccount{
  double balance;

  BankAccount(this.balance);

  void addDeposit(double amount) {
    
  }
  
// function to check balance 
  void withdraw(double amount) {
    if(amount > balance){
      print("You don't have sufficient balance");
    }
  }
}

//function to divide two numbers
int divide(int a, int b){

  return a~/b;
}

class User{
  String username;
  String password;
  User(this.username, this.password);

//Function to check password length
  void passwordCheck(){
    int passwordLength = 6;
    if(password.length < passwordLength){
      throw Exception("Password too short");
    }
  
 }
}