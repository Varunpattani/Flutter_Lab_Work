import 'package:flutter/material.dart';

class Lab72 extends StatelessWidget {
  const Lab72({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          CustomTextWidget(text: "Hello bish", FontStyle: "Roboto-MediumItalic", FontSize: 150)
        ],
      ),
    );
  }
  Widget CustomTextWidget({required String text,required String FontStyle, required double FontSize}){
    return Text(text,style:TextStyle(fontFamily: FontStyle, fontSize: FontSize,));
  }
}
