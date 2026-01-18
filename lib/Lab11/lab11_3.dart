import 'package:flutter/material.dart';

class Lab113 extends StatelessWidget {
   Lab113({super.key});
List<Map<String,dynamic>> im = [{"Image":'assets/demo.jpg',"Text":'Hello'},{"Image":'assets/demo.jpg',"Text":"Madafakr"},{"Image":'assets/demo.jpg',"Text":"Madafakr"},{"Image":'assets/demo.jpg',"Text":"Madafakr"},{"Image":'assets/demo.jpg',"Text":"Madafakr"},{"Image":'assets/demo.jpg',"Text":"Madafakr"}];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text("Cards",style: TextStyle(color: Colors.white),),
      ),
      body: GridView.builder(
        itemCount: im.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          itemBuilder: (context, index) {
            return Card(
              
              child: Column(
                children: <Widget>[
               ListTile(

              leading: Image.asset(im[index]["Image"]),
              title: Text(im[index]["Text"]),
              subtitle: Text('Music by Julie Gable. Lyrics by Sidney Stein.')),
                ],
              ),
            );
          },),
    );
  }
}
