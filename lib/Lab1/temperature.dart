import 'dart:io';
import 'dart:typed_data';

void main(){
  stdout.write("Enter fahrenheit:");

  double f = double.parse(stdin.readLineSync()!);

  double c = (f-32)/1.8;
  print("Celsius = $c");
}