import 'package:flutter/material.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _confirmarController = TextEditingController();
  String _mensagem = '';

  void _validar() {
    String nome = _nomeController.text;
    String email = _emailController.text;
    String senha = _senhaController.text;
    String confirmar = _confirmarController.text;

    setState(() {
      if (nome.isEmpty) {
        _mensagem = "Digite seu nome";
      } else if (email.isEmpty) {
        _mensagem = "Digite seu email";
      } else if (!email.contains('@')) {
        _mensagem = "Digite um email válido";
      } else if (senha.isEmpty) {
        _mensagem = "Digite sua senha";
      } else if (senha.length < 6) {
        _mensagem = "A senha precisa ter pelo menos 6 caracteres";
      } else if (confirmar != senha) {
        _mensagem = "As senhas não são iguais";
      } else {
        _mensagem = "Cadastro realizado com sucesso!";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cadastro")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.person),
          const Text("Criar Conta"),
          TextField(controller: _nomeController),
          TextField(controller: _emailController),
          TextField(controller: _senhaController),
          TextField(controller: _confirmarController),
          Text(_mensagem),
          ElevatedButton(
            onPressed: _validar,
            child: const Text("Cadastrar"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Voltar para Login"),
          ),
        ],
      ),
    );
  }
}