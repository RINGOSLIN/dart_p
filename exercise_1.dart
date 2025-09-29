void main() { 
  /*
  Develop a AFI that checks if the amniotic fluid index (AFI) is normal or elevated or decreased

  */
  var AFI = 30;
  if (AFI < 5){
    print('Oligohydramnious');
  } else if (AFI >= 5 && AFI <= 25){
    print('Normal');
  } else {
    print('Polyhydramnious');
  }

  /*
  Develop a program to calculate the shipping cost
  based on the destination and weight of the package.
  If the destination is "local" the shipping cost is $5 per kg.
  If the destination is "international" the shipping cost is $10 per kg.
  if the destination is "express" the shipping cost is $20 per kg.
  */
  var destination = 'local, international, express';
  var weightInKgs = 2;
  var ShippingCost;

  if (destination == "local") {
    ShippingCost = weightInKgs * 5;
    print('destination: $ShippingCost');
  } else if (destination == "international") {
    ShippingCost = weightInKgs * 10;
    print('destination: $ShippingCost');
  } else if (destination == "express") {
    ShippingCost = weightInKgs * 20;
    print('destination: $ShippingCost');
  } else {
    print('Invalid destination');
  }

  /* switch case */
  switch (destination) {
    case "local":
      ShippingCost = weightInKgs * 5;
      print('destination[0]: $ShippingCost');
    case "international":
      ShippingCost = weightInKgs * 10;
      print('destination[0]: $ShippingCost');
    case "express":
      ShippingCost = weightInKgs * 20;
      print('destination[0]: $ShippingCost');
    default:
      print('Invalid destination');
  }
}