import 'package:flutter/material.dart';

class Page1 extends StatelessWidget {
  final String title;
  const Page1({super.key,required this.title});

  @override
  Widget build(BuildContext context) {
    String page = ModalRoute.of(context)!.settings.arguments as String;

    return  Scaffold(
      body:  Center(child: Column(
        children: [
          Text(title,style: TextStyle(fontSize: 100),),
          Text(page,style: TextStyle(fontSize: 100),),
          ElevatedButton(onPressed: (){
            Navigator.of(context).pop();
          }, child: Text("Back"))
        ],
      )
      ),
    );
  }
}
