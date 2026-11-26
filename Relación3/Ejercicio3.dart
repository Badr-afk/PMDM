void main() {
  String frase = "Hola buenas tardes";

  if (frase == frase.toUpperCase()) {
    print('La frase esta em ,mayuscula');
  } else if (frase == frase.toLowerCase()) {
    print('La frase esta en minuscular');
  } else {
    print('La frase no esta variada');
  }

  // String multilínea usando triple comilla (''' o """)
  String multilinea = '''
  Esta es la primera línea.
  Esta es la segunda línea.
  Y esta la tercera, respetando saltos de línea.''';

  print('\n--- String Multilínea ---\n$multilinea');
}
