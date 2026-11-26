import 'dart:io';

void main() {
  stdout.write('Introduce una frase: ');
  String frase = stdin.readLineSync() ?? '';

  // 1. Palabras en orden contrario
  String palabrasInvertidas = frase.split(' ').reversed.join(' ');
  print('Palabras invertidas: $palabrasInvertidas');

  // 2. Carácter a carácter en orden inverso
  String caracteresInvertidos = frase.split('').reversed.join('');
  print('Caracteres invertidos: $caracteresInvertidos');

  // 3. Comprobación de palíndromo (limpiando espacios y tildes básicas)
  String limpia = frase
      .toLowerCase()
      .replaceAll(' ', '')
      .replaceAll('á', 'a')
      .replaceAll('é', 'e')
      .replaceAll('í', 'i')
      .replaceAll('ó', 'o')
      .replaceAll('ú', 'u');

  String limpiaInvertida = limpia.split('').reversed.join('');

  if (limpia.isNotEmpty && limpia == limpiaInvertida) {
    print('La frase ES un palíndromo.');
  } else {
    print('La frase NO es un palíndromo.');
  }
}