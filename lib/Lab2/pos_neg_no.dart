  import 'dart:io';

void main(){
   stdout.write("Enter a number : ");
   int a = int.parse(stdin.readLineSync()!);
   if(a > 0) print("Positive Number");
   else if(a == 0) print("Zero");
   else print("Negative Number");
  }