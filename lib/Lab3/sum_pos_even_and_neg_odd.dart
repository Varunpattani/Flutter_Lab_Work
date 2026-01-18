import 'dart:io';

void main(){
  stdout.write("Enter a number : ");
  int n = int.parse(stdin.readLineSync()!);

  int sump = 0;
  int sumn = 0;

  while(n!=0){
    if(n>0 && n%2==0){
      sump+=n;
    }
    else if(n<0 && n%2!=0) sumn+=n;
    stdout.write("Enter a number : ");
    n = int.parse(stdin.readLineSync()!);
  }
  print("Sum of +ve even = $sump and Sum of -ve odd = $sumn");

}