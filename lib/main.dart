import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pedra, Papel, Tesoura',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const TelaEscolha(),
    );
  }
}

class TelaEscolha extends StatelessWidget {
  const TelaEscolha({super.key});

  final List<Map<String, String>> opcoes = const [
    {'nome': 'Pedra', 'imagem': 'images/pedra.png'},
    {'nome': 'Papel', 'imagem': 'images/papel.png'},
    {'nome': 'Tesoura', 'imagem': 'images/tesoura.png'},
  ];

  String gerarEscolhaApp() {
    final random = Random();
    final escolhas = ['Pedra', 'Papel', 'Tesoura'];
    return escolhas[random.nextInt(3)];
  }

  String descobrirResultado(String jogador, String app) {
    if (jogador == app) {
      return 'Empate';
    }

    if ((jogador == 'Pedra' && app == 'Tesoura') ||
        (jogador == 'Papel' && app == 'Pedra') ||
        (jogador == 'Tesoura' && app == 'Papel')) {
      return 'Venceu';
    }

    return 'Perdeu';
  }

  String buscarImagemPorNome(String nome) {
    switch (nome) {
      case 'Pedra':
        return 'images/pedra.png';
      case 'Papel':
        return 'images/papel.png';
      case 'Tesoura':
        return 'images/tesoura.png';
      default:
        return 'images/padrao.png';
    }
  }

  void jogar(BuildContext context, String escolhaJogador) {
    String escolhaApp = gerarEscolhaApp();
    String resultado = descobrirResultado(escolhaJogador, escolhaApp);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaResultado(
          escolhaApp: escolhaApp,
          escolhaJogador: escolhaJogador,
          imagemApp: buscarImagemPorNome(escolhaApp),
          imagemJogador: buscarImagemPorNome(escolhaJogador),
          resultado: resultado,
        ),
      ),
    );
  }

  Widget botaoEscolha(BuildContext context, String nome, String imagem) {
    return GestureDetector(
      onTap: () => jogar(context, nome),
      child: CircleAvatar(
        radius: 38,
        backgroundColor: Colors.grey.shade200,
        child: Image.asset(imagem, width: 40, height: 40),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedra, Papel, Tesoura'),
        backgroundColor: Colors.redAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),
            CircleAvatar(
              radius: 55,
              backgroundColor: Colors.grey.shade200,
              child: Image.asset('images/padrao.png', width: 55, height: 55),
            ),
            const SizedBox(height: 15),
            const Text(
              'Escolha do APP',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 80),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: opcoes.map((opcao) {
                return botaoEscolha(context, opcao['nome']!, opcao['imagem']!);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class TelaResultado extends StatelessWidget {
  final String escolhaApp;
  final String escolhaJogador;
  final String imagemApp;
  final String imagemJogador;
  final String resultado;

  const TelaResultado({
    super.key,
    required this.escolhaApp,
    required this.escolhaJogador,
    required this.imagemApp,
    required this.imagemJogador,
    required this.resultado,
  });

  String imagemResultado() {
    if (resultado == 'Venceu') {
      return 'images/icons8-vitória-48.png';
    } else if (resultado == 'Perdeu') {
      return 'images/perder.png';
    } else {
      return 'images/icons8-aperto-de-mãos-100.png';
    }
  }

  String textoResultado() {
    if (resultado == 'Venceu') {
      return 'Você venceu';
    } else if (resultado == 'Perdeu') {
      return 'Você perdeu';
    } else {
      return 'Empate';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedra, Papel, Tesoura'),
        backgroundColor: Colors.redAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 55,
              backgroundColor: Colors.grey.shade200,
              child: Image.asset(imagemApp, width: 55, height: 55),
            ),
            const SizedBox(height: 12),
            const Text(
              'Escolha do APP',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            CircleAvatar(
              radius: 55,
              backgroundColor: Colors.grey.shade200,
              child: Image.asset(imagemJogador, width: 55, height: 55),
            ),
            const SizedBox(height: 12),
            const Text(
              'Sua Escolha',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 35),
            Image.asset(imagemResultado(), width: 80, height: 80),
            const SizedBox(height: 15),
            Text(
              textoResultado(),
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Jogar novamente',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
