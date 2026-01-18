import 'package:flutter/material.dart';

class Lab122 extends StatelessWidget {
  const Lab122({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> cities = [
      "Ahmedabad",
      "Surat",
      "Vadodara",
      "Rajkot",
      "Bhavnagar",
      "Jamnagar",
      "Junagadh",
      "Gandhinagar",
      "Anand",
      "Nadiad",
      "Morbi",
      "Mehsana",
      "Navsari",
      "Vapi",
      "Bharuch",
      "Palanpur",
      "Porbandar",
      "Godhra",
      "Dahod",
      "Valsad"
    ];

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: Colors.red,
              width: double.maxFinite,
              height: 200,
            ),
            Container(
              child: ListView.builder(
                        itemCount: cities.length,
                        itemBuilder: (context, index) {
                        return Text(cities[index],style: TextStyle(fontSize: 20),);
                      },),
              color: Colors.purpleAccent,
              width: double.maxFinite,
              height: 200,

            ),
            Container(
              color: Colors.greenAccent,
              width: double.maxFinite,
              height: 200,

            ),
            Container(
              color: Colors.blueAccent,
              width: double.maxFinite,
              height: 200,

            ),
            Container(
              color: Colors.deepOrange,
              width: double.maxFinite,
              height: 200,

            )
          ],
        ),
      ),
    );
  }
}
