import 'package:avaliacaoflutter/components/campo.texto_personalizado.dart';
import 'package:flutter/material.dart';
import '../cores.dart';

class TelaInterativa extends StatefulWidget {
  const TelaInterativa({super.key});

  @override
  State<TelaInterativa> createState() => _TelaInterativaState();
}

class _TelaInterativaState extends State<TelaInterativa> {
  final _chaveFormulario = GlobalKey<FormState>();
  String _nomeUsuario = '';
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _chaveFormulario,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mande uma mensagem!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: corFundo),
            ),
            const SizedBox(height: 20),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Giovanna Marques',
                labelStyle: TextStyle(color: corFundo),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: corCiano)),
                enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: corRoxa)),
              ),
              onChanged: (valorDigitado) => _nomeUsuario = valorDigitado,
            ),
            const SizedBox(height: 15),
            TextFormField(
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Sua Mensagem',
                labelStyle: TextStyle(color: corFundo),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: corCiano)),
                enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: corRoxa)),

              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: corRoxa,
                  foregroundColor: corTextoPrincipal,
                ),
                onPressed: () {
                  if (_chaveFormulario.currentState!.validate()) {
                    FocusScope.of(context).unfocus(); 
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: corCiano,
                        content: Text(
                          'Obrigada, $_nomeUsuario! Mensagem enviada.', 
                          style: const TextStyle(color: corTextoSecundario),
                        ),
                      ),
                    );
                  }
                },
                child: const Text('Enviar Mensagem', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}