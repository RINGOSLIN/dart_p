//dynamic users(){
 // print("Ngozi");
//}
void main(){
  displayList();
}

displayList(){
  List<String> names = ["Ngozi", "Solomon"];
  for (var name in names){
    print(name);
  }
}