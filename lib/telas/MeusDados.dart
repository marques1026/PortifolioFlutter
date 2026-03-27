class Projeto {
  final String titulo;
  final String descricao;
  final String linguagem;
  final String imagemPath; 

  const Projeto({
    required this.titulo,
    required this.descricao,
    required this.linguagem,
    required this.imagemPath,
  });
}

class RedeSocial {
  final String nome;
  final String url;
  final String iconeAsset; 

  const RedeSocial({
    required this.nome,
    required this.url,
    required this.iconeAsset,
  });
}

// Dados pessoais

const String meuNome = 'Giovanna Marques';
const String minhaFuncao = 'Desenvolvedora Júnior';
const String minhaEmpresa = 'Robert BOSCH';

const String minhaBiografia = '''
Oie! Me chamo Giovanna, tenho 17 anos e iniciei minha carreira na programação agora!
Atualmente na Bosch, estou adquirindo o máximo de conhecimento para o mundo de desenvolvedor, inclusive aprendendo ferramentas como o Flutter. ✨
''';


const List<Projeto> meusProjetos = [
  Projeto(
    titulo: 'App de Portfólio',
    descricao: 'Este app! Desenvolvido em Flutter como primeiro projeto mobile.',
    linguagem: 'Flutter / Dart',
    imagemPath: 'assets/appflutter.png', 
  ),
  Projeto(
    titulo: 'AXIS',
    descricao: 'Projeto Hackaton que ganhou o segundo lugar de pódio! Voltado para visualização de ordens de manutenção.',
    linguagem: 'React / Python',
    imagemPath: 'assets/axis.png',
  ), 
  Projeto(
    titulo: 'Part Number',
    descricao: 'Site criado para sugestão de part numbrers mais sustentáveis con análise de IA preditiva.',
    linguagem: 'React / Python',
    imagemPath: 'assets/logopn.png', 
  ),
  Projeto(
    titulo: 'TPM One',
    descricao: 'Junção do AXIS com outro projeto para criar um mapa para identificar máquinas nível TPM.',
    linguagem: 'React / Java',
    imagemPath: 'assets/tpmone.png',
  ),
];

// Redes sociais 

const List<RedeSocial> minhasRedes = [
  RedeSocial(
    nome: 'GitHub',
    url: 'https://github.com/marques1026',
    iconeAsset: 'github',
  ),
  RedeSocial(
    nome: 'LinkedIn',
    url: 'https://www.linkedin.com/in/giovanna-marques-b9bb43357/',
    iconeAsset: 'linkedin',
  ),
  RedeSocial(
    nome: 'Instagram',
    url: 'https://www.instagram.com/gioovanna.xz',
    iconeAsset: 'instagram',
  ),
];