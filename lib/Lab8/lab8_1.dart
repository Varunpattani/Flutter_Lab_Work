import 'package:flutter/material.dart';

class Lab81 extends StatelessWidget {
  const Lab81({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQASifHbvWZBn1DpAI9tNSbcfnr9LW2T995-Q&s")
        ,
      ),
    );
  }
}
