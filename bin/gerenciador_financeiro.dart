import 'dart:io';
import 'package:gerenciador_financeiro/gerenciador.dart';

void main(List<String> arguments) {
  final gerenciador = Gerenciador();

  // Dados fictícios só para testar a listagem (remover depois).
  gerenciador.adicionar('Energia', 200.0, 'despesa', 'moradia');
  gerenciador.adicionar('Salario', 3000.0, 'receita', 'salario');

  print("--------------------------------------------");
  print('- Bem-vindo ao Meu Gerenciador Financeiro! -');
  print("--------------------------------------------");

  bool rodando = true;
  while (rodando) {
    exibirMenu();
    String opcao = (stdin.readLineSync() ?? '').trim();

    switch (opcao) {
      case '1':
        print('Em construção');
        break;
      case '2':
        print('Em construção');
        break;
      case '3':
        listarMovimentacoes(gerenciador);
        break;
      case '4':
        print('Em construção');
        break;
      case '5':
        print('Em construção');
        break;
      case '6':
        print('Em construção');
        break;
      case '0':
        print('Encerrando...');
        rodando = false;
        break;
      default:
        print('Opção inválida!');
    }
  }
}

void exibirMenu() {
  print('');
  print('=====================================');
  print('       MEU GERENCIADOR FINANCEIRO');
  print('=====================================');
  print('1. Registrar receita');
  print('2. Registrar despesa');
  print('3. Listar movimentações');
  print('4. Filtrar movimentações');
  print('5. Remover movimentação');
  print('6. Consultar resumo financeiro');
  print('0. Sair');
  print('=====================================');
  stdout.write('Escolha uma opção: ');
}

void listarMovimentacoes(Gerenciador gerenciador) {
  final lista = gerenciador.listar();

  if (lista.isEmpty) {
    print('Nenhuma movimentação cadastrada.');
    return;
  }

  for (var m in lista) {
    print(
        '${m.id} - ${m.descricao} - valor: ${m.valor} - tipo: ${m.tipo} - categoria: ${m.categoria}');
  }
}