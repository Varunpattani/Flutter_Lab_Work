import 'dart:io';

void main(){
  print("Hello world");

  print("Enter a number:");
  int a = int.parse(stdin.readLineSync()!);
  print("Your number = $a");
}


