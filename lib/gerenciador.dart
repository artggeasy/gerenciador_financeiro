import 'movimentacao.dart';

class ResumoFinanceiro {
  final double receitas;
  final double despesas;
  final double saldo;
  final Map<String, double> despesasPorCategoria;

  ResumoFinanceiro({
    required this.receitas,
    required this.despesas,
    required this.saldo,
    required this.despesasPorCategoria,
  });
}

class Gerenciador {
  final List<Movimentacao> movimentacoes = [];
  int proximoId = 1;

  Movimentacao adicionar(
      String descricao, double valor, String tipo, String categoria) {
    final descLimpa = descricao.trim();
    final catLimpa = categoria.trim();
    final tipoLimpo = tipo.trim().toLowerCase();

    if (descLimpa.isEmpty) {
      throw Exception('A descrição não pode ser vazia.');
    }
    if (catLimpa.isEmpty) {
      throw Exception('A categoria não pode ser vazia.');
    }
    if (valor.isNaN || valor.isInfinite || valor <= 0) {
      throw Exception('O valor deve ser numérico, positivo e finito.');
    }
    if (tipoLimpo != 'receita' && tipoLimpo != 'despesa') {
      throw Exception('Tipo inválido. Use "receita" ou "despesa".');
    }

    final movimentacao =
        Movimentacao(proximoId, descLimpa, valor, tipoLimpo, catLimpa);
    movimentacoes.add(movimentacao);
    proximoId++;
    return movimentacao;
  }

  List<Movimentacao> listar() {
    return List.unmodifiable(movimentacoes);
  }

  List<Movimentacao> filtrarPorTipo(String tipo) {
    final tipoBusca = tipo.trim().toLowerCase();
    if (tipoBusca != 'receita' && tipoBusca != 'despesa') {
      throw Exception('Tipo inválido. Informe "receita" ou "despesa".');
    }
    return movimentacoes
        .where((m) => m.tipo.toLowerCase() == tipoBusca)
        .toList();
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    final catBusca = categoria.trim().toLowerCase();
    if (catBusca.isEmpty) {
      throw Exception('A categoria para filtro não pode ser vazia.');
    }
    return movimentacoes
        .where((m) => m.categoria.toLowerCase() == catBusca)
        .toList();
  }

  Movimentacao remover(int id) {
    final indice = movimentacoes.indexWhere((m) => m.id == id);
    if (indice == -1) {
      throw Exception('Nenhuma movimentação encontrada com o ID $id.');
    }
    return movimentacoes.removeAt(indice);
  }

  double get totalReceitas {
    double total = 0.0;
    for (var m in movimentacoes) {
      if (m.tipo == 'receita') {
        total += m.valor;
      }
    }
    return total;
  }

  double get totalDespesas {
    double total = 0.0;
    for (var m in movimentacoes) {
      if (m.tipo == 'despesa') {
        total += m.valor;
      }
    }
    return total;
  }

  double get saldo => totalReceitas - totalDespesas;

  Future<ResumoFinanceiro> gerarResumo() async {
    await Future.delayed(const Duration(seconds: 2));

    final Map<String, double> porCategoria = {};

    for (var m in movimentacoes) {
      if (m.tipo == 'despesa') {
        final chave = m.categoria;
        porCategoria[chave] = (porCategoria[chave] ?? 0.0) + m.valor;
      }
    }

    return ResumoFinanceiro(
      receitas: totalReceitas,
      despesas: totalDespesas,
      saldo: saldo,
      despesasPorCategoria: porCategoria,
    );
  }
}