import 'package:flutter/material.dart';

import './questionario.dart';
import './resultado.dart';

// FUNÇÃO MAIN
main() => runApp(PerguntaApp());

/*
Estado: São dados que influenciam como a interface é desenhada.

StatelessWidget:
  • Não possui estado interno.
  • Tudo que ele precisa para desenhar a UI vem de parâmetros externos (do construtor).
  • Se algo mudar, o Flutter recria o widget inteiro com novos valores.
  • Não existe variável que "muda" dentro dele.

StatefulWidget:
  • Possui um estado interno gerenciado pela classe State.
  • Esse estado pode mudar durante a execução do app.
  • Quando o estado muda → chamamos setState() → o Flutter redesenha a UI.
  • Ele pode reagir tanto a mudanças externas (parâmetros) quanto internas (variáveis de estado).
*/

// COMPONENTE RAIZ DA APLICAÇÃO
class PerguntaApp extends StatefulWidget {
  @override
  _PerguntaAppState createState() {
    return _PerguntaAppState();
  }
}

// Estado de PerguntaApp
class _PerguntaAppState extends State<PerguntaApp> {
  // Pontuação total do usuário
  var _pontuacaoTotal = 0;

  // Indíce da pergundo exibida
  var _perguntaSelecionada = 0;

  // Lista de perguntas
  final _perguntas = const [
    {
      'texto': 'Qual é a sua cor favorita?',
      'respostas': [
        {'texto': 'Azul', 'pontuacao': 10}, 
        {'texto': 'Vermlho', 'pontuacao': 5}, 
        {'texto': 'Amarelo', 'pontuacao': 3}, 
        {'texto': 'Verde', 'pontuacao': 1}],
    },
    {
      'texto': 'Qual é o seu animal favorito?',
      'respostas': [
      {'texto': 'Gato', 'pontuacao': 10}, 
      {'texto': 'Cachorro', 'pontuacao': 3}, 
      {'texto': 'Coelho', 'pontuacao': 5}, 
      {'texto': 'Papagaio', 'pontuacao': 1}],
    },
    {
      'texto': 'Qual é o seu jogo favorito?',
      'respostas': [
        {'texto': 'Mario', 'pontuacao': 10}, 
        {'texto': 'Sonic', 'pontuacao': 5}, 
        {'texto': 'PacMan', 'pontuacao': 3}, 
        {'texto': 'Pokémon', 'pontuacao': 1}],
    },
  ];

  // Função para responder uma pergunta
  void _responder(int pontuacao) {
    // Controlando a variável de estado
    if (temPerguntaSelecionada) {
      setState(() {
        _pontuacaoTotal += pontuacao;
        _perguntaSelecionada++;
      });
    }
  }

  // Função para reiniciar o questionário
  void _reiniciarQuestionario () {
    setState(() {
      _perguntaSelecionada = 0;
      _pontuacaoTotal = 0;
    });
  }

  // Booleano para controlar se ainda há perguntas a serem respondidas
  bool get temPerguntaSelecionada {
    return _perguntaSelecionada < _perguntas.length;
  }

  // MÉTODO BUILD
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        // AppBar (Header)
        appBar: AppBar(
          // Título do header
          title: Text(
            // Texto
            'Perguntas',

            // Estilo do texto
            style: TextStyle(
              // Cor do texto
              color: Colors.white,

              // Espessura do texto
              fontWeight: FontWeight.bold,
            ),
          ),

          // Cor de fundo do AppBar
          backgroundColor: Colors.deepPurple,

          // centraliza o conteúdo do AppBar
          centerTitle: true,
        ),

        // Corpo
        body: temPerguntaSelecionada
            ? Questionario(
                perguntas: _perguntas,
                perguntaSelecionada: _perguntaSelecionada,
                aoResponder: _responder,
              )
            : Resultado(_pontuacaoTotal, _reiniciarQuestionario),
      ),
    );
  }
}
