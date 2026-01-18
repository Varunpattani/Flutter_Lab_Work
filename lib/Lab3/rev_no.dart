import 'dart:io';

void main(){
  stdout.write("Enter a number : ");
  int n = int.parse(stdin.readLineSync()!);

  int res = 0;
  while(n!=0){
    int rem = n%10;
    res = res*10 + rem;
    n~/=10;
  }
  print("Reverse = $res");
}