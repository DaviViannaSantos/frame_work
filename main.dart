import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaLogin(),
    );
  }
}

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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.login),
            const Text("Login"),
            const Text("Insira seus dados para entrar"),
            TextField(controller: _emailController, decoration: const InputDecoration(hintText: 'Email')),
            TextField(controller: _senhaController, decoration: const InputDecoration(hintText: 'Senha')),
            Text(_mensagemErro, style: const TextStyle(color: Colors.red)),
            ElevatedButton(onPressed: _validar, child: const Text("Entrar")),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const TelaCadastro()));
              },
              child: const Text("Criar conta"),
            ),
          ],
        ),
      ),
    );
  }
}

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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person),
            const Text("Criar Conta"),
            TextField(controller: _nomeController, decoration: const InputDecoration(hintText: 'Nome')),
            TextField(controller: _emailController, decoration: const InputDecoration(hintText: 'Email')),
            TextField(controller: _senhaController, decoration: const InputDecoration(hintText: 'Senha')),
            TextField(controller: _confirmarController, decoration: const InputDecoration(hintText: 'Confirmar Senha')),
            Text(_mensagem, style: const TextStyle(color: Colors.red)),
            ElevatedButton(onPressed: _validar, child: const Text("Cadastrar")),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Voltar para Login"),
            ),
          ],
        ),
      ),
    );
  }
}

class TelaHome extends StatelessWidget {
  const TelaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home"), automaticallyImplyLeading: false),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home),
            const Text("Bem-vindo!"),
            const Text("Login realizado com sucesso."),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Sair"),
            ),
          ],
        ),
      ),
    );
  }
}