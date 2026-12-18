import 'dart:io';

double calcularAreaRectangulo(double base, double altura) {
  return base * altura;
}

void main() {
  try {
    stdout.write('Introduce la base:');
    double base = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Introduce la altura:');
    double altura = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (base < 0 || altura < 0) {
      print('Error:debes introducir un número posisitvo');
    }
    print(
      'El area = ${calcularAreaRectangulo(base, altura).toStringAsFixed(2)}',
    );
  } on FormatException {
    print('Error debes introducir un número entero');
  }
}
