import 'package:avaliacaoflutter/components/textos.dart';
import 'package:flutter/material.dart';
import '../cores.dart';

class TelaApresentacao extends StatelessWidget {
  const TelaApresentacao({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          CircleAvatar(
            radius: 70,
            backgroundColor: corRoxa,
            child: CircleAvatar(
              radius: 65,
              backgroundColor: corFundo,
              child: Icon(Icons.person, size: 80, color: corTextoPrincipal),
            ),
          ),
          SizedBox(height: 30),
          TituloSecao('Seu Nome Aqui'),
          SizedBox(height: 10),
          Text(
            'Desenvolvedor Mobile Júnior',
            style: TextStyle(fontSize: 16, color: corCiano, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 30),
          TextoCorpo(
                'Me chamo Giovanna, estou cursando o 3° ano do ensino médio, tenho 17 anos e trabalho como jovem aprendiz de soluções digitais na Bosch-Campinas.',      
            centralizado: true,
          ),
        ],
      ),
    );
  }
}