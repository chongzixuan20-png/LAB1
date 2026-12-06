import 'package:flutter/material.dart';
import 'package:lab1/components/block.dart';
import 'package:lab1/screen/home.dart';

void main(){
  runApp(const ZX());
}

class ZX extends StatefulWidget{
     const ZX({super.key});

  @override
  State<ZX> createState() => _ZXState();
}

class _ZXState extends State<ZX> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: HomePage(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}