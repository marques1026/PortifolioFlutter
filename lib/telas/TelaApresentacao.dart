
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:animate_do/animate_do.dart';
import 'package:portfolio_app/components/ChipHabilidade.dart';
import 'package:portfolio_app/components/FundoDegrade.dart';
import 'package:portfolio_app/components/TituloSecao.dart';
import 'package:portfolio_app/telas/MeusDados.dart';
import 'package:portfolio_app/tema.dart';


class TelaApresentacao extends StatelessWidget {
  const TelaApresentacao({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 64, 1, 167), 
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cabeçalho com avatar e nome 
              FadeInDown(
                duration: const Duration(milliseconds: 600),
                child: _CartaoIdentidade(),
              ),

              const SizedBox(height: 36),

              // Sobre mim 
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: const TituloSecao(
                  titulo: 'Sobre mim',
                  subtitulo: 'Um pouquinho de quem eu sou',
                ),
              ),

              const SizedBox(height: 16),

              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: _CartaoBiografia(),
              ),

              const SizedBox(height: 32),

              //  Habilidades 
              FadeInUp(
                delay: const Duration(milliseconds: 400),
                child: const TituloSecao(titulo: 'Habilidades'),
              ),

              const SizedBox(height: 16),

              FadeInUp(
                delay: const Duration(milliseconds: 500),
                child: _GrupoHabilidades(),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}



class _CartaoIdentidade extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: Cores.gradienteCard,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Cores.borda),
        boxShadow: [
          BoxShadow(
            color: Cores.roxo.withOpacity(0.12),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar com gradiente
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              gradient: Cores.gradientePrincipal,
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Center(
              child: Icon(
                Iconsax.user,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PORTFÓLIO',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 4),

                // Nome
                Text(
                  meuNome,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 4),

                Row(
                  children: [
                    const Icon(Iconsax.briefcase, size: 13, color: Cores.brancoOpaco),
                    const SizedBox(width: 5),
                    Text(
                      minhaFuncao,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                // Empresa
                Row(
                  children: [
                    const Icon(Iconsax.building, size: 13, color: Cores.ciano),
                    const SizedBox(width: 5),
                    Text(
                      minhaEmpresa,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Cores.ciano,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class _CartaoBiografia extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Cores.fundoCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Cores.borda),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (bounds) =>
                Cores.gradientePrincipal.createShader(bounds),
            child: const Icon(
              Iconsax.quote_up,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            minhaBiografia,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}


class _GrupoHabilidades extends StatelessWidget {
  static const _habilidades = [
    ('Flutter', true),
    ('Python', true),
    ('JavaScript', true),
    ('React', true),
    ('Java', true),
    ('MySQL', true),
    ('FastAPI', true),
    ('Electron', true),
    ('Blender', true),

  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _habilidades
          .map((h) => ChipHabilidade(texto: h.$1, destaque: h.$2))
          .toList(),
    );
  }
}