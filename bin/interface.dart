import 'dart:io';
import 'package:gerenciador_financeiro/gerenciador.dart';
import 'package:gerenciador_financeiro/movimentacao.dart';

String formatarReais(double valor) {
  return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
}

String mensagemErro(Object erro) {
  return erro.toString().replaceFirst('Exception: ', '');
}

String lerTexto(String rotulo) {
  stdout.write('$rotulo: ');
  return (stdin.readLineSync() ?? '').trim();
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

void cadastrar(Gerenciador gerenciador, String tipo) {
  print('\n--- Registrar $tipo ---');

  final descricao = lerTexto('Descrição');
  if (descricao.isEmpty) {
    throw Exception('A descrição não pode ser vazia.');
  }

  final categoria = lerTexto('Categoria');
  if (categoria.isEmpty) {
    throw Exception('A categoria não pode ser vazia.');
  }

  final textoValor = lerTexto('Valor (R\$)');
  final valor = double.tryParse(textoValor.replaceAll(',', '.'));
  if (valor == null) {
    throw Exception('O valor deve ser numérico.');
  }

  final m = gerenciador.adicionar(descricao, valor, tipo, categoria);
  print('Movimentação registrada com sucesso! ID: ${m.id}');
}

void imprimirLista(List<Movimentacao> lista) {
  if (lista.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }
  for (var m in lista) {
    print(
        '${m.id} - ${m.descricao} | ${m.tipo} | ${m.categoria} | ${formatarReais(m.valor)}');
  }
}

void listarMovimentacoes(Gerenciador gerenciador) {
  print('\n--- Movimentações ---');
  imprimirLista(gerenciador.listar());
}

void filtrar(Gerenciador gerenciador) {
  print('\n--- Filtrar movimentações ---');
  print('1. Por tipo');
  print('2. Por categoria');
  final opcao = lerTexto('Escolha');

  switch (opcao) {
    case '1':
      {
        final tipo = lerTexto('Tipo (receita/despesa)');
        imprimirLista(gerenciador.filtrarPorTipo(tipo));
        break;
      }
    case '2':
      {
        final categoria = lerTexto('Categoria');
        imprimirLista(gerenciador.filtrarPorCategoria(categoria));
        break;
      }
    default:
      throw Exception('Opção de filtro inválida');
  }
}

void remover(Gerenciador gerenciador) {
  print('\n--- Remover movimentação ---');
  final id = int.tryParse(lerTexto('ID da movimentação'));
  if (id == null) {
    throw Exception('O identificador deve ser um número inteiro');
  }
  final removida = gerenciador.remover(id);
  print('Movimentação "${removida.descricao}" removida com sucesso!');
  print('Saldo atual: ${formatarReais(gerenciador.saldo)}');
}

Future<void> exibirResumo(Gerenciador gerenciador) async {
  print('\nCarregando resumo financeiro...');
  final resumo = await gerenciador.gerarResumo();

  print('\n--- Resumo financeiro ---');
  print('Total de receitas: ${formatarReais(resumo.receitas)}');
  print('Total de despesas: ${formatarReais(resumo.despesas)}');
  print('Saldo: ${formatarReais(resumo.saldo)}');
  print('Gastos por categoria:');
  if (resumo.despesasPorCategoria.isEmpty) {
    print('  Nenhuma despesa cadastrada.');
  } else {
    for (var item in resumo.despesasPorCategoria.entries) {
      print('  ${item.key}: ${formatarReais(item.value)}');
    }
  }
}