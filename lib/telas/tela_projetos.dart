import 'package:avaliacaoflutter/components/cartao_personalizado.dart';
import 'package:flutter/material.dart';
import '../cores.dart';

class TelaProjetos extends StatelessWidget {
  const TelaProjetos({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> meusProjetos = [
      {'titulo': 'Meu Portfólio', 'descricao': 'App em Flutter com Dark Mode e Componentização.'},
      {'titulo': 'App de Tarefas', 'descricao': 'Controle de rotina diária.'},
    ];

    return ListView.builder(
      itemCount: meusProjetos.length,
      padding: const EdgeInsets.all(10),
      itemBuilder: (context, indice) {
        return CartaoPersonalizado(
          titulo: meusProjetos[indice]['titulo']!,
          subtitulo: meusProjetos[indice]['descricao']!,
          iconePrincipal: Icons.code,
          corIcone: corCiano,
          aoTocar: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Detalhes: ${meusProjetos[indice]['titulo']}'), backgroundColor: corSuperficie),
            );
          },
        );
      },
    );
  }
}