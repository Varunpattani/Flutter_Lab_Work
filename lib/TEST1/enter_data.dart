import 'package:flutter/material.dart';

class EnterData extends StatefulWidget {
  final Map<String, dynamic>? userData;  // Optional data for editing

  EnterData({super.key, this.userData});

  @override
  State<EnterData> createState() => _EnterDataState();
}

class _EnterDataState extends State<EnterData> {
  TextEditingController userCon = TextEditingController();
  TextEditingController ageCon = TextEditingController();
  TextEditingController cityCon = TextEditingController();
  GlobalKey<FormState> _EnterDataForm = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.userData != null) {
      // If editing, pre-fill the fields with the existing data
      userCon.text = widget.userData!['username'];
      ageCon.text = widget.userData!['age'];
      cityCon.text = widget.userData!['city'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: Text(
          widget.userData != null ? "Edit Details" : "Enter Details",
          style: TextStyle(fontSize: 35, color: Colors.white),
        ),
      ),
      body: Form(
        key: _EnterDataForm,
        child: Column(
          children: [
            SizedBox(height: 15),
            TextFormField(

              controller: userCon,
              decoration: InputDecoration(label: Text("Enter Username : ")),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter valid username";
                } else if (value.length < 5) {
                  return "Length must be greater than 5";
                }
              },
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: ageCon,
              decoration: InputDecoration(label: Text("Enter Age : ")),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Age is Empty!";
                } else if (value.length < 1) {
                  return "Age must be a valid number!";
                }
              },
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: cityCon,
              decoration: InputDecoration(label: Text("Enter City : ")),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "City is Empty";
                } else if (value.length < 3) {
                  return "City incorrect";
                }
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_EnterDataForm.currentState!.validate()) {
                  Map<String, dynamic> userData = {
                    'username': userCon.text,
                    'age': ageCon.text,
                    'city': cityCon.text,
                  };
                  Navigator.of(context).pop(userData);  // Return the data to the previous screen
                }
              },
              child: Text(widget.userData != null ? "Update Data" : "Add Data"),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
