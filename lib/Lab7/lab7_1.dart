import 'package:flutter/material.dart';

class Lab71 extends StatelessWidget {
  const Lab71({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Row(
      children: [
        Text(
          "HELLO CHILDREN WHERE ARE YOU?",
          style: TextStyle(fontStyle: FontStyle.italic, color: Colors.cyan),
        ),
      ],
    ));
  }
}
