import 'package:demo/Lab13/abo.dart';
import 'package:demo/Lab13/con.dart';
import 'package:demo/Lab13/ho.dart';
import 'package:demo/Lab9/home.dart';
import 'package:flutter/material.dart';

class Lab131 extends StatefulWidget {
  const Lab131({super.key});

  @override
  State<Lab131> createState() => _Lab131State();
}

class _Lab131State extends State<Lab131> {
  int ind = 0;
  @override
  Widget build(BuildContext context) {
    List<Widget> li = [Abo(),Con()];
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.cyan,title: Text("Bottom Navigation Bar",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),),
      drawer:

      Drawer(
        child: Column(
          children: [
            Row(
              children: [Icon(Icons.double_arrow_sharp),
                SizedBox(width: 5,),
                Text("Drawer",style: TextStyle(fontSize: 30,),)]
            ),
            ListTile(title: Text("Home"),onTap: () {
              setState(() {
                ind = 0;
              });
              Navigator.of(context).pop();
            },),
            ListTile(title: Text("About"),onTap: () {
              setState(() {
                ind = 1;
              });
              Navigator.of(context).pop();
            },),
            ListTile(title: Text("Contacts"),onTap: () {
              setState(() {
                ind = 2;
              });
              Navigator.of(context).pop();
            },),
          ],
        ),
      ),
      body:
      li[ind],
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: ind,
          onTap: (value) {
            setState(() {
              ind = value;
            });
          },
          items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.account_box_outlined),label: "About"),
        BottomNavigationBarItem(icon: Icon(Icons.contact_mail),label: "Contact")
      ]),
    );
  }
}
