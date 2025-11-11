import 'package:flutter/material.dart';

class Resultado extends StatelessWidget {
  final int pontuacaoTotal;
  final void Function() reiniciarQuestionario;

  Resultado(this.pontuacaoTotal, this.reiniciarQuestionario);

  // Getter para a frase de resultado
  String get fraseResultado {
    if (pontuacaoTotal < 8) {
      return 'Parabéns!';
    } else if (pontuacaoTotal < 12) {
      return 'Você é bom!';
    } else if (pontuacaoTotal < 16) {
      return 'Impressionante';
    } else {
      return 'Maravilhoso!';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      // Eixo (reta horizontal) principal
      mainAxisAlignment: MainAxisAlignment.center,

      // Filhos do componente Column
      children: [
        Center(
          // Filho do componente Center
          child: Text(
            // Texto
            fraseResultado,

            // Estilo do texto
            style: TextStyle(fontSize: 28),
          ),
        ),

        TextButton(
          onPressed: reiniciarQuestionario,
          child: Text('Reiniciar?', style: TextStyle(fontSize: 18)),
        ),
      ],
    );
  }
}
