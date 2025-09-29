//abstract class
abstract class Vehicle {
  String brand;
  int speed;

  Vehicle (this.brand, this.speed);

  void move();

}
// Mixing for electric vehicles
mixin Electric {
  void chargeBattery() {
    print("Battery is charging...");
  }
}

//Mixin forr fuel powered vehicles
mixin FuelPowered {
  void refuel(){
    print("Vehicle is refueling....");
  }
}

//Car class extends Vehicle _ FuelPowered mixin
class Car extends Vehicle with FuelPowered {
  Car(super.brand, super.speed);

  @override
  void move(){
    print("$brand car is moving at $speed km/h.");
  }

}
//Bike class extends extends Vehicle (no mixins)
class Bike extends Vehicle {
  Bike(super.brand, super.speed);

  @override
  void move(){
    print("$brand bike is pedaling at $speed km/h.");

  }
}
// ElectricScooter class extends Vehicle + Electric mixin
class ElectricScooter extends Vehicle with Electric {
  ElectricScooter(super.brand, super.speed);

  @override
  void move(){
    print("$brand scooter id gliding at $speed km/h.");

  }
}
void main(){
  // Create a list of different vehicles
  List<Vehicle> vehicles = [Car("Honda", 100), Bike("Giant", 35), ElectricScooter("Xiaomi", 45)];

  //Loop through vehicles
  for(var vehicle in vehicles){
    vehicle.move();

    //Check type and call mixin methods
    if (vehicle is Car){
      vehicle.refuel();
    } else if (vehicle is ElectricScooter){

    }
  }
}