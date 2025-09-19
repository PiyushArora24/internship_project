import 'package:flutter/material.dart';
import 'package:internship_project/loginpage.dart';
import 'package:internship_project/registerpage.dart';

void main()  {

  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: login(

      ),
    );
  }
}

