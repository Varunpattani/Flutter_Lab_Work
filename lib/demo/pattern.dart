import 'dart:io';

void main(){

  for(int i=0;i<6;i++){
    for(int j=6-i;j>1;j--){
      stdout.write("  ");
    }
    for(int k=0;k<i*2-1;k++){
      stdout.write("* ");
    }
    print(" ");
  }
  
}