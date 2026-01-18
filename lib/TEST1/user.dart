import 'dart:io';

void main(){
  Crud c = Crud();
  int choice = 0;
  do{
    print("Enter 1 for insert : ");
    print("Enter 2 for update : ");
    print("Enter 3 for delete : ");
    print("Enter 4 for display : ");
    print("Enter 5 for end : ");
    choice = int.parse(stdin.readLineSync()!);
    switch(choice){
      case 1 : {
        stdout.write("Enter Name : ");
        String name = stdin.readLineSync()!;
        stdout.write("Enter Age : ");
        int age = int.parse(stdin.readLineSync()!);
        stdout.write("Enter Spi : ");
        double spi = double.parse(stdin.readLineSync()!);
        c.insertList(name: name, age: age, spi: spi);
      }break;
      case 2 : {
        stdout.write("Enter Primary key : ");
        int id = int.parse(stdin.readLineSync()!);
        stdout.write("Enter Name : ");
        String? name = stdin.readLineSync()!;
        stdout.write("Enter Age : ");
        String? age = stdin.readLineSync();
        stdout.write("Enter Spi : ");
        String? spi = stdin.readLineSync();
        c.updateList(name: name, age: age, spi: spi, id: id);
      }break;
      case 3 : {
        stdout.write("Enter Primary key : ");
        int id = int.parse(stdin.readLineSync()!);
        c.deleteList(id);
      }break;
      case 4 : {
        List<Map<String,dynamic>> ans = c.getUserList();
        List<Map<String, dynamic>> userList = c.getUserList();
        for (var element in userList) {
          print('Name: ${element["Name"]}, Age: ${element["Age"]}, Spi: ${element["Spi"]}');
        }
      }break;
      case 5 : break;

    }
  }while(choice!=5);
}
class Crud{
  List<Map<String,dynamic>> userList = [];
  void insertList({required name, required age, required spi}){
    Map<String,dynamic> map = {};
    map["Name"] = name;
    map["Age"] = age;
    map["Spi"] = spi;
    userList.add(map);
  }
  void updateList({ name,  age,  spi, id}){
    Map<String,dynamic> map = {};
    name == null ? map["Name"] :map["Name"] = name;
    age == null ? map["Age"] : map["Age"] = age;
    spi == null ? map["Spi"] : map["Spi"] = spi;

    userList[id] = map;
  }
  void deleteList(id){
    userList.removeAt(id);
  }
  List<Map<String, dynamic>> getUserList() {
    return userList;
  }

}