import 'package:all_wid/presentation/screens/forms/radio.dart';
import 'package:all_wid/presentation/screens/forms/text.dart';
import 'package:flutter/material.dart';

class FormsScreen extends StatefulWidget {
  const FormsScreen({super.key});

  @override
  State<FormsScreen> createState() => _FormsScreenState();
}

class _FormsScreenState extends State<FormsScreen> {
  int _selectedIndex = 0;
  static const List<Widget> _pages = <Widget>[RadioScreen(), TextScreen()];

  void _onItem(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forms"),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItem,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.radio), label: 'Radios'),
          BottomNavigationBarItem(
              icon: Icon(Icons.text_decrease), label: 'Text'),
        ],
      ),
    );
  }
}
