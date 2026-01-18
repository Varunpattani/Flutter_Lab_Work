import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final List<Widget> _pages = [
    Center(child: Text("Home Page - Different Data")),
    Center(child: Text("Search Page - Different Data")),
    Center(child: Text("Settings Page - Different Data")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Left Navigation Bar")),
      body: Row(
        children: [
          NavigationBar(
            currentIndex: _currentIndex,
            onItemTapped: _onItemTapped,
          ),
          Expanded(
            child: _pages[_currentIndex],
          ),
        ],
      ),
    );
  }
}

class NavigationBar extends StatelessWidget {
  final Function(int) onItemTapped;
  final int currentIndex;

  NavigationBar({required this.onItemTapped, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      color: Colors.blue,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedButton(
            isSelected: currentIndex == 0,
            onPressed: () => onItemTapped(0),
            icon: Icons.home,
          ),
          AnimatedButton(
            isSelected: currentIndex == 1,
            onPressed: () => onItemTapped(1),
            icon: Icons.search,
          ),
          AnimatedButton(
            isSelected: currentIndex == 2,
            onPressed: () => onItemTapped(2),
            icon: Icons.settings,
          ),
        ],
      ),
    );
  }
}

class AnimatedButton extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onPressed;
  final IconData icon;

  AnimatedButton({
    required this.isSelected,
    required this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: isSelected ? 70 : 50,
      height: isSelected ? 70 : 50,
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.blue,
        borderRadius: BorderRadius.circular(35),
      ),
      child: IconButton(
        icon: Icon(icon, color: isSelected ? Colors.blue : Colors.white),
        onPressed: onPressed,
      ),
    );
  }
}