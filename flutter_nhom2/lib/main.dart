import 'package:flutter/material.dart';
import 'package:flutter_nhom2/home_menu.dart';

void main() {
  runApp(const AppInitialization());
}

class AppInitialization extends StatelessWidget {
  const AppInitialization({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dự Án Flutter Tái Cấu Trúc',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple, useMaterial3: false),
      home: const HomeMenu(),
    );
  }
}
