import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(items: [
        //homepage
        BottomNavigationBarItem(icon: Icon(Icons.home),
        label: 'Home'),
       
        //settings
      BottomNavigationBarItem(icon: Icon(Icons.settings),
        label: 'Settings'),
        //profile
        BottomNavigationBarItem(icon: Icon(Icons.person),
        label: 'Profile'),
      ]),
    );
  }
}