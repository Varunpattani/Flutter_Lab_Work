import 'dart:io';

void main(){
  stdout.write("Enter Principle : ");
  double p = double.parse(stdin.readLineSync()!);

  stdout.write("Enter Principle : ");
  double r = double.parse(stdin.readLineSync()!);

  stdout.write("Enter Principle : ");
  double t = double.parse(stdin.readLineSync()!);

  print("Simple interest = ${simpleInterest(p,r,t)}");
}
double simpleInterest(double p,double r,double t) => (p*r*t)/100;