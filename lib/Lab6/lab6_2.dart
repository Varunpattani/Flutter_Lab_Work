import 'package:flutter/material.dart';

class Lab62 extends StatelessWidget {
  const Lab62({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
              child: Container(
            color: Colors.cyan,
          )),
          Expanded(
              child: Container(
            color: Colors.green,
          )),
          Expanded(
              child: Container(
            color: Colors.red,
          )),
        ],
      ),
    );
  }
}
