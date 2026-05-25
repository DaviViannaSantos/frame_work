import 'package:flutter/material.dart';
import 'pages/tela_home.dart'; // Importa a tela principal

void main() {
  runApp(const MeuAppDeIcones());
}

class MeuAppDeIcones extends StatelessWidget {
  const MeuAppDeIcones({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meu App de Ícones',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          primary: Colors.blueAccent,
        ),
      ),
      home: const TelaHome(),
    );
  }
}