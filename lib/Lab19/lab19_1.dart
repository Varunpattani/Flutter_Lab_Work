import 'dart:convert';

import 'package:demo/Lab19/user.dart';
import 'package:flutter/material.dart';

class Lab191 extends StatefulWidget {
  const Lab191({super.key});

  @override
  State<Lab191> createState() => _Lab191State();
}

class _Lab191State extends State<Lab191> {
  List<User> user = [];
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    
    loaddata();
  }
  
  Future<void> loaddata() async {
    var data = await DefaultAssetBundle.of(context).loadString("assets/data.json");
    
    List<dynamic> d = jsonDecode(data);
    d.forEach((e) {
      user.add(User.getUser(e));
    },);

    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: user.length,
        itemBuilder: (context, index) {
          return ListTile(
          title: Text(user[index].name),
          subtitle: Text(user[index].rno.toString()),
        );
      },),
    );
  }
}
