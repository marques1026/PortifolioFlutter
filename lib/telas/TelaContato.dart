
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:animate_do/animate_do.dart';
import 'package:portfolio_app/components/BotaoRedesocial.dart';
import 'package:portfolio_app/components/FundoDegrade.dart';
import 'package:portfolio_app/components/TituloSecao.dart';
import 'package:portfolio_app/telas/MeusDados.dart';
import 'package:portfolio_app/tema.dart';


class TelaContato extends StatelessWidget {
  const TelaContato({super.key});

  @override
  Widget build(BuildContext context) {
    return FundoDegrade(
      filho: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título da tela
              FadeInDown(
                child: const TituloSecao(
                  titulo: 'Contato',
                  subtitulo: 'Vamos nos conectar?',
                ),
              ),

              const SizedBox(height: 28),

              // Card principal de contato
              FadeInUp(
                delay: const Duration(milliseconds: 150),
                child: _CartaoBoasVindas(),
              ),

              const SizedBox(height: 32),

              // redes sociai
              FadeInUp(
                delay: const Duration(milliseconds: 250),
                child: Text(
                  'REDES SOCIAIS',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),

              const SizedBox(height: 14),

              // Um botão para cada rede
              ...minhasRedes.asMap().entries.map((entrada) {
                final indice = entrada.key;
                final rede = entrada.value;
                return FadeInLeft(
                  delay: Duration(milliseconds: 300 + (100 * indice)),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SizedBox(
                      width: double.infinity,
                      child: BotaoRedeSocial(rede: rede),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 32),

              // Email de contato
              FadeInUp(
                delay: const Duration(milliseconds: 600),
                child: _CartaoEmail(),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}


class _CartaoBoasVindas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E1040), Color(0xFF0C1A2E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Cores.borda),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: Cores.gradientePrincipal,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Iconsax.message, color: Colors.white, size: 22),
          ),

          const SizedBox(height: 16),

          Text(
            'Vamos conversar!',
            style: Theme.of(context).textTheme.displayMedium,
          ),

          const SizedBox(height: 8),

          Text(
            'Estou aberta a novas oportunidades, me chama em qualquer uma das redes abaixo!',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}

//Card de email

class _CartaoEmail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Cores.fundoCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Cores.borda),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Cores.ciano.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Cores.ciano.withOpacity(0.3)),
            ),
            child: const Icon(Iconsax.sms, color: Cores.ciano, size: 20),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'EMAIL',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 2),
              Text(
                'giovannamarquesz.lima@gmail.com',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Cores.branco,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}