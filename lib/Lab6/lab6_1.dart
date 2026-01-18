import 'package:flutter/material.dart';

class Demo extends StatelessWidget {
  const Demo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(child: Container(color: Colors.cyan,)),
          Expanded(child: Container(color: Colors.green,)),
          Expanded(child: Container(color: Colors.red,)),

        ],
      ),
    );
  }
}
