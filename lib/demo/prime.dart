import 'dart:io';
void main(){
  stdout.write("Enter a number:");
  int a = int.parse(stdin.readLineSync()!);
  if(a == 0 || a==1){
    stdout.write("Not prime");
    return;
  }
  for(int i=2;i<a/2;i++){
    if(a%i==0){
      stdout.write("Not a prime number");
      return;
    }
  }
  stdout.write("Prime number");
}