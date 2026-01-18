import 'package:flutter/material.dart';

class Lab132 extends StatelessWidget {
  const Lab132({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.cyan,title: Text("Bottom Sheet",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),),
      //body: BottomSheet(onClosing: onClosing, builder: builder),
    );
  }
}
