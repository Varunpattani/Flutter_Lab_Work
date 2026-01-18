import 'package:flutter/material.dart';

import 'database.dart';


class Lab162 extends StatefulWidget {
  const Lab162({super.key});

  @override
  State<Lab162> createState() => _Lab162State();
}

class _Lab162State extends State<Lab162> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    selectState();
  }

  MyDB db = new MyDB();

  void selectState() async {
    // await db.addState();
    // List<Map<String,dynamic>> list =await db.selectAllState();
    // print(list);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: FutureBuilder(
          future: db.selectAllState(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasData) {
              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(snapshot.data![index]["state_name"]),
                  );
                },
              );
            } else {
              return Text("Error");
            }
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                TextEditingController state = TextEditingController();
                return AlertDialog(
                  title: Text("Add"),
                  content: TextField(
                    controller: state,
                  ),
                  actions: [
                    ElevatedButton(
                        onPressed: () async {
                          await db.addState({"state_name": state.text});
                          Navigator.of(context).pop();
                        },
                        child: Text("Add"))
                  ],
                );
              },
            ).then(
              (value) {
                setState(() {

                });
              },
            );
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
