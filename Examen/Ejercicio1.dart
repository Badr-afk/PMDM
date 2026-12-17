import 'dart:io';
void main() {
  double importe, resultado;
  String divisa;
  const divisaEUR = 'EUR';
  const divisaUSD = 'USD';

  stdout.write('Introduce el número:');
  try {
    importe = double.parse(stdin.readLineSync() ?? '');
    if (importe < 0) {
      print('El importe no puede ser negativo');
    }
    stdout.write('Inserte la divisa:');

    divisa = stdin.readLineSync() ?? '';

    if (divisa == divisaEUR) {
      resultado = importe * 1;

      print('Tu $importe en EUR es de ${resultado.toStringAsFixed(2)} euros');
    } else if (divisa == divisaUSD) {
      resultado = importe * 1.08;

      print('Tu $importe en USD es de ${resultado.toStringAsFixed(2)} dolares');
    }
  } on FormatException {
    print('Error:Valor incorrecto,programa finalizado');
  }
}
