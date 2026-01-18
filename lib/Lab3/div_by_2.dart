import 'dart:io';

void main(){
  stdout.write("Enter number 1 :");
  int a = int.parse(stdin.readLineSync()!);

  stdout.write("Enter number 2 :");
  int b = int.parse(stdin.readLineSync()!);

  stdout.write("Answer : ");

  for(int i = a; i < b; i++){
    if(i%2 == 0 && i%3!=0){
      stdout.write("$i ");
    }
  }

}