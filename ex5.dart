class CadastroNotas {
  Map<String, double> nomesMedias = {'alguem': 7.5,'gabriel': 8.2,'fernanda': 5.9,'ellie': 9.1,'john': 6.0};

  List<String> aprovados() {
    final aprovados = <String>[];
    for (final aluno in nomesMedias.entries) {
      if (aluno.value >= 6) {
        aprovados.add(aluno.key);
      }
    }

    return aprovados;
  }
}
void main() {
  final cadastro = CadastroNotas();
  print('aprovados: ${cadastro.aprovados()}');
}
