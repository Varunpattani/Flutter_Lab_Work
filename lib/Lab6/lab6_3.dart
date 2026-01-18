import 'package:flutter/material.dart';

class Lab63 extends StatelessWidget {
  const Lab63({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child: Row(
            children: [
              Expanded(child: Container(color: Colors.red,)),
              Expanded(child: Container(color: Colors.green,)),
              Expanded(child: Container(color: Colors.black,)),
            ],
          )),
          Expanded(child: Row(
            children: [
              Expanded(child: Container(color: Colors.purple,)),
              Expanded(child: Container(color: Colors.orange,)),
              Expanded(child: Container(color: Colors.cyan,)),
            ],
          )),
          Expanded(child: Row(
            children: [
              Expanded(child: Container(color: Colors.pink,)),
              Expanded(child: Container(color: Colors.white,)),
              Expanded(child: Container(color: Colors.brown,)),
            ],
          ))
        ],
      ),
    );
  }
}
