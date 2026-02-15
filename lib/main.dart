import 'package:flutter/material.dart';
import 'screens/game_screens.dart';

void main() {
  runApp(const SimonDiceApp());
}

class SimonDiceApp extends StatelessWidget {
  const SimonDiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const SimonGamePage(),
    );
  }
}
