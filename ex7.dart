class ContadorPalavras {
  List<String> palavras = ['billie','laufey','billie', 'mitski'];

  Map<String, int> contarPalavras() {
    final quantidade = <String, int>{};

    for (final palavra in palavras) {
      final palavraMinuscula = palavra.toLowerCase();
      quantidade[palavraMinuscula] = (quantidade[palavraMinuscula] ?? 0) + 1;
    }

    return quantidade;
  }
}

void main() {
  final contador = ContadorPalavras();
  print('quantidade de palavras: ${contador.contarPalavras()}');
}
