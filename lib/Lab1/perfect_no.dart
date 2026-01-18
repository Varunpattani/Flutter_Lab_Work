import 'dart:io';

void main(){
  stdout.write("Enter a number:");
  int n = int.parse(stdin.readLineSync()!);

  int sum = 0;
  for(int i=1;i<=n/2;i++){
    if(n%i==0){
      sum+=i;
    }
  }
  if(sum == n){
    print("Perfect");
  }
  else{
    print("Not Perfect");
  }
}