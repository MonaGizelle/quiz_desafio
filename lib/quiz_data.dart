import 'dart:io';

class Pergunta {
  final String enunciado;
  final Map<String, String> alternativas;
  final String respostaCorreta;

  Pergunta({
    required this.enunciado,
    required this.alternativas,
    required this.respostaCorreta,
  });
}

List<Pergunta> obterPerguntas() {
  return [
    Pergunta(
      enunciado: 'Qual linguagem de programação é a base do framework Flutter?',
      alternativas: {
        'A': 'Kotlin',
        'B': 'Dart',
        'C': 'Swift',
        'D': 'Python',
      },
      respostaCorreta: 'B',
    ),
    Pergunta(
      enunciado: 'Qual manifestação cultural maranhense é Patrimônio Cultural Imaterial da Humanidade?',
      alternativas: {
        'A': 'Frevo',
        'B': 'Maracatu',
        'C': 'Bumba Meu Boi',
        'D': 'Carimbó',
      },
      respostaCorreta: 'C',
    ),
    Pergunta(
      enunciado: 'Qual função em Dart lê uma linha digitada pelo usuário no terminal?',
      alternativas: {
        'A': 'stdin.readLineSync()',
        'B': 'stdout.write()',
        'C': 'print()',
        'D': 'input.read()',
      },
      respostaCorreta: 'A',
    ),
    Pergunta(
      enunciado: 'Qual estrutura de repetição percorre elementos de uma lista em Dart?',
      alternativas: {
        'A': 'if / else',
        'B': 'switch / case',
        'C': 'try / catch',
        'D': 'for',
      },
      respostaCorreta: 'D',
    ),
    Pergunta(
      enunciado: 'Como é conhecida a capital do Maranhão por seus casarões coloniais revestidos de cerâmica?',
      alternativas: {
        'A': 'Cidade das Mangueiras',
        'B': 'Cidade dos Azulejos',
        'C': 'Veneza Brasileira',
        'D': 'Terra da Garoa',
      },
      respostaCorreta: 'B',
    ),
  ];
}

String lerNomeJogador() {
  while (true) {
    stdout.write('Digite seu nome para começar: ');
    String? entrada = stdin.readLineSync();

    if (entrada != null && entrada.trim().isNotEmpty) {
      return entrada.trim();
    }
    print('Nome inválido! Por favor, digite um nome.\n');
  }
}

String lerRespostaValida() {
  const opcoesValidas = ['A', 'B', 'C', 'D'];

  while (true) {
    stdout.write('Sua resposta (A, B, C ou D): ');
    String? entrada = stdin.readLineSync();

    if (entrada != null) {
      String respostaFormatada = entrada.trim().toUpperCase();
      if (opcoesValidas.contains(respostaFormatada)) {
        return respostaFormatada;
      }
    }
    print('Opção inválida! Digite apenas A, B, C ou D.\n');
  }
}

String gerarMensagemDesempenho(String nome, int acertos, int total) {
  double percentual = (acertos / total) * 100;

  if (percentual == 100) {
    return 'Incrível, $nome! Você gabaritou o quiz com maestria!';
  } else if (percentual >= 60) {
    return 'Muito bem, $nome! Você mandou super bem e mostrou ótimo conhecimento.';
  } else if (percentual > 0) {
    return 'Bom esforço, $nome! Que tal jogar novamente para tentar melhorar sua pontuação?';
  } else {
    return 'Não desanime, $nome! Todo mestre já foi iniciante. Tente mais uma vez!';
  }
}