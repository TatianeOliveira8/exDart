class CadastroProdutos {
  Map<String, double> produtos = {'Arroz': 18.0,'Feijão': 12.0, 'Macarrão': 6.00,};

  String produtoMaisCaro() {
    var produtoMaisCaro = '';
    double maiorPreco = 0;

    for (final produto in produtos.entries) {
      if (produto.value > maiorPreco) {
        maiorPreco = produto.value;
        produtoMaisCaro = produto.key;
      }
    }

    return produtoMaisCaro;
  }

  String produtoMaisBarato() {
    var produtoMaisBarato = '';
    double menorPreco = double.infinity;

    for (final produto in produtos.entries) {
      if (produto.value < menorPreco) {
        menorPreco = produto.value;
        produtoMaisBarato = produto.key;
      }
    }

    return produtoMaisBarato;
  }

  double valorMedio() {
    if (produtos.isEmpty) {
      return 0;
    }
    double soma = 0;
    for (final produto in produtos.values) {
      soma += produto;
    }
    return soma / produtos.length;
  }
}
void main() {
  final cadastro = CadastroProdutos();
  print('produto mais caro: ${cadastro.produtoMaisCaro()}');
  print('produto mais barato: ${cadastro.produtoMaisBarato()}');
  print(
    'valor medio dos produtos: ${cadastro.valorMedio().toStringAsFixed(2)}',
  );
}
