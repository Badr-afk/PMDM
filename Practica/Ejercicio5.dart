import 'dart:io';

void main() {
  print('Dame una pálabra:');
  String palabra = stdin.readLineSync() ?? '';

  print('La longitud de la palabra es:${palabra.length}');
  print('La palabra en mayuscula:${palabra.toUpperCase()}');
  print('Contiene la letra a=${palabra.contains('a')}');
  print('Los primeros caracteres son: ${palabra.substring(0,4)}');
}
