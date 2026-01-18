import 'package:flutter/material.dart';

class Lab112 extends StatelessWidget {
  Lab112({super.key});

  List li = ['assets/demo.jpg','assets/Simple Blue Business Frame Background Wallpaper Image For Free Download - Pngtree.jpg','assets/demo.jpg','assets/Simple Blue Business Frame Background Wallpaper Image For Free Download - Pngtree.jpg'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.tealAccent,
        title: Text("Images",style: TextStyle(color: Colors.black),),
      ),
      body: GridView.builder(
        itemCount: li.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,crossAxisSpacing: 20,mainAxisSpacing: 20,childAspectRatio: 2),
        itemBuilder: (context, index) {
          return Container(
            child: Column(
              children: [
                Expanded(child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage(li[index]),fit: BoxFit.cover)
                  ),
                ))
              ],
            ),
          );
        },
      ),
    );
  }
}
