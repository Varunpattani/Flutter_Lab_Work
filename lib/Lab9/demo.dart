import 'package:flutter/material.dart';

class Demo extends StatelessWidget {
  const Demo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Demo Page",style: TextStyle(fontSize: 35),),
            ElevatedButton(onPressed: (){
              Navigator.of(context).pop();
            }, child: Text("Back"))
          ],
        ),
      ),
    );
  }
}
