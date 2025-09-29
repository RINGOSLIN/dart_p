void main(){
 // classes
     print('${Car().getAvailability()} is available');
 
}
class Car {
    //variables
    String licenseNum = 'XWE4545';
    String brand = 'Toyota';
    String model = 'Corolla';
    int year = 2020;
    String color = 'Red';
    bool isAvailable = true;

    // method
    void updateAvailability(){
        print("Is available");
    }

    String getAvailability(){
        return isAvailable ? 'Car is available' : 'Car is not available';
    }
}