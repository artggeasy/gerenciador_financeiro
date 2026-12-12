import 'package:gerenciador_financeiro/gerenciador_financeiro.dart' as gerenciador_financeiro;
import 'package:gerenciador_financeiro/movimentacao.dart';
void main(List<String> arguments) {
  final m = Movimentacao(1, "energia", 200.0, "Despesa", "Boleto");
  print(m.id);
}
