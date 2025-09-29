void main(){
  var zikora = [20, 30, 40, 50, 60];
  var beluso = [21, 31, 41, 51, 61];
  var igwe = [22, 32,42];
  var okem = [23, 33, 43, 53, 63];

  print("$zikora : $beluso : $igwe : $okem");

 

  //using for loop to add 10 to each element in all the lists
  //for(int i = 0; i < zikora.length; i++){ 
    //zikora[i] = zikora[i] + 10;}

    //for(int i = 0; i < beluso.length; i++){
       // beluso[i] = beluso[i] + 10;}

     //for(int i = 0; i < igwe.length; i++){
     // igwe[i] = igwe[i] + 10;}

     // for(int i = 0; i < okem.length; i++){
       // okem[i] = okem[i] + 10;}

       // put all lists in a single "list of lists"
       var children = [zikora, beluso, igwe, okem];

       // Loop through each list
       for (var list in children) {
        for (int i =0; i < list.length; i++){
          list[i] = list[i] + 10;
        }
       }



        print("$zikora: $beluso: $igwe: $okem");


      }



