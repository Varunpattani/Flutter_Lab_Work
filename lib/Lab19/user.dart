import 'dart:convert';

import 'package:flutter/material.dart';
class User{

  String name;
  int rno;

 User({required this.name,required this.rno});

 static User getUser(Map<String,dynamic> data){
   return User(rno:data["rno"],name: data["name"]);
 }
 Map<String,dynamic> toMap(){
   return {"rno":this.rno,"name":this.name};
 }
}