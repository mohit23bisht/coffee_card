import 'package:coffee_card_test/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: const Home()));
}

class Sandbox extends StatelessWidget {
  const Sandbox({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Coffee Card Test',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.brown[700],
        centerTitle: true,
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(height: 50, width: 20, color: Colors.red),
          Container(height: 50, width: 50, color: Colors.lightGreen),
          Container(height: 50, width: 80, color: Colors.blue),
        ],
      ),
    );
  }
}
