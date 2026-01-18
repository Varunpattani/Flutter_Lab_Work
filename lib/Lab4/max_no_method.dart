import 'dart:io';

void main(){
  stdout.write("Enter Number 1 : ");
  int a = int.parse(stdin.readLineSync()!);

  stdout.write("Enter Number 2 : ");
  int b = int.parse(stdin.readLineSync()!);

  print("Max = ${max(a, b)}");
}
int max(int a, int b) => a>b ? a : b;