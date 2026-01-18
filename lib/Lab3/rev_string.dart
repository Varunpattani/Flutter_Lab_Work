import 'dart:io';

void main(){
  stdout.write("Enter String : ");
  String str = stdin.readLineSync()!;

  List list = [];
  list = str.split(" ");
  print(list.reversed.join(" "));
}