import 'package:gerenciador_financeiro/gerenciador.dart';
void main(List<String> arguments) {
  final gerenciador = Gerenciador();
  gerenciador.adicionar('Energia', 200.0, 'despesas', 'boleto');
  gerenciador.adicionar('Deposito', 300.0, 'receita', 'pix');
  for(var m in gerenciador.listar()){
    print('${m.id} - ${m.descricao} - valor: ${m.valor} - tipo: ${m.tipo} - categoria ${m.categoria}');
  }
}
