import 'package:flutter/material.dart';

class Lab84 extends StatelessWidget {
  const Lab84({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/Simple Blue Business Frame Background Wallpaper Image For Free Download - Pngtree.jpg",
            fit: BoxFit.fitHeight,
          ),
          Positioned(
            top: 170,
            left: 390,
            child: Text(
              "Happy Birthday!",
              style: TextStyle(
                color: Colors.white,
                fontSize: 35,
              ),
            ),
          ),
          Positioned(
            top: 270,
            left: 370,
            child: Text(
            "Wishing you a happy birthday \nfilled with love, joy, and laughter. \nMay this year bring you \nendless happiness and success.",
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
            ),
          ),)
        ],
      ),
    );
  }
}
