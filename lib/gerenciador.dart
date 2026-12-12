import 'movimentacao.dart';
class Gerenciador{
    final List<Movimentacao>  movimentacoes = [];
    int proximoId = 1;

    Movimentacao adicionar(String descricao, double valor, String tipo, String categoria){
        final movimentacao = Movimentacao(proximoId, descricao, valor, tipo, categoria);
        movimentacoes.add(movimentacao);
        proximoId++;
        return movimentacao;
    }
    List<Movimentacao> listar(){
        return movimentacoes;
    }
}