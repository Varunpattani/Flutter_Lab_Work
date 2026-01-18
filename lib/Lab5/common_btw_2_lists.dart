import 'dart:io';

void main(){
  stdout.write("Enter size for list 1 :");
  int n = int.parse(stdin.readLineSync()!);

  stdout.write("Enter size for list 2 :");
  int m = int.parse(stdin.readLineSync()!);

  List<int> same = [];
  same = getCommon(n, m);
  print(same);

}
List<int> list1 = [];
List<int> list2 = [];

void input(int n,int m) {
  for (int i = 0; i < 5; i++) {
    stdout.write("Enter number for list 1 : ");
    list1.add(int.parse(stdin.readLineSync()!));
  }
  for (int i = 0; i < 5; i++) {
    stdout.write("Enter number for list 2 : ");
    list2.add(int.parse(stdin.readLineSync()!));
  }
}
List<int> getCommon(int n, int m){
  input(n, m);
  List<int> ans = [];
  for(int i=0;i<n;i++){
    for(int j=0;j<m;j++){
      if(list1[i] == list2[j]) ans.add(list1[i]);
    }
  }
  return ans;
}