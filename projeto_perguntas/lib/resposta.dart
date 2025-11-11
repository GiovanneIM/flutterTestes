import 'package:flutter/material.dart';

class Resposta extends StatelessWidget {
  final String resposta;
  final void Function() aoPressionar;

  Resposta(this.resposta, this.aoPressionar);

  @override
  Widget build(BuildContext context) {
    return Container(
      // Largura do container
      width: double.infinity,

      // Filhos do container
      child: ElevatedButton(
        // Estilo do botão
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          overlayColor: Colors.blueAccent
        ),
      
        // Ao ser pressionado
        onPressed: aoPressionar,
      
        // Filhos do botão
        child: Text(resposta, textWidthBasis: null),
      ),
    );
  }
}
