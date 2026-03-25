
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:portfolio_app/telas/MeusDados.dart';
import 'package:portfolio_app/tema.dart';
import 'package:url_launcher/url_launcher.dart';


class BotaoRedeSocial extends StatefulWidget {
  final RedeSocial rede;

  const BotaoRedeSocial({super.key, required this.rede});

  @override
  State<BotaoRedeSocial> createState() => _BotaoRedeSocialState();
}

class _BotaoRedeSocialState extends State<BotaoRedeSocial> {
  bool _pressionado = false;

  // Abre o link da rede social no navegador
  Future<void> _abrirLink() async {
    final uri = Uri.parse(widget.rede.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  // Escolhe o ícone certo para cada rede
  IconData _icone() {
    switch (widget.rede.iconeAsset) {
      case 'github':
        return Iconsax.code_circle;
      case 'linkedin':
        return Iconsax.profile_2user;
      case 'instagram':
        return Iconsax.camera;
      default:
        return Iconsax.link;
    }
  }

  Color _cor() {
    switch (widget.rede.iconeAsset) {
      case 'github':
        return Cores.branco;
      case 'linkedin':
        return const Color(0xFF0EA5E9);
      case 'instagram':
        return const Color(0xFFEC4899);
      default:
        return Cores.ciano;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _abrirLink,
      onTapDown: (_) => setState(() => _pressionado = true),
      onTapUp: (_) => setState(() => _pressionado = false),
      onTapCancel: () => setState(() => _pressionado = false),
      child: AnimatedScale(
        scale: _pressionado ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: Cores.fundoCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Cores.borda),
            boxShadow: [
              BoxShadow(
                color: _cor().withOpacity(0.08),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_icone(), color: _cor(), size: 20),
              const SizedBox(width: 10),
              Text(
                widget.rede.nome,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Cores.branco,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
              // Setinha indicando que é um link
              Icon(
                Iconsax.arrow_right_3,
                color: _cor().withOpacity(0.6),
                size: 14,
              ),
            ],
          ),
        ),
      ),
    );
  }
}