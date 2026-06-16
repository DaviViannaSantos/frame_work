import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MoodApp());
}

class MoodApp extends StatelessWidget {
  const MoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mood App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MoodHomeScreen(),
    );
  }
}

class MoodData {
  final String name;
  final String text;
  final String extraMessage;
  final IconData icon;
  final Color color;
  final double size;
  final double borderRadius;
  final String sceneType;

  const MoodData({
    required this.name,
    required this.text,
    required this.extraMessage,
    required this.icon,
    required this.color,
    required this.size,
    required this.borderRadius,
    required this.sceneType,
  });
}

class MoodHomeScreen extends StatefulWidget {
  const MoodHomeScreen({super.key});

  @override
  State<MoodHomeScreen> createState() => _MoodHomeScreenState();
}

class _MoodHomeScreenState extends State<MoodHomeScreen> {
  final List<MoodData> _moods = [
    const MoodData(
      name: 'Feliz',
      text: 'Hoje estou feliz!',
      extraMessage: 'Que bom ver essa energia positiva! Sorria para o mundo!',
      icon: Icons.sentiment_very_satisfied_rounded,
      color: Colors.amber,
      size: 180.0,
      borderRadius: 40.0,
      sceneType: 'feliz',
    ),
    const MoodData(
      name: 'Calmo',
      text: 'Momento de tranquilidade.',
      extraMessage: 'Respire fundo. Sinta a paz e o controle do seu momento.',
      icon: Icons.cloud_queue_rounded,
      color: Colors.lightBlue,
      size: 140.0,
      borderRadius: 100.0,
      sceneType: 'calmo',
    ),
    const MoodData(
      name: 'Animado',
      text: 'Energia total!',
      extraMessage: 'Você está imparável hoje! Vá e conquiste seus objetivos!',
      icon: Icons.bolt_rounded,
      color: Colors.orangeAccent,
      size: 220.0,
      borderRadius: 16.0,
      sceneType: 'animado',
    ),
  ];

  int? _currentMoodIndex;
  bool _showExtraAndScene = false;

  void _selectMood(int index) {
    setState(() {
      _showExtraAndScene = false;
      _currentMoodIndex = index;
    });

    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        setState(() {
          _showExtraAndScene = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasSelected = _currentMoodIndex != null;
    final currentMood = hasSelected ? _moods[_currentMoodIndex!] : null;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Mood App',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Como você está se sentindo agora? Escolha um humor abaixo.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(_moods.length, (index) {
                    final isSelected = _currentMoodIndex == index;
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSelected ? _moods[index].color : Colors.grey[200],
                        foregroundColor: isSelected ? Colors.white : Colors.black87,
                        elevation: isSelected ? 4 : 1,
                      ),
                      onPressed: () => _selectMood(index),
                      child: Text(_moods[index].name),
                    );
                  }),
                ),
                const SizedBox(height: 40),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOutBack,
                  width: currentMood?.size ?? 120.0,
                  height: currentMood?.size ?? 120.0,
                  decoration: BoxDecoration(
                    color: currentMood?.color ?? Colors.grey[300],
                    borderRadius: BorderRadius.circular(currentMood?.borderRadius ?? 20.0),
                    boxShadow: [
                      BoxShadow(
                        color: (currentMood?.color ?? Colors.grey).withOpacity(0.4),
                        blurRadius: 15,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      currentMood?.icon ?? Icons.emoji_emotions_outlined,
                      size: (currentMood?.size ?? 120.0) * 0.45,
                      color: hasSelected ? Colors.white : Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  currentMood?.text ?? 'Selecione um humor acima!',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                AnimatedOpacity(
                  opacity: _showExtraAndScene ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: (currentMood?.color ?? Colors.transparent).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      currentMood?.extraMessage ?? '',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                AnimatedOpacity(
                  opacity: _showExtraAndScene ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: _buildScene(currentMood?.sceneType),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScene(String? type) {
    if (type == null) return const SizedBox.shrink();

    return Container(
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (type == 'feliz') ...[
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 2 * math.pi),
                duration: const Duration(seconds: 6),
                child: const Icon(Icons.wb_sunny_rounded, color: Colors.amber, size: 80),
                builder: (context, value, child) {
                  return Transform.rotate(
                    angle: value,
                    child: child,
                  );
                },
              ),
              const Positioned(top: 20, left: 40, child: Icon(Icons.star, color: Colors.amberAccent, size: 20)),
              const Positioned(bottom: 20, right: 40, child: Icon(Icons.star, color: Colors.amberAccent, size: 20)),
            ],
            if (type == 'calmo') ...[
              TweenAnimationBuilder<double>(
                tween: Tween(begin: -50.0, end: 250.0),
                duration: const Duration(seconds: 8),
                builder: (context, value, child) {
                  return Stack(
                    children: [
                      Positioned(
                        left: value,
                        top: 30,
                        child: Icon(Icons.cloud, color: Colors.blue[100], size: 50),
                      ),
                      Positioned(
                        right: value - 50,
                        bottom: 30,
                        child: Icon(Icons.cloud, color: Colors.blue[50], size: 60),
                      ),
                    ],
                  );
                },
              ),
            ],
            if (type == 'animado') ...[
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.8, end: 1.2),
                duration: const Duration(milliseconds: 500),
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.bolt, color: Colors.orange, size: 45),
                        Icon(Icons.flash_on, color: Colors.amber, size: 60),
                        Icon(Icons.bolt, color: Colors.orange, size: 45),
                      ],
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}