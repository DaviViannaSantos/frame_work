import 'package:flutter/material.dart';
import '../widgets/card_icone.dart'; // Importa o seu widget customizado

class TelaHome extends StatefulWidget {
  const TelaHome({super.key});

  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {
  // Variável que armazena o texto que muda dinamicamente na tela
  String mensagem = 'Clique em um botão para interagir';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu App de Ícones'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Área fixa no topo para mostrar a mensagem atualizada via setState
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              mensagem,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ),
          // Lista com os 4 Cards utilizando o mesmo componente reaproveitado
          Expanded(
            child: ListView(
              children: [
                CardIcone(
                  icone: Icons.person,
                  titulo: 'Perfil',
                  descricao: 'Gerencie suas informações pessoais e foto de perfil.',
                  textoBotao: 'Acessar Perfil',
                  cor: Colors.blue,
                  aoClicar: () {
                    setState(() {
                      mensagem = 'Você clicou em Perfil';
                    });
                  },
                ),
                CardIcone(
                  icone: Icons.settings,
                  titulo: 'Configurações',
                  descricao: 'Ajuste as preferências, notificações e privacidade.',
                  textoBotao: 'Abrir Ajustes',
                  cor: Colors.orange,
                  aoClicar: () {
                    setState(() {
                      mensagem = 'Você clicou em Configurações';
                    });
                  },
                ),
                CardIcone(
                  icone: Icons.favorite,
                  titulo: 'Favoritos',
                  descricao: 'Visualize seus itens e postagens salvos por você.',
                  textoBotao: 'Ver Favoritos',
                  cor: Colors.red,
                  aoClicar: () {
                    setState(() {
                      mensagem = 'Você clicou em Favoritos';
                    });
                  },
                ),
                CardIcone(
                  icone: Icons.help_outline,
                  titulo: 'Ajuda',
                  descricao: 'Precisa de suporte? Converse com nossa equipe técnica.',
                  textoBotao: 'Obter Suporte',
                  cor: Colors.green,
                  aoClicar: () {
                    setState(() {
                      mensagem = 'Você clicou em Ajuda';
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      // Desafio extra: Botão flutuante que reseta ou altera a mensagem
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            mensagem = 'Mensagem resetada pelo botão flutuante!';
          });
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}