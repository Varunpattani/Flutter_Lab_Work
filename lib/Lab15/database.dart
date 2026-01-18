import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class MyDatabase{
  Future<Database> initDatabase() async {
    Directory directory = await getApplicationCacheDirectory();
    String path = join(directory.path, 'cureOption.db');
    var db = await openDatabase(path, onCreate: (db, version) async {
      await db.execute('''
          create table Home(
           home_list_no INTEGER PRIMARY KEY AUTOINCREMENT,
           home_todo_name TEXT NOT NULL
          )''');
      await db.execute('''
          create table College(
           college_list_no INTEGER PRIMARY KEY AUTOINCREMENT,
           college_todo_name TEXT NOT NULL
          )
        ''');
    }, onUpgrade: (db, oldVersion, newVersion) {
    }, version: 1);
    return db;
  }

  Future<void> selectAllState() async{
    Database db = await initDatabase();
    // List<Map<String,dynamic>> states = await db.query("State");
    List<Map<String,dynamic>> home = await db.rawQuery("select * from Home");
    print(home);
    List<Map<String,dynamic>> college = await db.rawQuery("select * from College");
    print(college);
  }

  Future<void> insertState() async{
    Database db = await initDatabase();
    int id =  await db.insert("Home", {"home_todo_name" : "cleaning"});
    print("id $id");
  }

}