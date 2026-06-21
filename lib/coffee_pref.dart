import 'package:coffee_card_test/shared/styled_button.dart';
import 'package:coffee_card_test/shared/styled_text.dart';
import 'package:flutter/material.dart';

class CoffeePref extends StatefulWidget {
  const CoffeePref({super.key});

  @override
  State<CoffeePref> createState() => _CoffeePrefState();
}

class _CoffeePrefState extends State<CoffeePref> {
  int strength = 1;

  int sugar = 0;

  void _incrementStrength() {
    setState(() {
      strength = strength < 5 ? strength + 1 : 1;
    });
  }

  void _incrementSugar() {
    setState(() {
      sugar = sugar < 5 ? sugar + 1 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      color: Colors.brown[100],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            children: [
              StyledText('Strength:'),
              for (int i = 0; i < strength; i++)
              Image.asset(
                'assets/img/coffee_bean.png',
                width: 25,
                color: Colors.brown[100],
                colorBlendMode: BlendMode.multiply,
              ),
              Expanded(child: SizedBox()),
              
             StyledButton(
                onPressed: _incrementStrength,
                child: Text('+'),
              ),
            ],
          ),
          Row(
            children: [
              StyledText('Sugar:'),
              if(sugar == 0)
              StyledText(' No Sugar'),
              for (int i = 0; i < sugar; i++)
              Image.asset(
                'assets/img/sugar_cube.png',
                width: 25,
                color: Colors.brown[100],
                colorBlendMode: BlendMode.multiply,
              ),
              Expanded(child: SizedBox()),

              StyledButton(
                onPressed: _incrementSugar,
                child: Text('+'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
