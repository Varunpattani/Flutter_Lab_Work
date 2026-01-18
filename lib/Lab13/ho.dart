// import 'package:flutter/material.dart';
//
// import '../Lab10/register.dart';
// import '../Lab9/home.dart';
//
// class Ho extends StatefulWidget {
//   const Ho({super.key});
//
//   @override
//   State<Ho> createState() => _HoState();
// }
//
// class _HoState extends State<Ho> {
//   TextEditingController usercon = TextEditingController();
//   bool isVisible = false;
//   TextEditingController passcon = TextEditingController();
//   GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body:
//
//       Column(
//         children: [
//           Center(child: Text("Home",style:TextStyle(fontWeight: FontWeight.bold,fontSize: 80),)),
//           SizedBox(height: 250,),
//           ElevatedButton(onPressed: () {
//             showModalBottomSheet(context: context, builder: (context){
//               return Center(
//                 child: Container(
//                   height: 300,
//                   width: double.maxFinite,
//                   child: Form(
//                     key: _formKey,
//                     child: Column(children: [
//                       Text("Enter details:",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
//                       SizedBox(height: 10,),
//                       TextFormField(
//                         controller: usercon,
//                         decoration: InputDecoration(
//                             label: Text("Enter Username : ")
//                         ),
//                         validator: (value) {
//                           if(value == null || value.isEmpty){
//                             return "Enter valid Username";
//                           }
//                           else if(value.length<5){
//                             return "Length must be greater than 5!";
//                           }
//                         },
//                       ),
//                       SizedBox(height: 20,),
//                       TextFormField(
//                         controller: passcon,
//                         decoration: InputDecoration(
//                             label: Text("Enter Password : "),
//                             suffixIcon: IconButton(onPressed: () {
//                               setState(() {
//                                 isVisible = !isVisible;
//                               });
//                             }, icon: Icon(
//                                 isVisible ? Icons.visibility :Icons.visibility_off
//                             ))
//                         ),
//                         obscureText: !isVisible,
//                         validator: (value) {
//                           if(value == null || value.isEmpty){
//                             return "Enter valid Password";
//                           }
//                           else if(value.length<8){
//                             return "Length must be greater than 8!";
//                           }
//                         },
//                       ),
//                       SizedBox(height: 20,),
//                       ElevatedButton(onPressed: () {
//                         if(_formKey.currentState!.validate()){
//                           Navigator.of(context).push(MaterialPageRoute(builder: (context)=> Home(),));
//                         }
//                       }, child: Text("Login")),
//                       SizedBox(height: 10,),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text("Not Registered?"),
//                           TextButton(onPressed: () {
//                             Navigator.of(context).push(MaterialPageRoute(builder: (context)=> Regster(),));
//                           }, child: Text("Register here!"))
//                         ],
//                       )
//                     ],),
//                   )
//                 ),
//
//               );
//             });
//           }, child: Text("Login"))
//         ],
//       ),
//
//     );
//   }
// }
