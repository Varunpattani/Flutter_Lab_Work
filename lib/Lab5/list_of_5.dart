import 'dart:io';

void main(){
  List<int> userList = [];
  input(userList);
  print(userList);

}
List input(List list){
  for(int i=0;i<5;i++){
    stdout.write("Enter number ${i+1} : ");
    list.add(int.parse(stdin.readLineSync()!));
  }
  list.sort();
  return list;
}