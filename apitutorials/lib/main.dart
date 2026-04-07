import 'package:flutter/material.dart';
import 'package:apitutorials/home_screen.dart';

void main() {
  runApp(homePage());
}

class homePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const HomeScreen(), debugShowCheckedModeBanner: false);
  }
}
