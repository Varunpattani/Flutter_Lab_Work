import 'dart:io';
import 'dart:math';


void main(){
  stdout.write("Enter weight in pounds : ");
  double w = double.parse(stdin.readLineSync()!);

  stdout.write("Enter height in inches : ");
  double h = double.parse(stdin.readLineSync()!);

  w/=2.20;
  h/=39.37;
  double bmi = w/pow(h, 2);

  print("BMI = $bmi");
}