import 'package:flutter/material.dart';

class Lab83 extends StatelessWidget {
  const Lab83({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Stack(
          children: [
            Image.asset("assets/demo.jpg",fit: BoxFit.cover,),
            Positioned(child: Text("Hell",style: TextStyle(fontSize: 100,),))
          ],
        ),
      ),
    );
  }
}
