import 'package:flutter/material.dart';

class Lab121 extends StatelessWidget {
  const Lab121({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: Colors.red,
              width: double.maxFinite,
              height: 200,
            ),
            Container(
              color: Colors.purpleAccent,
              width: double.maxFinite,
              height: 200,

            ),
            Container(
              color: Colors.greenAccent,
              width: double.maxFinite,
              height: 200,

            ),
            Container(
              color: Colors.blueAccent,
              width: double.maxFinite,
              height: 200,

            ),
            Container(
              color: Colors.deepOrange,
              width: double.maxFinite,
              height: 200,

            )
          ],
        ),
      ),
    );
  }
}
