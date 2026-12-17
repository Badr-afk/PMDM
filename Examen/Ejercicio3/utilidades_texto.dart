library utilidades_texto;

bool esMatricula(String matricula) =>
    RegExp(r'[0-9]{4}-[A-Z]{3}').hasMatch(matricula) ||
    RegExp(r'[0-9]{4}[A-Z]{3}').hasMatch(matricula);

void analizaFrase(String frase) {
  //Frase al reves
  String palabrasInvertidas = frase.split(' ').reversed.join(' ');
  print('Palabras invertidas sin espacios: $palabrasInvertidas');
  //Comprobar si es palindroma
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
