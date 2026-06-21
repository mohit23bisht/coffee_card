import 'package:flutter/material.dart';

class CoffeeHeader extends StatelessWidget {
  const CoffeeHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.brown[200],
      padding: const EdgeInsets.all(18),
      child: Text(
        'How I like my coffee..',
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}