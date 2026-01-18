void main(){
  List<int> nums = [-2, 1, -3, 4, -1, 2, 1, -5, 4];
  int sum = 0;
  for(int i=1;i<nums.length;i++){
    int ch = i;
    int num = 0;
    while(ch!=0){
      num+=nums[i];
      ch--;
    }
    print(num);
    if(num>sum) sum = num;
  }
  print(sum);
}