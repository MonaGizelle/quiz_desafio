import 'dart:io';
import 'package:quiz_desafio/quiz_data.dart';

void main() {
  print('==================================================');
  print('      BEM-VINDO AO DESAFIO DEV & CULTURA!         ');
  print('==================================================');
  print('Teste seus conhecimentos sobre programação em Dart');
  print('e curiosidades culturais em 5 perguntas rápidas!\n');

  String nomeJogador = lerNomeJogador();
  print('\nOlá, $nomeJogador! Prepare-se, o jogo vai começar!\n');

  bool jogarNovamente = true;

  while (jogarNovamente) {
    List<Pergunta> perguntas = obterPerguntas();
    perguntas.shuffle();

    int acertos = 0;

    for (int i = 0; i < perguntas.length; i++) {
      Pergunta questaoAtual = perguntas[i];

      print('--------------------------------------------------');
      print('Pergunta ${i + 1} de ${perguntas.length}:');
      print('${questaoAtual.enunciado}\n');

      questaoAtual.alternativas.forEach((letra, texto) {
        print('  $letra) $texto');
      });
      print('');

      String respostaUsuario = lerRespostaValida();

      if (respostaUsuario == questaoAtual.respostaCorreta) {
        acertos++;
        print('\nParabéns, $nomeJogador! Resposta correta!\n');
      } else {
        String letraCerta = questaoAtual.respostaCorreta;
        String textoCerto = questaoAtual.alternativas[letraCerta]!;
        print('\nQue pena, $nomeJogador! Você errou.');
        print('A alternativa correta era: $letraCerta) $textoCerto\n');
      }
    }

    print('==================================================');
    print('                 FIM DE JOGO!                     ');
    print('==================================================');
    print('Pontuação final: $acertos de ${perguntas.length} perguntas corretas.');
    print(gerarMensagemDesempenho(nomeJogador, acertos, perguntas.length));
    print('==================================================\n');

    stdout.write('Deseja jogar novamente, $nomeJogador? (S/N): ');
    String? repetir = stdin.readLineSync();
    jogarNovamente = (repetir != null && repetir.trim().toUpperCase() == 'S');
    print('');
  }

  print('Obrigado por jogar, $nomeJogador! Até a próxima!');
}