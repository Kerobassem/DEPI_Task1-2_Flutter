import 'package:flutter/material.dart';
// import 'home_screen.dart';
import 'best_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Talabat Like App', home: const BestScreen());
  }
}
