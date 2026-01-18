import 'package:demo/prac/api_service.dart';
import 'package:flutter/material.dart';

class ApiCrudPrac extends StatefulWidget {
  ApiCrudPrac({super.key});

  @override
  State<ApiCrudPrac> createState() => _ApiCrudPracState();
}

class _ApiCrudPracState extends State<ApiCrudPrac> {
  ApiService api = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Api Testing Bytch",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepOrange,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddDialog();
        },
        child: Icon(Icons.add),
      ),
      body: FutureBuilder(
        future: api.getAllData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(snapshot.data![index]["name"]),
                  subtitle: Text(snapshot.data![index]["city"]),
                  trailing: SizedBox(
                    width: 100,
                    child: Row(
                      children: [
                        IconButton(
                            onPressed: () async {
                              await api.deleteData(snapshot.data![index]["id"]);
                              setState(() {});
                            },
                            icon: Icon(Icons.delete)),
                        IconButton(
                            onPressed: () {
                              _showEditDialog(snapshot.data![index]["id"]);
                              setState(() {});
                            },
                            icon: Icon(Icons.edit))
                      ],
                    ),
                  ),
                );
              },
            );
          } else {
            return Text("Some Error");
          }
        },
      ),
    );
  }

  void _showAddDialog() {
    TextEditingController namController = TextEditingController();
    TextEditingController cityController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(

          title: Text("Enter data"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namController,
                decoration: InputDecoration(label: Text("Enter name:")),
              ),
              TextField(
                controller: cityController,
                decoration: InputDecoration(label: Text("Enter city:")),
              )
            ],
          ),
          actions: [
            ElevatedButton(
                onPressed: () async {
                  String name = namController.text;
                  String city = cityController.text;
                  await api.addData({"name": name, "city": city});
                  setState(() {});
                  Navigator.of(context).pop();
                },
                child: Text("Submit"))
          ],
        );
      },
    );
  }

  void _showEditDialog(String id) {
    TextEditingController namController = TextEditingController();
    TextEditingController cityController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit data"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namController,
                decoration: InputDecoration(label: Text("Enter name:")),
              ),
              TextField(
                controller: cityController,
                decoration: InputDecoration(label: Text("Enter city:")),
              )
            ],
          ),
          actions: [
            ElevatedButton(
                onPressed: () async {
                  String name = namController.text;
                  String city = cityController.text;
                  await api.updateData(id,{"name": name, "city": city});
                  setState(() {});
                  Navigator.of(context).pop();
                },
                child: Text("Submit"))
          ],
        );
      },
    );
  }
}
