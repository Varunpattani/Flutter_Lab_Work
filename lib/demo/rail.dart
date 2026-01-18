// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(Rail());
// }
//
// class Rail extends StatefulWidget {
//   @override
//   State<Rail> createState() => _RailState();
// }
// bool isFavourite = false;
// class _RailState extends State<Rail> {
//   List<Map<String, dynamic>> userList = [
//     {
//       "fullName": "John Doe",
//       "email": "john.doe@example.com",
//       "mobile": "+1234567890",
//       "dob": "15-04-1995",
//       "city": "New York",
//       "gender": "Male",
//       "hobbies": "Reading, Traveling, Gaming",
//       "password": "password123",
//       "confirmPassword": "password123",
//       "isFav": true
//     },
//     {
//       "fullName": "Jane Smith",
//       "email": "jane.smith@example.com",
//       "mobile": "+1987654321",
//       "dob": "22-09-1992",
//       "city": "Los Angeles",
//       "gender": "Female",
//       "hobbies": "Cooking, Hiking, Yoga",
//       "password": "securePass@2025",
//       "confirmPassword": "securePass@2025",
//       "isFav": false
//     },
//     {
//       "fullName": "Alice Johnson",
//       "email": "alice.johnson@example.com",
//       "mobile": "+1122334455",
//       "dob": "10-11-1988",
//       "city": "Chicago",
//       "gender": "Female",
//       "hobbies": "Photography, Painting, Reading",
//       "password": "alicePassword2025",
//       "confirmPassword": "alicePassword2025",
//       "isFav": true
//     },
//     {
//       "fullName": "Bob Brown",
//       "email": "bob.brown@example.com",
//       "mobile": "+1555443322",
//       "dob": "03-02-1985",
//       "city": "San Francisco",
//       "gender": "Male",
//       "hobbies": "Cycling, Swimming, Music",
//       "password": "bobSecure123",
//       "confirmPassword": "bobSecure123",
//       "isFav": false
//     },
//     {
//       "fullName": "Charlie White",
//       "email": "charlie.white@example.com",
//       "mobile": "+1444556677",
//       "dob": "25-06-1990",
//       "city": "Miami",
//       "gender": "Male",
//       "hobbies": "Gaming, Coding, Running",
//       "password": "charliePass2025",
//       "confirmPassword": "charliePass2025",
//       "isFav": true
//     }
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xE5E5E5),
//       body: SafeArea(
//         child: Row(
//           children: [
//             NavigationMenu(),
//             ListView.builder(
//               itemCount: userList.where((user) => isFavourite ? user['isFav'] : true).toList().length, // Filtered list length
//               itemBuilder: (context, index) {
//                 var filteredList = userList.where((user) => isFavourite ? user['isFav'] : true).toList();
//                 return Card(
//                   margin: EdgeInsets.all(10),
//                   child: Padding(
//                     padding: const EdgeInsets.all(12.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Full Name with Age
//                         Text(
//                           'Full Name: ${filteredList[index]['fullName']} (${calculateAge(filteredList[index]['dob'])} years)',
//                           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                         ),
//                         Text('Email: ${filteredList[index]['email']}'),
//                         Text('Mobile: ${filteredList[index]['mobile']}'),
//                         Text('Date of Birth: ${filteredList[index]['dob']}'),
//                         Text('City: ${filteredList[index]['city']}'),
//                         Text('Gender: ${filteredList[index]['gender']}'),
//                         SizedBox(height: 10),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.end,
//                           children: [
//                             // Favorite Button
//                             IconButton(
//                               icon: Icon(
//                                 filteredList[index]['isFav'] ? Icons.favorite : Icons.favorite_border,
//                                 color: filteredList[index]['isFav'] ? Colors.red : null,
//                               ),
//                               onPressed: () {
//                                 setState(() {
//                                   filteredList[index]['isFav'] = !filteredList[index]['isFav'];
//                                 });
//                               },
//                             ),
//                             // Edit Button
//                             IconButton(
//                               icon: Icon(Icons.edit),
//                               onPressed: () {
//                                 Navigator.push(context, MaterialPageRoute(builder: (context) {
//                                   return AddEdit(userData: filteredList[index]); // Pass the data to edit
//                                 })).then((updatedValue) {
//                                   if (updatedValue != null) {
//                                     setState(() {
//                                       userList[userList.indexOf(filteredList[index])] = updatedValue; // Update the user data
//                                     });
//                                   }
//                                 });
//                               },
//                             ),
//                             // Delete Button
//                             IconButton(
//                               icon: Icon(Icons.delete),
//                               onPressed: () {
//                                 setState(() {
//                                   userList.removeAt(userList.indexOf(filteredList[index])); // Remove the user
//                                 });
//                               },
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class NavigationMenu extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 90, // Increased width for spacing
//       padding: EdgeInsets.symmetric(vertical: 24), // Added padding
//       color: Color(0xFF728E09),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           SizedBox(height: 100,),
//           RotatedBox(
//             quarterTurns: -1,
//             child: TextButton(
//               onPressed: () {
//                 Navigator.push(context, MaterialPageRoute(builder: (context) {
//                   return About();
//                 },));
//               },
//               child: Text(
//                 'About',
//                 style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 16,),
//               ),
//             ),
//           ),
//           SizedBox(height: 10),
//           RotatedBox(
//             quarterTurns: -1,
//             child: TextButton(
//               onPressed: () {
//                 Navigator.push(context, MaterialPageRoute(builder: (context) {
//                   return AddEdit();
//                 })).then((value) {
//                   if (value != null) {
//                     setState(() {
//                       userList.add(value);
//                     });
//                   }
//                 });
//               },
//               child: Text(
//                 'Add',
//                 style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 16,),
//               ),
//             ),
//           ),
//           SizedBox(height: 10),
//           RotatedBox(
//             quarterTurns: -1,
//             child: TextButton(
//               onPressed: () {
//                 isFavourite = true;
//               },
//               child: Text(
//                   'Favourite',
//                 style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 16,),
//               ),
//             ),
//           ),
//           SizedBox(height: 10),
//           RotatedBox(
//             quarterTurns: -1,
//             child: TextButton(
//               onPressed: () {
//                 isFavourite = false;
//               },
//               child: Text(
//                 'All',
//                 style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 16,),
//               ),
//             ),
//           ),
//           Spacer(),
//           IconButton(
//             icon: Icon(Icons.home, color: Colors.white, size: 30),
//             onPressed: () {},
//           ),
//           SizedBox(height: 16),
//         ],
//       ),
//     );
//   }
// }
