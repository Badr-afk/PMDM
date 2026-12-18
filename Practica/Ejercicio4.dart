
contarAprobados(List<double> lista) {
  int aprobados = 0;
  for (double nota in lista) {
    if (nota >= 5) {
      aprobados++;
    }
  }
  print('El número de notas aprobadas es de:$aprobados');
}

void main() {
  List<double> notas = [4.5, 7.0, 8.2, 3.9, 6.0, 9.5];

  contarAprobados(notas);
}
