import 'dart:io';

void main(){
  stdout.write("Enter marks for subject 1 : ");
  double s1 = double.parse(stdin.readLineSync()!);

  stdout.write("Enter marks for subject 2 : ");
  double s2 = double.parse(stdin.readLineSync()!);

  stdout.write("Enter marks for subject 3 : ");
  double s3 = double.parse(stdin.readLineSync()!);

  stdout.write("Enter marks for subject 4 : ");
  double s4 = double.parse(stdin.readLineSync()!);

  stdout.write("Enter marks for subject 5 : ");
  double s5 = double.parse(stdin.readLineSync()!);

  double res = (s1+s2+s3+s4+s5)/5;

  print("Percentage of 5 = $res");

}