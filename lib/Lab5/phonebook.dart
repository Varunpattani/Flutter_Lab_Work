import 'dart:io';

void main(){
  Map<String,int> map = input();
  print(map);
}
Map<String,int> input(){
  Map<String,int> map = {};
  int n = 0;
  while(n!=2){
    stdout.write("Enter 1 for input or break 2:");
    n = int.parse(stdin.readLineSync()!);
    switch (n){
      case 1 :{
        stdout.write("Enter name :");
        String name = stdin.readLineSync()!;

        stdout.write("Enter phone number :");
        map[name] = int.parse(stdin.readLineSync()!);
      }break;
      case 2 : break;
    }
  }
  return map;
}