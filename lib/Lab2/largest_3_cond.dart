import 'dart:io';
void main(){
  stdout.write("Enter number 1 : ");
  int a = int.parse(stdin.readLineSync()!);

  stdout.write("Enter number 2 : ");
  int b = int.parse(stdin.readLineSync()!);

  stdout.write("Enter number 3 : ");
  int c = int.parse(stdin.readLineSync()!);

  int ans = a>b ? (a>c ? a:c) :(b>c ? b:c) ;
  print("$ans is largest");
}