class Numeros {
  List<int> numeros;

  Numeros({required this.numeros});

  int maiorValor() {
    int maior = numeros[0];
    for (int i = 1; i < numeros.length; i++) {
      if (numeros[i] > maior) {
        maior = numeros[i];
      }
    }
    return maior;
  }
}
void main() {
  final numeros = Numeros(numeros: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
  print('maior valor: ${numeros.maiorValor()}');
}