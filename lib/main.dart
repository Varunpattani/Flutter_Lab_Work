import 'package:demo/Lab19/lab19_1.dart';
import 'package:demo/Lab6/lab6_3.dart';
import 'package:demo/apiCrud/api_stu.dart';
import 'package:demo/db%20crud/dhoom.dart';
import 'package:demo/prac/api_crud_prac.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Lab63(),
    );
  }
}