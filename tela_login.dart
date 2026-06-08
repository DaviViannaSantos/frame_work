import 'package:flutter/material.dart';
import 'tela_cadastro.dart';
import 'tela_home.dart';

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  String _mensagemErro = '';

  void _validar() {
    String email = _emailController.text;
    String senha = _senhaController.text;

    setState(() {
      if (email.isEmpty) {
        _mensagemErro = "Digite seu email";
      } else if (!email.contains('@')) {
        _mensagemErro = "Digite um email válido";
      } else if (senha.isEmpty) {
        _mensagemErro = "Digite sua senha";
      } else {
        _mensagemErro = '';
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const TelaHome()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.login),
          const Text("Login"),
          const Text("Insira seus dados para entrar"),
          TextField(controller: _emailController),
          TextField(controller: _senhaController),
          Text(_mensagemErro),
          ElevatedButton(
            onPressed: _validar,
            child: const Text("Entrar"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaCadastro()),
              );
            },
            child: const Text("Criar conta"),
          ),
        ],
      ),
    );
  }
}