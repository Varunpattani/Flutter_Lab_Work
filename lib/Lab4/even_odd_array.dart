import 'dart:io';

void main(){
  stdout.write("Enter size : ");
  int n = int.parse(stdin.readLineSync()!);
  List<int> list = [];
  for(int i=0;i<n;i++){
    stdout.write("Enter number : ");
    int num = int.parse(stdin.readLineSync()!);
    list.add(num);
  }
  int counto = 0;
  int counte = 0;
  for(int i=0;i<n;i++){
    if(list[i]%2==0) counte++;
    else counto++;
  }
  print("Count of Odd = $counto and Count of Even = $counte"); 

}