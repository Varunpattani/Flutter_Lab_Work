
import 'package:demo/Lab9/demo.dart';
import 'package:demo/Lab9/home.dart';
import 'package:flutter/material.dart';

class Lab91 extends StatelessWidget {
  const Lab91({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(tabs:
          [
            Tab(text: "Hello",),
            Tab(text: "Demo",)
          ]),
          actions: [
            IconButton(onPressed: (){
              showDialog(
                  barrierDismissible: false,
                  context: context,
                  builder: (context){
                    return AlertDialog(
                      title: Text("U want to Leave?"),
                      content: Text('Content'),
                      actions: [
                        ElevatedButton(onPressed: (){
                          Navigator.of(context).pop();
                        }, child: Text('Ok')),
                        ElevatedButton(onPressed: (){
                          Navigator.of(context).pop();
                        }, child: Text('Cancel'))
                      ],
                    );
                  });
            }, icon: Icon(Icons.logout))
          ],
        ),
        body: TabBarView(children: [Home(),Demo()]),
        drawer: Drawer(
          child: Column(
            children: [
              DrawerHeader(child: Container(child: Text("Drawer Demo",style: TextStyle(fontSize: 50),),)),
              ListTile(
                title: Text("Home"),
                leading: Icon(Icons.home),
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Home()));
                },
              ),
              ListTile(
                title: Text("Demo"),
                leading: Icon(Icons.logout),
                onTap: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => Demo()));
                })
            ],
          ),),
      ),
    );
  }
}
