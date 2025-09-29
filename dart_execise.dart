

void main(){
  //Variables
  String message = "Hello, Dart!";
  print(message);
  message = 'Hello \n world';
  print(message);

  //If statement

  var BP = 180;
  var FBS = 90;
   if (BP<=120 && FBS<=100){
    print('Both are Normal');
   } else {
    print("none are normal");
   }

   //Tenary Operator
   var consonants= "bcdfghjklmnopqrstwxyz";
   var result = (consonants.length < 21 ? 'yes' : 'no');
   print(result);
   // while loop
   int value = 0;
   while(value < consonants.length){
    print(consonants[value]);
    value++;
   }
   // do while loop
   do{
    print(consonants[value]);
    value++;
   } while(value < consonants.length);
}