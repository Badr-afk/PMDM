import 'dart:io';
import 'dart:math';

void main() {
  int secreto = Random().nextInt(100) + 1;
  int intentos = 0;
  int? apuesta;

  print('He pensado un número entre 1 y 100.');

  while (apuesta != secreto) {
    stdout.write('Introduce el número:');
    try {
      apuesta = int.parse(stdin.readLineSync()!);
      intentos++;

      if (apuesta < secreto) {
        print('Te quedaste corto');
      } else if (apuesta > secreto) {
        print('Te pasaste una barbaridad');
      } else {
        print('Enhorabuena acertaste el numero secreto que era el: $secreto,con un número de intentos de $intentos veces.');
      }
    } on FormatException {
      print('Introduzca un valor correcto');
    }
  }
}
