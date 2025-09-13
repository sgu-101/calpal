import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: Text('Welcome to CalPal! 🌱\nYour avatar will grow here.', textAlign: TextAlign.center),
      ),
    );
  }
}
