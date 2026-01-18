import 'package:demo/Lab10/lab10.dart';
import 'package:flutter/material.dart';

import '../Lab9/home.dart';

class Register extends StatefulWidget {
   Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
   TextEditingController usercon = TextEditingController();

   TextEditingController passcon = TextEditingController();

   TextEditingController conficon = TextEditingController();

   GlobalKey<FormState> _registerForm = GlobalKey<FormState>();

   bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(
        backgroundColor: Colors.cyan,
        title: Text("Registration Page",style: TextStyle(fontSize: 35,color: Colors.white),),
      ),
      body: Form(
        key: _registerForm,
        child: Column(
          children: [
            SizedBox(height: 15,),
            TextFormField(
              controller: usercon,
              decoration: InputDecoration(
                label: Text("Enter Username : ")
              ),
              validator: (value){
                if(value == null || value.isEmpty){
                  return "Enter valid username";
                }
                else if(value.length<5){
                  return "Lenght must be greater than 5";
                }
              },
            ),
            SizedBox(height: 20,),
            TextFormField(
              controller: passcon,
              decoration: InputDecoration(
                  label: Text("Enter Password : "),
                  suffixIcon: IconButton(onPressed: () {
                    setState(() {
                      isVisible = !isVisible;
                    });
                  }, icon: Icon(
                      isVisible ? Icons.visibility :Icons.visibility_off
                  ))
              ),
              obscureText: !isVisible,
              validator: (value){
                if(value == null || value.isEmpty){
                  return "Passowrd is Empty!";
                }
                else if(value.length<8){
                  return "Length must be greater than 8!";
                }
              },
            ),
            SizedBox(height: 20,),
            TextFormField(
              controller: conficon,
              decoration: InputDecoration(
                  label: Text("Enter Confirm Password : "),
                  suffixIcon: IconButton(onPressed: () {
                    setState(() {
                      isVisible = !isVisible;
                    });
                  }, icon: Icon(
                      isVisible ? Icons.visibility :Icons.visibility_off
                  ))
              ),
              obscureText: !isVisible,
              validator: (value){
                if(value == null || value.isEmpty){
                  return "Confirm Password is Empty";
                }
                else if(passcon.text != conficon.text){
                  return "Confirm Passowrd incorrect";
                }
              },
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: () {
              if(_registerForm.currentState!.validate()){
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=> Home(),));
              }
            }, child: Text("Register")),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already Registered?"),
                TextButton(onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=> Lab10(),));
                }, child: Text("Login here!"))
              ],
            )
          ],
        ),
      ),
    );
  }
}
