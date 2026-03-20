import 'package:flutter/material.dart';
import '../cores.dart';

class CampoTextoPersonalizado extends StatelessWidget {
  final String rotulo;
  final int linhas;
  final Function(String) aoMudar;

  const CampoTextoPersonalizado({
    super.key,
    required this.rotulo,
    required this.aoMudar,
    this.linhas = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: linhas,
      style: const TextStyle(color: corTextoPrincipal),
      decoration: InputDecoration(
        labelText: rotulo,
        labelStyle: const TextStyle(color: corTextoSecundario),
        filled: true,
        fillColor: corSuperficie,
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: corCiano, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: corRoxa),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      onChanged: aoMudar,
    );
  }
}