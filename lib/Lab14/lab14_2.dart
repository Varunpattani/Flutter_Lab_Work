import 'package:flutter/material.dart';

class Lab142 extends StatelessWidget {
   Lab142({super.key});
  TextEditingController nameCon = TextEditingController(text: '');
   TextEditingController ageCon = TextEditingController();
   @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Enter Details : ",style: TextStyle(color: Colors.white),),
          backgroundColor: Colors.purpleAccent,
        ),
      body: Form(child: Column(
        children: [
          SizedBox(height: 25,),
          TextFormField(
            controller: nameCon,
            decoration: InputDecoration(
              label: Text('Enter Name'),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25)
              ),
            ),
          ),
          SizedBox(height: 25,),
          TextFormField(
            controller: ageCon,
            decoration: InputDecoration(
              label: Text('Enter Age'),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25)
              ),

            ),
          ),

          SizedBox(height: 25,),
          ElevatedButton(onPressed: (){

            Navigator.pushNamed(context,'/show_page',arguments: [nameCon.text??'',ageCon.text??'']);
          }, child: Text("Show page"))
        ],
      )),
    );
  }
}
