import 'package:demo/Lab10/register.dart';
import 'package:demo/Lab9/home.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class Lab10 extends StatefulWidget {
  Lab10({super.key});

  @override
  State<Lab10> createState() => _Lab10State();
}

class _Lab10State extends State<Lab10> {
  TextEditingController usercon = TextEditingController();
  bool isVisible = false;
  TextEditingController passcon = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    Home(), // Home screen
    Center(child: Text("Likes Screen")), // Placeholder for Likes
    Center(child: Text("Search Screen")), // Placeholder for Search
    Register(), // Profile screen (register page as example)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: Text(
          "Login Page",
          style: TextStyle(fontSize: 35, color: Colors.white),
        ),
      ),
      body: _selectedIndex == 0 ? _buildLoginForm() : _screens[_selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: GNav(
          rippleColor: Colors.grey[800]!,
          hoverColor: Colors.grey[700]!,
          haptic: true,
          tabBorderRadius: 15,
          tabActiveBorder: Border.all(color: Colors.black, width: 1),
          curve: Curves.easeOutExpo,
          duration: Duration(milliseconds: 900),
          gap: 8,
          activeColor: Colors.purple,
          iconSize: 24,
          tabBackgroundColor: Colors.purple.withOpacity(0.1),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          tabs: [
            GButton(icon: Icons.home, text: 'Home'),
            GButton(icon: Icons.favorite_border, text: 'Likes'),
            GButton(icon: Icons.search, text: 'Search'),
            GButton(icon: Icons.person, text: 'Profile'),
          ],
          selectedIndex: _selectedIndex,
          onTabChange: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 10),
            TextFormField(
              controller: usercon,
              decoration: InputDecoration(label: Text("Enter Username: ")),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter a valid Username";
                } else if (value.length < 5) {
                  return "Length must be greater than 5!";
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: passcon,
              decoration: InputDecoration(
                label: Text("Enter Password: "),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isVisible = !isVisible;
                    });
                  },
                  icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off),
                ),
              ),
              obscureText: !isVisible,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter a valid Password";
                } else if (value.length < 8) {
                  return "Length must be greater than 8!";
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  setState(() {
                    _selectedIndex = 1; // Navigate to Likes screen after login
                  });
                }
              },
              child: Text("Login"),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Not Registered?"),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _selectedIndex = 3; // Navigate to Profile/Register screen
                    });
                  },
                  child: Text("Register here!"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
