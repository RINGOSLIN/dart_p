//void printName(String name){
  //print("Hello, $name!");
//}

void main(){
  checkBp(120);
}

void add(int a, int b) {
 print("Age:${a + b}"); // in kg
}

void checkBp(int bp){
  if (bp <=120){
    print("BP is normal");
  }
  else if (bp >120  && bp <=180){
    print("BP is elevated");
  }
  else {
    print("BP is critically high");
  }

}