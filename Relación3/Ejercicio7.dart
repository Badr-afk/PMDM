import 'dart:io';

void main() {
  print('Dame una frase');
  String frase = stdin.readLineSync() ?? '';

  print('Dame una subcadena');
  String subcadena = stdin.readLineSync() ?? '';

  if (frase.contains(subcadena)) {
    int primera = frase.indexOf(subcadena);
    int ultima = frase.lastIndexOf(subcadena);
    print('La subcadena SÍ está contenida.');
    print('Primera aparición (índice): $primera');
    print('Última aparición (índice): $ultima');
  } else {
    print('La subcadena NO se encuentra en la frase.');
  }
}
