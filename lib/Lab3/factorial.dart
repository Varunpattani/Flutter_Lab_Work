import 'dart:io';

void main(){
  stdout.write("Enter a number:");
  int n = int.parse(stdin.readLineSync()!);

  int ans = 1;
  for(int i=1;i<=n;i++){
    ans*=i;
  }
  stdout.write("Factorial = $ans");
}