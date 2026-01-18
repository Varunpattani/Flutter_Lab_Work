class Students{
  String id;
  String name;
  String city;
   Students({required this.name,required this.city,required this.id});

   static Students toStudents(Map<String,dynamic> mp){
     return Students(id:mp["id"],name: mp["name"], city: mp["city"]);
   }
   Map<String,dynamic> toMap(){
     return {"id":this.id,"name":this.name,"city":this.city};
   }
}