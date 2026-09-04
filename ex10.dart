class Estoque {
  Map<String, int> produtos = {'arroz': 10, 'feijao': 0, 'macarrao': 8};

  void adicionarProduto(String nome, int quantidade) {
    produtos[nome] = (produtos[nome] ?? 0) + quantidade;
  }

  void removerQuantidade(String nome, int quantidade) {
    if (!produtos.containsKey(nome)) {
      return;
    }

    if (quantidade >= produtos[nome]!) {
      produtos[nome] = 0;
      return;
    }

    produtos[nome] = produtos[nome]! - quantidade;
  }

  int consultarEstoque(String nome) {
    return produtos[nome] ?? 0;
  }

  List<String> estoqueZero() {
    final semEstoque = <String>[];

    for (final produto in produtos.entries) {
      if (produto.value == 0) {
        semEstoque.add(produto.key);
      }
    }

    return semEstoque;
  }
}

void main() {
  final estoque = Estoque();

  estoque.adicionarProduto('leite', 5);
  estoque.removerQuantidade('arroz', 3);
  print('estoque de arroz: ${estoque.consultarEstoque('arroz')}');
  print('produto sem estoque: ${estoque.estoqueZero()}');
}
