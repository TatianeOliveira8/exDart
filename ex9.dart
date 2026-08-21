class Turma {
  List<String> alunos = ['joao', 'maria', 'pedro'];
  Map<String, double> notas = {'joao': 7.5,'maria': 8.2,'pedro': 5.9};

  List<String> aprovados() {
    final aprovados = <String>[];

    for (final aluno in alunos) {
      final nota = notas[aluno] ?? 0;
      if (nota >= 6) {
        aprovados.add(aluno);
      }
    }

    return aprovados;
  }
}

void main() {
  final turma = Turma();
  print('aprovados: ${turma.aprovados()}');
}
