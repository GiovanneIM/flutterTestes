import 'package:flutter/material.dart';

class Questao extends StatelessWidget {
  final String texto;

  Questao(this.texto);

  @override
  Widget build(BuildContext context) {
    return Container(
      // Largura do container (Ocupando 100%)
      width: double.infinity,

      //Margem
      margin: EdgeInsets.all(20),

      // Widgets filhos do Container
      child: Text(
        texto,
        style: TextStyle(fontSize: 28),
        textAlign: TextAlign.center,
      ),
    );
  }
}
