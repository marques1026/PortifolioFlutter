import 'package:flutter/material.dart';
import '../cores.dart';

class CartaoPersonalizado extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final IconData iconePrincipal;
  final Color corIcone;
  final VoidCallback aoTocar;

  const CartaoPersonalizado({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.iconePrincipal,
    required this.corIcone,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: corSuperficie,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(iconePrincipal, color: corIcone, size: 30),
        title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold, color: corTextoPrincipal)),
        subtitle: Text(subtitulo, style: const TextStyle(color: corTextoSecundario)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: corRoxa),
        onTap: aoTocar,
      ),
    );
  }
}