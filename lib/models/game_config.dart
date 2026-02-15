import 'package:flutter/material.dart';

class GameConfig {
  static final List<Color> baseColors = [
    Colors.green[800]!, // 0
    Colors.red[800]!, // 1
    Colors.yellow[800]!, // 2
    Colors.blue[800]!, // 3
  ];

  static final List<Color> brightColors = [
    Colors.greenAccent,
    const Color.fromARGB(255, 255, 40, 40),
    Colors.yellowAccent,
    const Color.fromARGB(255, 42, 120, 255),
  ];

  static final List<String> soundFiles = ['1.mp3', '2.mp3', '3.mp3', '4.mp3'];
}
