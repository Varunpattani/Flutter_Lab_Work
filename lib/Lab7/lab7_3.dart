import 'package:flutter/material.dart';

class Lab73 extends StatelessWidget {
   Lab73({super.key});
TextEditingController textcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
           TextField(controller:textcontroller,),
            ElevatedButton(onPressed:()=>{ print(textcontroller)}, child: Text("Sumbit"))
        ],
      ),
    );
  }
}
