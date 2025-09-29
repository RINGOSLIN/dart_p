void main() {
  List<int> list1 = [20, 30, 40, 50, 60, 70, 80, 90];
  List<int> list2 = [21, 31, 41, 51, 61, 71, 81, 91];
  List<int> list3 = [22, 32, 42, 52, 62, 72, 82, 92];
  List<int> list4 = [23, 33, 43, 53, 63, 73, 83, 93];
  print(list1);
  print(list2);
  print(list3);
  print(list4);

  print({'$list1': '$list2', '$list3': '$list4'});
  // using for loop increase all the numbers in the list by 10
  for (int i = 0; i < list1.length; i++) {
    list1[i] + 10;
  }
  print(list1);
}
//using functions to add ten
