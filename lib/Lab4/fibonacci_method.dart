import 'dart:io';

void main(){
  stdout.write("Enter a number:");
  int n = int.parse(stdin.readLineSync()!);
  fibonacci(n);

}
void fibonacci(int n){
  int a = 0;
  int b = 1;
  stdout.write("Series : 0  1  ");
  for(int i=0;i<n-2;i++){
    int sum = a+b;
    stdout.write("$sum  ");
    a = b;
    b = sum;
  }
}