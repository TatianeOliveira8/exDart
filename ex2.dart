class Triangulo {
  double base;
  double altura;

  Triangulo({required this.base, required this.altura});

  double calcularArea() {
    return (base * altura) / 2;
  }
}
void main() {
  final triangulo = Triangulo(base: 10, altura: 6);
  print('area do triangulo: ${triangulo.calcularArea()}');
}