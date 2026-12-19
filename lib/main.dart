import 'package:flutter/material.dart';
import 'package:praktikum5/HomePage.dart';

void main() {
  runApp(const FoodApp());
}

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Foodie Menu',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF7B341E),
      ),
      home: const HomePage(),
    );
  }
}
