// Function that adds 10 to every element in a list
void addTen(List<int> list) {
  for (int i = 0; i < list.length; i++) {
    list[i] = list[i] + 10;
  }
}
  var zikora = [20, 30, 40, 50, 60];
  var beluso = [21, 31, 41, 51, 61];
  var igwe = [22, 32];
  var okem = [23, 33, 43, 53, 63];


  // Function for each list
  void main() {
  addTen(zikora);
  addTen(beluso);
  addTen(igwe);
  addTen(okem);

  print("$zikora : $beluso : $igwe : $okem");
}
