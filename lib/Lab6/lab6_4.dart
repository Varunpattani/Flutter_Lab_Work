import 'package:flutter/material.dart';

class Lab64 extends StatelessWidget {
  const Lab64({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(child: Column(
            children: [
              Expanded(child: Container(color: Colors.red,)),
              Expanded(child: Container(color: Colors.green,)),
              Expanded(child: Container(color: Colors.black,)),
            ],
          )),
          Expanded(child: Column(
            children: [
              Expanded(flex:2,child: Container(color: Colors.purple,)),
              Expanded(flex:2,child: Container(color: Colors.orange,)),
              Expanded(child: Container(color: Colors.cyan,)),
            ],
          )),
          Expanded(child: Column(
            children: [
              Expanded(child: Container(color: Colors.pink,)),
              Expanded(flex:2,child: Container(color: Colors.white,)),
              Expanded(child: Container(color: Colors.brown,)),
            ],
          ))
        ],
      ),
    );
  }
}
