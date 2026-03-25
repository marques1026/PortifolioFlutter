// componentes/titulo_secao.dart
// Um título de seção com um toque visual diferente.
// Usado em todas as telas para manter consistência.

import 'package:flutter/material.dart';
import 'package:portfolio_app/tema.dart';

class TituloSecao extends StatelessWidget {
  final String titulo;
  final String? subtitulo;

  const TituloSecao({
    super.key,
    required this.titulo,
    this.subtitulo,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 3,
          decoration: BoxDecoration(
            gradient: Cores.gradientePrincipal,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          titulo,
          style: Theme.of(context).textTheme.displayLarge,
        ),
        if (subtitulo != null) ...[
          const SizedBox(height: 6),
          Text(
            subtitulo!,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ],
    );
  }
}