void main(){
  List list_of_city = ['Delhi', 'Mumbai', 'Bangalore', 'Hyderabad','Ahmedabad'];
  exchange(list_of_city);
  print(list_of_city);
}
void exchange(List list){
  for(int i=0;i<list.length;i++){
    if(list[i] == "Ahmedabad") list[i] = "Surat";
  }
}