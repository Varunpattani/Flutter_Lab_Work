import 'package:demo/Lab15/database.dart';
import 'package:demo/Lab9/home.dart';
import 'package:flutter/material.dart';

class Lab151 extends StatefulWidget {
  const Lab151({super.key});

  @override
  State<Lab151> createState() => _Lab151State();
}

class _Lab151State extends State<Lab151> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    select();
  }
  void select() async{
    MyDatabase db = MyDatabase();
    await db.insertState();
    await db.selectAllState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

    );
  }
}
