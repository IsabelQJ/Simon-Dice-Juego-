import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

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

class SimonGamePage extends StatefulWidget {
  const SimonGamePage({super.key});

  @override
  State<SimonGamePage> createState() => _SimonGamePageState();
}

class _SimonGamePageState extends State<SimonGamePage> {
  List<int> gameSequence = []; // La secuencia correcta
  List<int> userSequence = []; // Lo que el usuario lleva tocado
  int score = 0;
  final player = AudioPlayer();

  bool isInputBlocked = false;

  int? activeIndex;

  final List<Color> baseColors = [
    Colors.green[800]!, // 0
    Colors.red[800]!, // 1
    Colors.yellow[800]!, // 2
    Colors.blue[800]!, // 3
  ];

  final List<Color> brightColors = [
    Colors.greenAccent,
    const Color.fromARGB(255, 255, 40, 40),
    Colors.yellowAccent,
    const Color.fromARGB(255, 42, 120, 255),
  ];

  void _startGame() {
    setState(() {
      score = 0;
      gameSequence.clear();
      userSequence.clear();
      isInputBlocked = true;
    });
    // Pequeña pausa antes de empezar la primera ronda
    Future.delayed(const Duration(seconds: 1), _nextRound);
  }

  void _nextRound() {
    // 1. Agregamos un nuevo color random (0 al 3)
    setState(() {
      gameSequence.add(Random().nextInt(4));
      userSequence.clear(); // Limpiamos lo del usuario para la nueva ronda
    });

    // 2. Reproducimos la secuencia completa (Brillo Automático)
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

      // a. Reproducimos el sonido correspondiente
      _playSound(index);

      // c. Mantenemos encendido un momento (el "flash")
      await Future.delayed(const Duration(milliseconds: 300));

      // d. Apagamos
      setState(() {
        activeIndex = null;
      });
    }

    // Al terminar el bucle, desbloqueamos para que el usuario juegue
    setState(() {
      isInputBlocked = false;
    });
  }

  void _handleTap(int index) {
    if (isInputBlocked) return; // Si está bloqueado, ignoramos el tap

    setState(() {
      activeIndex = index;
    });

    _playSound(index);

    Future.delayed(const Duration(milliseconds: 150), () {
      setState(() {
        activeIndex = null;
      });
    });

    // Lógica de comparación
    userSequence.add(index);

    // Verificamos el último paso
    int currentStep = userSequence.length - 1;

    if (gameSequence[currentStep] == index) {
      // ¡Correcto!
      if (userSequence.length == gameSequence.length) {
        // Terminó la ronda completa
        setState(() {
          score++;
          isInputBlocked = true; // Bloqueamos momentáneamente
        });
        // Siguiente ronda en 1 segundo
        Future.delayed(const Duration(seconds: 1), _nextRound);
      }
    } else {
      // ¡Error! Game Over
      _showGameOverDialog();
    }
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // Obliga a usar los botones
      builder: (context) => AlertDialog(
        title: const Text("¡Perdiste!"),
        content: Text("Tu puntuación final fue: $score"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _startGame(); // Reiniciar
            },
            child: const Text("Intentar de nuevo"),
          ),
        ],
      ),
    );
  }

  Future<void> _playSound(int index) async {
    List<String> sonidos = ['1.mp3', '2.mp3', '3.mp3', '4.mp3'];

    await player.stop();

    await player.play(AssetSource('sounds/${sonidos[index]}'));
  }

  // --- INTERFAZ GRÁFICA (UI) ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Fondo negro para que resalte
      appBar: AppBar(
        title: const Text("Simón Dice"),
        centerTitle: true,
        backgroundColor: Colors.transparent, // AppBar transparente
      ),
      body: Center(
        child: Column(
          // <--- Regresamos la Columna para poner cosas verticales
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. EL JUEGO (El círculo completo)
            Stack(
              alignment: Alignment.center,
              children: [
                // Base del Tablero
                Container(
                  height: 320,
                  width: 320,
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    shape: BoxShape.circle,
                  ),
                  child: Column(
                    children: [
                      // Mitad Arriba
                      Expanded(
                        child: Row(
                          children: [
                            _buildQuarterButton(0, Colors.green), // Arriba-Izq
                            _buildQuarterButton(1, Colors.red), // Arriba-Der
                          ],
                        ),
                      ),
                      // Mitad Abajo
                      Expanded(
                        child: Row(
                          children: [
                            _buildQuarterButton(2, Colors.yellow), // Abajo-Izq
                            _buildQuarterButton(3, Colors.blue), // Abajo-Der
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // El Centro (Puntaje)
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
            ),

            const SizedBox(height: 50), // Espacio entre el círculo y el botón
            // 2. EL BOTÓN DE INICIAR (¡Aquí está de regreso!)
            // Solo lo mostramos si el juego no ha empezado o si perdiste
            if (gameSequence.isEmpty)
              ElevatedButton.icon(
                onPressed: _startGame,
                icon: const Icon(Icons.play_arrow),
                label: const Text("INICIAR JUEGO"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  backgroundColor: Colors.white, // Botón blanco
                  foregroundColor: Colors.black, // Texto negro
                  shape: const StadiumBorder(), // Bordes redonditos
                ),
              ),

            // Si el juego está corriendo, podemos poner un mensajito o nada
            if (gameSequence.isNotEmpty)
              const Text(
                "¡Memoriza!",
                style: TextStyle(color: Colors.white54, fontSize: 16),
              ),
          ],
        ),
      ),
    );
  }

  // Widget helper para crear los botones de colores
  Widget _buildQuarterButton(int index, MaterialColor colorBase) {
    bool isGlowing = (activeIndex == index);

    BorderRadius geometry;
    switch (index) {
      case 0:
        geometry = const BorderRadius.only(topLeft: Radius.circular(150));
        break;
      case 1:
        geometry = const BorderRadius.only(topRight: Radius.circular(150));
        break;
      case 2:
        geometry = const BorderRadius.only(bottomLeft: Radius.circular(150));
        break;
      case 3:
        geometry = const BorderRadius.only(bottomRight: Radius.circular(150));
        break;
      default:
        geometry = BorderRadius.zero;
    }

    return Expanded(
      child: GestureDetector(
        onTap: () => _handleTap(index),
        child: Container(
          margin: const EdgeInsets.all(5), // Espacio entre rebanadas
          decoration: BoxDecoration(
            // Si brilla usa el acento, si no, el color oscuro (shade800)
            color: isGlowing ? colorBase.shade400 : colorBase.shade800,
            borderRadius: geometry, // Aquí aplicamos la forma de rebanada
          ),
        ),
      ),
    );
  }
}
