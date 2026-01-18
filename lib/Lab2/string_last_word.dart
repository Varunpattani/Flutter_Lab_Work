import 'dart:io';

void main(){
  stdout.write("Enter String : ");
  String str = stdin.readLineSync()!;

  List list = [];
  list = str.split(" ");

  String ans = list.last;
  print(ans.length);


}