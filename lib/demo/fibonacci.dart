import 'dart:io';

void main(){
  int a = 0;
  int b = 1;
  stdout.write("Series : 0  1  ");
  for(int i=0;i<10;i++){
    int sum = a+b;
    stdout.write("$sum  ");
    a = b;
    b = sum;
  }
}