
import 'package:flutter/material.dart';
import 'package:portfolio_app/tema.dart';

class ChipHabilidade extends StatelessWidget {
  final String texto;
  final bool destaque; 

  const ChipHabilidade({
    super.key,
    required this.texto,
    this.destaque = false,
  });

  @override
  Widget build(BuildContext context) {
    if (destaque) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          gradient: Cores.gradientePrincipal,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          texto,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Cores.branco,
            letterSpacing: 0.5,
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Cores.roxo.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Cores.roxo.withOpacity(0.3)),
      ),
      child: Text(
        texto,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Cores.roxoClaro,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}