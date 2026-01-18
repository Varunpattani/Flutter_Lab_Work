import 'dart:io';

void main(){
  stdout.write("Enter meters : ");
  double m = double.parse(stdin.readLineSync()!);

  print("foot = ${m*3.281}");
}