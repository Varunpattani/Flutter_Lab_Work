import 'package:flutter/material.dart';

class Show extends StatelessWidget {
   Show({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> demo = ModalRoute.of(context)!.settings.arguments as List<String>;
    return Stack(
      children: <Widget>[
        new Container(
          decoration: new BoxDecoration(
              image: new DecorationImage(
                  image: new AssetImage('assets/custom_birthday_card.jpg',),
                  fit: BoxFit.fill
              )
          ),
        ),
        new Positioned(
          child: new Container(
              padding: const EdgeInsets.all(16.0),
              child:  new Text("Happy Birthday "+demo[0],
                style: new TextStyle(
                    fontFamily: 'Roboto',
                    decoration: TextDecoration.none,
                    fontSize: 25.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                ),
              )
          ),
          left: 0.0,
          top: 16.0,
        ),
        new Positioned(
          child: new Container(
            child: new Text("Congratulatings on turning "+demo[1],
              style: new TextStyle(
                fontFamily: 'Roboto',
                decoration: TextDecoration.none,
                fontSize: 30.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),),
          ),
          right: 10.0,
          bottom: 16.0,
        )],
    );
  }
}
