import 'dart:io';
import 'dart:math';
void main(){
  stdout.write("Enter a number:");
  int n = int.parse(stdin.readLineSync()!);

  double sum = 0;
  int num = n;
  double count = 0;

  while(num>0){
    num~/=10;
    count++;
  }
  num = n;
  while(n>0){
    int rem = n%10;
    sum += pow(rem, count);
    n~/=10;
  }
  if(sum == num) {
    print("Armstrong");
  }
  else {
    print("Not Armstrong");
  }
}