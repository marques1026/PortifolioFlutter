

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_app/telas/TelaApresentacao.dart';
import 'package:portfolio_app/telas/TelaContato.dart';
import 'package:portfolio_app/telas/TelaInterativa.dart';
import 'package:portfolio_app/telas/TelaProjetos.dart';
import 'package:portfolio_app/tema.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Deixa a barra de status transparente pra ficar mais bonito
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfólio | Digital Horizon',
      debugShowCheckedModeBanner: false, // tir o banner feio de debug
      theme: temaDoApp,
      home: const TelaPrincipal(),
    );
  }
}

// Gerencia qual tela ta sendo exibida no momento

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  // Qual aba está selecionada? Começa pela apresentação (índice 0)
  int _abaAtual = 0;

  static const List<Widget> _telas = [
    TelaApresentacao(),
    TelaProjetos(),
    TelaContato(),
    TelaInterativa(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _telas[_abaAtual],
      ),

      // Barra de navegação inferior
      bottomNavigationBar: _BarraNavegacao(
        abaAtual: _abaAtual,
        aoMudar: (indice) => setState(() => _abaAtual = indice),
      ),
    );
  }
}


class _BarraNavegacao extends StatelessWidget {
  final int abaAtual;
  final ValueChanged<int> aoMudar;

  const _BarraNavegacao({
    required this.abaAtual,
    required this.aoMudar,
  });

  @override
  Widget build(BuildContext context) {
    // itens da barra com ícone e rótulo
    final itens = [
      _ItemNavegacao(icone: Iconsax.home_2, rotulo: 'Início'),
      _ItemNavegacao(icone: Iconsax.code_1, rotulo: 'Projetos'),
      _ItemNavegacao(icone: Iconsax.message, rotulo: 'Contato'),
      _ItemNavegacao(icone: Iconsax.magic_star, rotulo: 'Interativo'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Cores.fundoCard,
        border: Border(
          top: BorderSide(color: Cores.borda, width: 1),
        ),
        // Sombra sutil para separar do conteúdo
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: itens.asMap().entries.map((entrada) {
              final indice = entrada.key;
              final item = entrada.value;
              final selecionado = indice == abaAtual;

              return GestureDetector(
                onTap: () => aoMudar(indice),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: selecionado
                        ? Cores.roxo.withOpacity(0.15)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ShaderMask(
                        shaderCallback: (bounds) => (selecionado
                            ? Cores.gradientePrincipal
                            : const LinearGradient(
                                colors: [Cores.brancoOpaco, Cores.brancoOpaco],
                              ))
                            .createShader(bounds),
                        child: Icon(
                          item.icone,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.rotulo,
                        style: GoogleFonts.sora(
                          fontSize: 10,
                          fontWeight: selecionado
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: selecionado
                              ? Cores.roxoClaro
                              : Cores.brancoOpaco,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

// Modelo para os itens da barra de navegação
class _ItemNavegacao {
  final IconData icone;
  final String rotulo;
  _ItemNavegacao({required this.icone, required this.rotulo});
}