import 'package:flutter/material.dart';

class Lab111 extends StatelessWidget {
   Lab111({super.key});

  List li = ["Jamnagar","goa","haridawar","lana"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.tealAccent,
        title: Text("Cities",style: TextStyle(color: Colors.black),),
      ),
      body:ListView.builder(
        itemCount: li.length,
        itemBuilder:  (context, index) {
          return ListTile(
            title: Text(li[index]),
          );
        },
      ) ,
    );
  }
}
