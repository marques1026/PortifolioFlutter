import 'package:flutter/material.dart';
import '../cores.dart';

class TituloSecao extends StatelessWidget {
  final String texto;
  const TituloSecao(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
  shaderCallback: (bounds) => LinearGradient(
    colors: [Colors.blue, Colors.purple, Colors.orange],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  ).createShader(bounds),
  child: Text(
    'Texto com Gradiente',
    style: TextStyle(
      fontSize: 40,
      fontWeight: FontWeight.bold,
      color: Colors.white, // A cor base precisa ser branca para o gradiente funcionar
    ),
  ),
);
  }
}

class TextoCorpo extends StatelessWidget {
  final String texto;
  final bool centralizado;
  const TextoCorpo(this.texto, {super.key, this.centralizado = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: const TextStyle(fontSize: 16, color: corTextoSecundario),
      textAlign: centralizado ? TextAlign.center : TextAlign.start,
    );
  }
}