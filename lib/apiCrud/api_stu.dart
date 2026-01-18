// import 'package:demo/apiCrud/apiCode.dart';
// import 'package:demo/apiCrud/newPage.dart';
// import 'package:demo/apiCrud/students.dart';
// import 'package:flutter/material.dart';
//
// class ApiStu extends StatefulWidget {
//   const ApiStu({super.key});
//
//   @override
//   State<ApiStu> createState() => _ApiStuState();
// }
//
// class _ApiStuState extends State<ApiStu> {
//   ApiCode apiCode = ApiCode();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getData();
//   }
//   void getData() async{
//     await apiCode.getStudents();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       floatingActionButton: FloatingActionButton(onPressed: () {
//         return AlertDialog(
//           title: Text(""),
//         )
//       },),
//       appBar: AppBar(
//         title: Text('Api Crud',style: TextStyle(color: Colors.white),),
//         backgroundColor: Colors.pinkAccent,
//       ),
//       body: FutureBuilder(future: apiCode.getStudents(), builder: (context, snapshot) {
//         if(snapshot.connectionState == ConnectionState.waiting){
//           return CircularProgressIndicator();
//         }
//         else if(snapshot.hasData){
//           List<Students> data = snapshot.data!;
//           return ListView.builder(itemCount:data.length, itemBuilder: (context, index) {
//             return ListTile(
//               title: Text(data[index].name),
//               subtitle: Text(data[index].city),
//               onTap: () {
//                 Navigator.of(context).push(MaterialPageRoute(builder: (context) => Newpage(id: data[index].id!),));
//               },
//               trailing: Container(
//                 width: 100,
//                 child: Row(
//                   children: [
//                     IconButton(onPressed:() async{
//                       await apiCode.deleteStudent(data[index].id);
//                       setState(() {
//
//                       });
//                     } , icon: Icon(Icons.delete))
//                   ],
//                 ),
//               ),
//             );
//           },);
//         }
//         else{
//           return Text("ERROR");
//         }
//       },),
//
//     );
//   }
// }
