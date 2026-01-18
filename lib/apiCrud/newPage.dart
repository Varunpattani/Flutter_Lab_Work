import 'package:demo/apiCrud/apiCode.dart';
import 'package:demo/apiCrud/students.dart';
import 'package:flutter/material.dart';

class Newpage extends StatelessWidget {
  final String id;
  const Newpage({super.key,required this.id});

  @override
  Widget build(BuildContext context) {
    ApiCode apiCode = ApiCode();
    return Scaffold(
      body: FutureBuilder(
        future: apiCode.getStudentByName(id),
        builder: (context, snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting){
          return CircularProgressIndicator();
        }
        else if(snapshot.hasData){
          Students stu = snapshot.data!;
          return ListTile(
            title: Text(stu.name),
            subtitle: Text(stu.city),
          );
        }
        else{
          return Text("Error");
        }
      },),
    );
  }
}
