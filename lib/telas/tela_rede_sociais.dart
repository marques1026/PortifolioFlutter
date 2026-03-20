import 'package:avaliacaoflutter/components/cartao_personalizado.dart';
import 'package:avaliacaoflutter/components/textos.dart';
import 'package:flutter/material.dart';
import '../cores.dart';

class TelaRedesSociais extends StatelessWidget {
  const TelaRedesSociais({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> minhasRedes = [
      {'nome': 'LinkedIn', 'icone': Icons.link, 'cor': corRoxa},
      {'nome': 'GitHub', 'icone': Icons.terminal, 'cor': corTextoPrincipal},
    ];

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TituloSecao('Conecte-se comigo'),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: minhasRedes.length,
              itemBuilder: (context, indice) {
                return CartaoPersonalizado(
                  titulo: minhasRedes[indice]['nome'],
                  subtitulo: 'Clique para acessar',
                  iconePrincipal: minhasRedes[indice]['icone'],
                  corIcone: minhasRedes[indice]['cor'],
                  aoTocar: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Abrindo ${minhasRedes[indice]['nome']}...'), backgroundColor: corSuperficie),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}