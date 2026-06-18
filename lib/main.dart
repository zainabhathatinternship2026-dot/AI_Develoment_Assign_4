import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const RecoveryApp());
}

class RecoveryApp extends StatelessWidget {
  const RecoveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mental Recovery',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const RecoveryPage(),
    );
  }
}

class RecoveryPage extends StatefulWidget {
  const RecoveryPage({super.key});

  @override
  State<RecoveryPage> createState() => _RecoveryPageState();
}

class _RecoveryPageState extends State<RecoveryPage> {
  final Random _random = Random();

  final List<String> _quotes = [
    "Healing is not linear, and that's okay.",
    "Every day is a new chance to begin again.",
    "Small steps forward are still progress.",
    "You have survived every difficult day so far.",
    "Rest is part of recovery, not a reward.",
    "Hope grows even in the quietest moments.",
    "Your strength is greater than your struggles.",
    "Be patient with yourself; growth takes time.",
    "One positive thought can change your whole day.",
    "You are worthy of peace, healing, and happiness."
  ];

  final List<Color> _pastelColors = [
    Color(0xFFFDE2E4), // Soft Pink
    Color(0xFFE2F0CB), // Light Green
    Color(0xFFDDEAF6), // Baby Blue
    Color(0xFFFFF1C1), // Soft Yellow
    Color(0xFFE8DFF5), // Lavender
    Color(0xFFD8F3DC), // Mint
    Color(0xFFFFE5D9), // Peach
    Color(0xFFE3F6F5), // Aqua
  ];

  late String _currentQuote;
  late Color _backgroundColor;

  @override
  void initState() {
    super.initState();
    _currentQuote = _quotes.first;
    _backgroundColor = _pastelColors.first;
  }

  void _generateHope() {
    setState(() {
      _currentQuote = _quotes[_random.nextInt(_quotes.length)];
      _backgroundColor =
      _pastelColors[_random.nextInt(_pastelColors.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      color: _backgroundColor,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.self_improvement,
                    size: 80,
                    color: Colors.black54,
                  ),
                  const SizedBox(height: 30),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Text(
                      _currentQuote,
                      key: ValueKey(_currentQuote),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: _generateHope,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Generate Hope',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}