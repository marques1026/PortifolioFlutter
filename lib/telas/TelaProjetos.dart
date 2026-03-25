
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:animate_do/animate_do.dart';
import 'package:portfolio_app/components/CardProjeto.dart';
import 'package:portfolio_app/components/FundoDegrade.dart';
import 'package:portfolio_app/components/TituloSecao.dart';
import 'package:portfolio_app/telas/MeusDados.dart';
import 'package:portfolio_app/tema.dart';


class TelaProjetos extends StatelessWidget {
  const TelaProjetos({super.key});

  @override
  Widget build(BuildContext context) {
    return FundoDegrade(
      filho: SafeArea(
        child: CustomScrollView(
          slivers: [
            //  Cabeçalho com título 
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FadeInDown(
                      child: const TituloSecao(
                        titulo: 'Projetos',
                        subtitulo: 'O que eu já construí até aqui',
                      ),
                    ),
                    const SizedBox(height: 8),
                    FadeInDown(
                      delay: const Duration(milliseconds: 150),
                      child: _ContadorProjetos(),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => CardProjeto(
                    projeto: meusProjetos[index],
                    indice: index,
                  ),
                  childCount: meusProjetos.length,
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}



class _ContadorProjetos extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Cores.roxo.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Cores.roxo.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Iconsax.code, size: 14, color: Color.fromARGB(255, 255, 255, 255)),
          const SizedBox(width: 6),
          Text(
            '${meusProjetos.length} projetos',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: const Color.fromARGB(255, 255, 255, 255),
            ),
          ),
        ],
      ),
    );
  }
}