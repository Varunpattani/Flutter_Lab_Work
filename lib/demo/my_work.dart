import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Mywork extends StatefulWidget {
  const Mywork({super.key});

  @override
  State<Mywork> createState() => _MyworkState();
}

class _MyworkState extends State<Mywork> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _editingController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  List<String> user = [];
  String searchTerm = '';

  void addUser() {
    setState(() {
      if (_nameController.text.isNotEmpty) {
        user.add(_nameController.text);
      }
    });
  }

  void deleteUser(int index) {
    setState(() {
      user.removeAt(index);
    });
  }

  void editUser(int index) {
    setState(
          () {
        if (_editingController.text.isNotEmpty) {
          user[index] = _editingController.text;
        }
      },
    );
  }

  // Get filtered list based on search term
  List<String> getFilteredList() {
    if (searchTerm.isEmpty) {
      return user;
    }
    return user
        .where((item) => item.toLowerCase().contains(searchTerm.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final displayList = getFilteredList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Work"),
      ),
      body: Column(
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Enter name ',
              hintText: 'Enter your name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ),
          TextField(
            controller: _searchController,
            decoration: const InputDecoration(
                hintText: "enter search Text",
                labelText: "enter the search",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(16),
                  ),
                )),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    // Only update search term when button is pressed
                    searchTerm = _searchController.text;
                  });
                },
                child: const Text("search"),
              ),
              ElevatedButton(
                onPressed: () {
                  addUser();
                  _nameController.clear();
                },
                child: const Text("add"),
              ),
              if (searchTerm.isNotEmpty)
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      searchTerm = '';
                      _searchController.clear();
                    });
                  },
                  child: const Text("Clear Search"),
                ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: displayList.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text(displayList[index]),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                _editingController.text = displayList[index];
                                return CupertinoAlertDialog(
                                  content: Material(
                                    color: Colors.transparent,
                                    child: TextField(
                                      controller: _editingController,
                                    ),
                                  ),
                                  actions: [
                                    CupertinoDialogAction(
                                      onPressed: () {
                                        editUser(
                                            user.indexOf(displayList[index]));
                                        Navigator.pop(context);
                                      },
                                      child: const Text("yes"),
                                    ),
                                    CupertinoDialogAction(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: const Text("no"),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: const Icon(Icons.edit),
                        ),
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return CupertinoAlertDialog(
                                  title:
                                  const Text("are you sure want to delete"),
                                  actions: [
                                    CupertinoDialogAction(
                                      onPressed: () {
                                        deleteUser(
                                            user.indexOf(displayList[index]));
                                        Navigator.pop(context);
                                      },
                                      child: const Text("yes"),
                                    ),
                                    CupertinoDialogAction(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: const Text("no"),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: const Icon(Icons.delete_outline_sharp),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}