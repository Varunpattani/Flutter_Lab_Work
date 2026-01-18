// import 'package:demo/TEST1/enter_data.dart';
// import 'package:flutter/material.dart';
// import 'package:demo/Lab10/register.dart';
// import 'package:demo/demo/add_data.dart'; // CrudTest is where you input user details.
//
// class CrudOp extends StatefulWidget {
//   const CrudOp({super.key});
//
//   @override
//   State<CrudOp> createState() => _CrudOpState();
// }
//
// class _CrudOpState extends State<CrudOp> {
//   List<Map<String, dynamic>> userList = [];
//   bool isGrid = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Crud OP"),
//         backgroundColor: Colors.greenAccent,
//         actions: [
//           // Toggle between grid and list view
//           IconButton(
//             onPressed: () {
//               setState(() {
//                 isGrid = false;
//               });
//             },
//             icon: Icon(Icons.list),
//           ),
//           IconButton(
//             onPressed: () {
//               setState(() {
//                 isGrid = true;
//               });
//             },
//             icon: Icon(Icons.grid_3x3),
//           ),
//           // Add new user data
//           IconButton(
//             onPressed: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) {
//                 return EnterData(); // Navigate to CrudTest screen
//               })).then((value) {
//                 if (value != null) {
//                   setState(() {
//                     userList.add(value); // Add the new user data to the list
//                   });
//                 }
//               });
//             },
//             icon: Icon(Icons.add),
//           ),
//         ],
//       ),
//       body: isGrid
//           ? GridView.builder(
//         itemCount: userList.length,
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2, // Number of columns in the grid
//         ),
//         itemBuilder: (context, index) {
//           return Card(
//             margin: EdgeInsets.zero,
//             child: Column(
//               children: <Widget>[
//                 ListTile(
//                   title: Text(userList[index]['username']),
//                   subtitle: Text(
//                     'Age: ${userList[index]['age']} | City: ${userList[index]['city']}',
//                   ),
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     IconButton(
//                       icon: Icon(Icons.edit),
//                       onPressed: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (context) {
//                           return CrudTest(userData: userList[index]); // Pass the data to edit
//                         })).then((updatedValue) {
//                           if (updatedValue != null) {
//                             setState(() {
//                               userList[index] = updatedValue; // Update user data after editing
//                             });
//                           }
//                         });
//                       },
//                     ),
//                     IconButton(
//                       icon: Icon(Icons.delete),
//                       onPressed: () {
//
//                         setState(() {
//                           userList.removeAt(index); // Remove user from the list
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           );
//         },
//       )
//           : ListView.builder(
//         itemCount: userList.length,
//         itemBuilder: (context, index) {
//           return Card(
//             child: ListTile(
//               title: Text(userList[index]['username']),
//               subtitle: Text(
//                 'Age: ${userList[index]['age']} | City: ${userList[index]['city']}',
//               ),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   IconButton(
//                     icon: Icon(Icons.edit),
//                     onPressed: () {
//                       Navigator.push(context, MaterialPageRoute(builder: (context) {
//                         return CrudTest(userData: userList[index]); // Pass the data to edit
//                       })).then((updatedValue) {
//                         if (updatedValue != null) {
//                           setState(() {
//                             userList[index] = updatedValue; // Update user data after editing
//                           });
//                         }
//                       });
//                     },
//                   ),
//                   IconButton(
//                     icon: Icon(Icons.delete),
//                     onPressed: () {
//                       setState(() {
//                         userList.removeAt(index); // Remove user from the list
//                       });
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
