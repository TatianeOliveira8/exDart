class Funcionario {
  String nome;
  double salario;

  Funcionario({required this.nome, required this.salario});

  void reajustarSalario() {
    salario += salario * 0.25;
  }
}

void main() {
  final funcionario = Funcionario(nome: 'alguem', salario: 2000.0);
  funcionario.reajustarSalario();

  print('funcionario: ${funcionario.nome}');
  print( 'salario com reajuste de 25%: R\$ ${funcionario.salario.toStringAsFixed(2)}',
  );
}