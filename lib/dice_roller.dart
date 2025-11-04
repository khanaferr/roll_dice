import 'dart:math';

import 'package:flutter/material.dart';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  int random = 1;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/dice-$random.png',
            width: 200,
            height: 200,
          ),
          TextButton(
            onPressed: () {
              setState(() {
                Random rand = Random();
                random = rand.nextInt(6) + 1;
              });
            },
            child: Text("Roll Dice"),
          ),
        ],
      ),
    );
  }
}
