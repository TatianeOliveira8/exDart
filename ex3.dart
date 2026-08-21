class Numeros {
  List<int> numeros;

  Numeros({required this.numeros}) : assert(numeros.length == 5);

  int somarPares() {
    int soma = 0;

    for (final numero in numeros) {
      if (numero % 2 == 0) {
        soma += numero;
      }
    }

    return soma;
  }

  int somarImpares() {
    int soma = 0;

    for (final numero in numeros) {
      if (numero % 2 != 0) {
        soma += numero;
      }
    }

    return soma;
  }
}

void main() {
  final numeros = Numeros(numeros: [1, 2, 3, 4, 5]);
  print('soma pares: ${numeros.somarPares()}');
  print('soma impares: ${numeros.somarImpares()}');
}
