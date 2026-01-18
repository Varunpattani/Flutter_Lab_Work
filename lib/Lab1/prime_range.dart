import 'dart:io';

void main(){
  stdout.write("Enter start : ");
  int n = int.parse(stdin.readLineSync()!);

  stdout.write("Enter end : ");
  int m = int.parse(stdin.readLineSync()!);

  stdout.write("Ans = ");
  for(int i=n;i<=m;i++) {
    if(i == 1) continue;
    bool flag = true;
    for (int j = 2; j <= i / 2; j++) {
      if (i % j == 0) {
        flag = false;
        break;
      }
    }
    if(flag) {
      stdout.write("$i ");
    }
  }
}