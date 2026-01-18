import 'package:flutter/material.dart';

class Lab82 extends StatelessWidget {
  const Lab82({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Stack(
          children: [
            Image.asset("assets/demo.jpg",fit: BoxFit.cover,)
          ],
        ),
      ),
    );
  }
}
