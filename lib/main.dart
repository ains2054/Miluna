import 'package:flutter/material.dart';
import 'package:flutter_pc/pages/LoginPage/login.dart';
import 'package:flutter_pc/pages/getStarted.dart';
import 'package:flutter_pc/pages/homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     debugShowCheckedModeBanner: false,
      home: GetStarted(),
      routes: {
        '/homepage':(context) => Homepage(),
        '/loginpage':(context) => Login(),
      },
    );
  }
}
