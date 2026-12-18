import 'dart:io';

int calcularPotencia(int base, int exponente) {
  if (exponente == 0) return 1;
  return base * calcularPotencia(base, exponente - 1);
}

void main() {
  try {
    stdout.write('Introduce la base:');
    int base = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Introduce un exponente:');
    int exp = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (base < 0 || exp < 0) {
      print('Error los números deben ser positivos');
    }

    print('$base elevado a $exp = ${calcularPotencia(base, exp)}');
  } on FormatException {
    print('Error debes introducir números enteros');
  }
}
