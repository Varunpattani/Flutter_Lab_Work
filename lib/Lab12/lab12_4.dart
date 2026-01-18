import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Lab124 extends StatefulWidget {
  const Lab124({super.key});

  @override
  State<Lab124> createState() => _Lab124State();
}

class _Lab124State extends State<Lab124> {
  DateTime? selectedDate;
  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    String f1 = DateFormat("dd-mm-yyyy").format(now);
    return Scaffold(
        body: SingleChildScrollView(
      child: Column(
        children: [
          Text(
            now.toString(),
            style: TextStyle(fontSize: 100),
          ),
          Text(
            f1,
            style: TextStyle(fontSize: 100),
          ),
          Text(
            selectedDate.toString(),
            style: TextStyle(fontSize: 100),
          ),
          ElevatedButton(
              onPressed: () async {
                DateTime? date = await showDatePicker(
                    context: context,
                    initialDate: selectedDate  ,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(3000));

                if (date != null && selectedDate != date) {
                  setState(() {
                    selectedDate = date;
                  });
                }
              },
              child: Text("pick date"))
        ],
      ),
    ));
  }
}
