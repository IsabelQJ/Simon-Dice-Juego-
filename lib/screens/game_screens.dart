import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/game_config.dart';
import '../widgets/simon_button.dart';

class SimonGamePage extends StatefulWidget {
  const SimonGamePage({super.key});

  @override
  State<SimonGamePage> createState() => _SimonGamePageState();
}

class _SimonGamePageState extends State<SimonGamePage> {
  // Variables de lógica
  List<int> gameSequence = [];
  List<int> userSequence = [];
  int score = 0;
  final player = AudioPlayer();
  bool isInputBlocked = false;
  int? activeIndex;

  // --- LÓGICA DEL JUEGO ---
  void _startGame() {
    setState(() {
      score = 0;
      gameSequence.clear();
      userSequence.clear();
      isInputBlocked = true;
    });
    Future.delayed(const Duration(seconds: 1), _nextRound);
  }

  void _nextRound() {
    setState(() {
      gameSequence.add(Random().nextInt(4));
      userSequence.clear();
    });
    _playSequence();
  }

  Future<void> _playSequence() async {
    setState(() {
      isInputBlocked = true;
    });

    for (int index in gameSequence) {
      int velocidad = max(100, 500 - (score * 20));
      await Future.delayed(Duration(milliseconds: velocidad));

      setState(() {
        activeIndex = index;
      });
      _playSound(index);
      await Future.delayed(const Duration(milliseconds: 300));
      setState(() {
        activeIndex = null;
      });
    }

    setState(() {
      isInputBlocked = false;
    });
  }

  void _handleTap(int index) {
    if (isInputBlocked) return;

    setState(() {
      activeIndex = index;
    });
    _playSound(index);

    Future.delayed(const Duration(milliseconds: 150), () {
      setState(() {
        activeIndex = null;
      });
    });

    userSequence.add(index);
    int currentStep = userSequence.length - 1;

    if (gameSequence[currentStep] == index) {
      if (userSequence.length == gameSequence.length) {
        setState(() {
          score++;
          isInputBlocked = true;
        });
        Future.delayed(const Duration(seconds: 1), _nextRound);
      }
    } else {
      _showGameOverDialog();
    }
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("¡Perdiste!"),
        content: Text("Tu puntuación final fue: $score"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _startGame();
            },
            child: const Text("Intentar de nuevo"),
          ),
        ],
      ),
    );
  }

  Future<void> _playSound(int index) async {
    await player.stop();
    // Usamos la lista de sonidos desde el Modelo
    await player.play(AssetSource('sounds/${GameConfig.soundFiles[index]}'));
  }

  // --- UI ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Simón Dice"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          if (orientation == Orientation.portrait) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildGameBoard(),
                  const SizedBox(height: 50),
                  _buildControlPanel(),
                ],
              ),
            );
          } else {
            return Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FittedBox(child: _buildGameBoard()),
                  _buildControlPanel(),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildGameBoard() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: 320,
          width: 320,
          decoration: BoxDecoration(
            color: Colors.grey[900],
            shape: BoxShape.circle,
          ),
          child: Column(
            children: [
              Expanded(
                child: Row(
                  children: [
                    // AQUÍ USAMOS TU NUEVO WIDGET SEPARADO
                    SimonButton(
                      index: 0,
                      colorBase: GameConfig.baseColors[0],
                      colorBright: GameConfig.brightColors[0],
                      isGlowing: activeIndex == 0,
                      onTap: () => _handleTap(0),
                    ),
                    SimonButton(
                      index: 1,
                      colorBase: GameConfig.baseColors[1],
                      colorBright: GameConfig.brightColors[1],
                      isGlowing: activeIndex == 1,
                      onTap: () => _handleTap(1),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    SimonButton(
                      index: 2,
                      colorBase: GameConfig.baseColors[2],
                      colorBright: GameConfig.brightColors[2],
                      isGlowing: activeIndex == 2,
                      onTap: () => _handleTap(2),
                    ),
                    SimonButton(
                      index: 3,
                      colorBase: GameConfig.baseColors[3],
                      colorBright: GameConfig.brightColors[3],
                      isGlowing: activeIndex == 3,
                      onTap: () => _handleTap(3),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Score Central
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.grey[850],
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black, width: 8),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "SCORE",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white54,
                    letterSpacing: 2,
                  ),
                ),
                Text(
                  "$score",
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildControlPanel() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (gameSequence.isEmpty)
          ElevatedButton.icon(
            onPressed: _startGame,
            icon: const Icon(Icons.play_arrow),
            label: const Text("INICIAR"),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              textStyle: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              shape: const StadiumBorder(),
            ),
          ),
        if (gameSequence.isNotEmpty &&
            Orientation.portrait == MediaQuery.of(context).orientation)
          const Text(
            "¡Memoriza!",
            style: TextStyle(color: Colors.white54, fontSize: 16),
          ),
      ],
    );
  }
}
