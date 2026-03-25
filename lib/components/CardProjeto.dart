// lib/components/CardProjeto.dart
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:portfolio_app/telas/MeusDados.dart';
import 'package:portfolio_app/tema.dart';

class CardProjeto extends StatefulWidget {
  final Projeto projeto;
  final int indice; 

  const CardProjeto({
    super.key,
    required this.projeto,
    required this.indice,
  });

  @override
  State<CardProjeto> createState() => _CardProjetoState();
}

class _CardProjetoState extends State<CardProjeto> {
  bool _pressionado = false;

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      delay: Duration(milliseconds: 100 * widget.indice),
      duration: const Duration(milliseconds: 500),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressionado = true),
        onTapUp: (_) => setState(() => _pressionado = false),
        onTapCancel: () => setState(() => _pressionado = false),
        child: AnimatedScale(
          scale: _pressionado ? 0.97 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              gradient: Cores.gradienteCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Cores.borda,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Cores.roxo.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FotoProjeto(imagemPath: widget.projeto.imagemPath),

                  const SizedBox(width: 16),

                  // Título, descrição e linguagem
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.projeto.titulo,
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          widget.projeto.descricao,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 12),
                        _BadgeLinguagem(linguagem: widget.projeto.linguagem),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class _FotoProjeto extends StatelessWidget {
  final String imagemPath;
  const _FotoProjeto({required this.imagemPath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          imagemPath,
          fit: BoxFit.cover, // Preenche o quadrado perfeitamente
        ),
      ),
    );
  }
}

// Badge que mostra a linguagem usada no projeto
class _BadgeLinguagem extends StatelessWidget {
  final String linguagem;
  const _BadgeLinguagem({required this.linguagem});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Cores.ciano.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Cores.ciano.withOpacity(0.3)),
      ),
      child: Text(
        linguagem,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 11),
      ),
    );
  }
}