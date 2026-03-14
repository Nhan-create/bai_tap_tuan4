import 'package:flutter/material.dart';
import 'screens/main_screen.dart';
import 'screens/co_so_vc_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HUIT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF1a3a6b)),
      home: const MainScreen(),
    );
  }
}