
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:animate_do/animate_do.dart';
import 'package:portfolio_app/components/FundoDegrade.dart';
import 'package:portfolio_app/components/TituloSecao.dart';
import 'package:portfolio_app/tema.dart';


class TelaInterativa extends StatefulWidget {
  const TelaInterativa({super.key});

  @override
  State<TelaInterativa> createState() => _TelaInterativaState();
}

class _TelaInterativaState extends State<TelaInterativa> {
  // Controladores dos campos de texto
  final _controladorNome = TextEditingController();
  final _controladorArea = TextEditingController();
  final _controladorHobby = TextEditingController();

  // A bio gerada aparece aqui
  String? _bioGerada;

  // Controla se mostra o resultado
  bool _mostrandoResultado = false;

  @override
  void dispose() {
    // Sempre limpar os controladores quando a tela sair
    _controladorNome.dispose();
    _controladorArea.dispose();
    _controladorHobby.dispose();
    super.dispose();
  }

  // Gera uma bio criativa com os dados do usuário
  void _gerarBio() {
    final nome = _controladorNome.text.trim();
    final area = _controladorArea.text.trim();
    final hobby = _controladorHobby.text.trim();

    if (nome.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Coloca seu nome primeiro! '),
          backgroundColor: Cores.roxoClaro,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // Monta a bio de forma dinâmica
    final hobbieTexto = hobby.isNotEmpty
        ? 'Nas horas livres, gosto de $hobby. '
        : '';

    final areaTexto = area.isNotEmpty
        ? 'focada em $area'
        : 'apaixonada por tecnologia';

    setState(() {
      _bioGerada =
          'Oi! Meu nome é $nome, sou desenvolvedor(a) $areaTexto. '
          '$hobbieTexto'
          'Sempre busco de aprender algo novo e crescer como profissional.';
      _mostrandoResultado = true;
    });
  }

  // Reseta tudo para gerar outra bio
  void _limpar() {
    setState(() {
      _controladorNome.clear();
      _controladorArea.clear();
      _controladorHobby.clear();
      _bioGerada = null;
      _mostrandoResultado = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FundoDegrade(
      filho: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título
              FadeInDown(
                child: const TituloSecao(
                  titulo: 'Gerador de Bio',
                  subtitulo: 'Crie sua apresentação profissional',
                ),
              ),

              const SizedBox(height: 28),

              // Formulário 
              FadeInUp(
                delay: const Duration(milliseconds: 150),
                child: _CartaoFormulario(
                  controladorNome: _controladorNome,
                  controladorArea: _controladorArea,
                  controladorHobby: _controladorHobby,
                  aoGerar: _gerarBio,
                ),
              ),

              const SizedBox(height: 24),

              if (_mostrandoResultado && _bioGerada != null)
                FadeInUp(
                  child: _CartaoResultado(
                    bio: _bioGerada!,
                    aoLimpar: _limpar,
                  ),
                ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Formulário de entrada de dados

class _CartaoFormulario extends StatelessWidget {
  final TextEditingController controladorNome;
  final TextEditingController controladorArea;
  final TextEditingController controladorHobby;
  final VoidCallback aoGerar;

  const _CartaoFormulario({
    required this.controladorNome,
    required this.controladorArea,
    required this.controladorHobby,
    required this.aoGerar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: Cores.gradienteCard,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Cores.borda),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ícone decorativo
          const Icon(Iconsax.edit, color: Cores.roxoClaro, size: 28),
          const SizedBox(height: 16),

          Text(
            'Preencha os campos abaixo',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Quanto mais você preencher, melhor fica a bio!',
            style: Theme.of(context).textTheme.bodyMedium,
          ),

          const SizedBox(height: 24),

          // Campo: Nome
          _CampoTexto(
            controlador: controladorNome,
            rotulo: 'Seu nome *',
            dica: 'Ex: Maria Silva',
            icone: Iconsax.user,
          ),

          const SizedBox(height: 14),

          // Campo: Área de atuação
          _CampoTexto(
            controlador: controladorArea,
            rotulo: 'Área de atuação',
            dica: 'Ex: desenvolvimento mobile',
            icone: Iconsax.code,
          ),

          const SizedBox(height: 14),

          // Campo: Hobby
          _CampoTexto(
            controlador: controladorHobby,
            rotulo: 'Hobby favorito',
            dica: 'Ex: jogar xadrez, cozinhar...',
            icone: Iconsax.heart,
          ),

          const SizedBox(height: 24),

          // Botão de gerar
          SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: aoGerar,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  gradient: Cores.gradientePrincipal,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Cores.roxo.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Iconsax.magic_star, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Gerar minha bio',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Campo de texto estilizado 

class _CampoTexto extends StatelessWidget {
  final TextEditingController controlador;
  final String rotulo;
  final String dica;
  final IconData icone;

  const _CampoTexto({
    required this.controlador,
    required this.rotulo,
    required this.dica,
    required this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controlador,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Cores.branco,
      ),
      decoration: InputDecoration(
        labelText: rotulo,
        hintText: dica,
        hintStyle: TextStyle(color: Cores.brancoOpaco.withOpacity(0.5)),
        labelStyle: TextStyle(color: Cores.brancoOpaco),
        prefixIcon: Icon(icone, color: Cores.roxoClaro, size: 18),
        filled: true,
        fillColor: Cores.fundo.withOpacity(0.5),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Cores.borda),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Cores.roxo, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

// Card que mostra o resultado gerado 

class _CartaoResultado extends StatelessWidget {
  final String bio;
  final VoidCallback aoLimpar;

  const _CartaoResultado({required this.bio, required this.aoLimpar});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Cores.fundoCard,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Cores.ciano.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Cores.ciano.withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabeçalho com ícone e botão de limpar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Iconsax.tick_circle, color: Cores.ciano, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Sua bio ficou assim!',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: 15,
                      color: Cores.ciano,
                    ),
                  ),
                ],
              ),
              // Botão de recomeçar
              GestureDetector(
                onTap: aoLimpar,
                child: Icon(
                  Iconsax.refresh,
                  color: Cores.brancoOpaco,
                  size: 20,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // A bio gerada
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Cores.fundo.withOpacity(0.5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              bio,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                height: 1.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}