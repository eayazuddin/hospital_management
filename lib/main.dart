import 'package:flutter/material.dart';
import 'Views/home_screen.dart';
import 'controller/appointment_Controller.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final DataRepository repo = DataRepository();

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hospital Management',
      home: HomeScreen(repo: repo),
    );
  },
}
