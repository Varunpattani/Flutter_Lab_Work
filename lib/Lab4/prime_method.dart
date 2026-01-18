import 'dart:io';

void main(){
  stdout.write("Enter a number : ");
  int n = int.parse(stdin.readLineSync()!);
  if(check(n) == 0) print("Not a prime number");
  else print("Prime number");
}
int check(int n){
  for(int i=2;i<n;i++){
    if(n%i == 0) return 0;
  }
  return 1;
}