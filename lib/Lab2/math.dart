import 'dart:io';

void main(){
  stdout.write("Enter number 1 : ");
  double a = double.parse(stdin.readLineSync()!);

  stdout.write("Enter number 2 : ");
  double b = double.parse(stdin.readLineSync()!);

  stdout.write("Enter op from (+,-,*,/) : ");
  String? str = stdin.readLineSync();

  stdout.write("Enter 1 for if-else or 2 for switch : ");
  int n = int.parse(stdin.readLineSync()!);

  if(n == 1){
    if(str == "+"){
      print("Sum = ${a+b}");
    }
    else if(str == "-"){
      print("Diff = ${a-b}");
    }
    else if(str == "*"){
      print("Mul = ${a*b}");
    }
    else if(str == "/"){
      print("Sum = ${a/b}");
    }
    else{
      print("Enter valid operator");
    }
  }
  else{
    switch(str) {
      case "+":{
        print("Sum = ${a+b}");
      }break;
      case "-":{
        print("Diff = ${a-b}");
      }break;
      case "*":{
        print("Mul = ${a*b}");
      }break;
      case "/":{
        print("Sum = ${a/b}");
      }break;
      case _:{
        print("Invalid op");
      }break;
    }
  }

}