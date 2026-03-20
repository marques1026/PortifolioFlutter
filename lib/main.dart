import 'package:avaliacaoflutter/telas/tela_apresetacao.dart';
import 'package:avaliacaoflutter/telas/tela_rede_sociais.dart';
import 'package:flutter/material.dart';
import 'cores.dart';
import 'telas/tela_projetos.dart';
import 'telas/tela_interativa.dart';

void main() {
  runApp(const MeuPortifolioApp());
}

class MeuPortifolioApp extends StatelessWidget {
  const MeuPortifolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meu Portfólio',
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: corFundo,
        colorScheme: const ColorScheme.dark(
          primary: corRoxa,
          secondary: corCiano,
          surface: corSuperficie,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: corSuperficie, 
          foregroundColor: corRoxa, 
          elevation: 0,
        ),
      ),
      home: const TelaNavegacaoPrincipal(),
    );
  }
}

class TelaNavegacaoPrincipal extends StatefulWidget {
  const TelaNavegacaoPrincipal({super.key});

  @override
  State<TelaNavegacaoPrincipal> createState() => _TelaNavegacaoPrincipalState();
}

class _TelaNavegacaoPrincipalState extends State<TelaNavegacaoPrincipal> {
  int _indiceSelecionado = 0;

  static const List<Widget> _opcoesDeTela = <Widget>[
    TelaApresentacao(),
    TelaProjetos(),
    TelaRedesSociais(),
    TelaInterativa(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Portfólio', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: _opcoesDeTela.elementAt(_indiceSelecionado),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Sobre'),
          BottomNavigationBarItem(icon: Icon(Icons.code), label: 'Projetos'),
          BottomNavigationBarItem(icon: Icon(Icons.share), label: 'Redes'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Contato'),
        ],
        currentIndex: _indiceSelecionado,
        selectedItemColor: const Color.fromARGB(255, 194, 15, 218),            
        unselectedItemColor: corTextoSecundario,
        backgroundColor: corSuperficie,    
        type: BottomNavigationBarType.fixed,
        onTap: (indice) => setState(() => _indiceSelecionado = indice),
      ),
    );
  }
}