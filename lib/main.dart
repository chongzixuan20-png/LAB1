import 'package:flutter/material.dart';
import 'package:lab1/components/block.dart';
import 'package:lab1/screen/home.dart';
import 'package:lab1/screen/settings.dart';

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
  int _selectedIndex = 0;

  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
    });
  }

    // keeping track of the index (function using setState)
  void _onNavigationTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // private widget for the BottomNavigationBar
  BottomNavigationBar _bottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: _onNavigationTapped,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "home"),
        BottomNavigationBarItem(icon: Icon(Icons.star), label: "settings"),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: _selectedIndex == 0
          ? HomePage(
             isDarkMode: _themeMode == ThemeMode.dark,
             onToggleTheme: _toggleTheme,
             someBar: _bottomNavigationBar(),
            )
          : SettingsScreen(
            BottomNavigationBar: _bottomNavigationBar(),
            ), //add another page 
    );
  }
}