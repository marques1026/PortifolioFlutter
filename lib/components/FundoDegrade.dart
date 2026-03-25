
import 'package:flutter/material.dart';
import 'package:portfolio_app/tema.dart';

class FundoDegrade extends StatelessWidget {
  final Widget filho;

  const FundoDegrade({super.key, required this.filho});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Gradiente de fundo
        Container(
          decoration: const BoxDecoration(
            gradient: Cores.gradientePrincipal,
          ),
        ),

        Positioned(
          top: -100,
          right: -80,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Cores.roxo.withOpacity(0.15),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        Positioned(
          bottom: 100,
          left: -60,
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Cores.ciano.withOpacity(0.1),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // O conteúdo da tela fica por cima de tudo isso
        filho,
      ],
    );
  }
}