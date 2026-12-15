import 'dart:io';
import 'package:gerenciador_financeiro/gerenciador.dart';
import 'interface.dart';

Future<void> main(List<String> arguments) async {
  final gerenciador = Gerenciador();

  // Dados fictícios iniciais para testes e demonstração
  gerenciador.adicionar('Salário Mensal', 3000.0, 'receita', 'salario');
  gerenciador.adicionar('Conta de Energia', 200.0, 'despesa', 'moradia');
  gerenciador.adicionar('Supermercado', 450.50, 'despesa', 'alimentacao');

  print('--------------------------------------------');
  print('- Bem-vindo ao Meu Gerenciador Financeiro! -');
  print('--------------------------------------------');

  bool rodando = true;
  while (rodando) {
    exibirMenu();
    String opcao = (stdin.readLineSync() ?? '').trim();

    try {
      switch (opcao) {
        case '1':
          cadastrar(gerenciador, 'receita');
          break;
        case '2':
          cadastrar(gerenciador, 'despesa');
          break;
        case '3':
          listarMovimentacoes(gerenciador);
          break;
        case '4':
          filtrar(gerenciador);
          break;
        case '5':
          remover(gerenciador);
          break;
        case '6':
          await exibirResumo(gerenciador);
          break;
        case '0':
          print('Encerrando o Meu Gerenciador Financeiro. Até logo!');
          rodando = false;
          break;
        default:
          print('Opção inválida! Escolha um número de 0 a 6.');
      }
    } catch (erro) {
      print('Erro: ${mensagemErro(erro)}');
    }
  }
}