import'package:flutter/material.dart';
// import'package:counter_app/pages/home.dart';
import'package:counter_app/pages/mainscreen.dart';


class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      // home: Home(),
      home: MainScreen(),
    );
  }
}