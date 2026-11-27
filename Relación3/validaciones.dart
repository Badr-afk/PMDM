library validaciones;

// Ejercicio 8: Color RGB Hexadecimal (#FFF o #FFFFFF)
bool esColorHexValido(String color) {
  final regex = RegExp(r'^#([0-9A-Fa-f]{3}|[0-9A-Fa-f]{6})$');
  return regex.hasMatch(color);
}

// Ejercicio 9: URL válida
bool esUrlValida(String url) {
  final regex = RegExp(
    r'^(https?:\/\/)?([\w\-]+\.)+[\w\-]+(\/[\w\-._~:/?#[\]@!$&()*+,;=]*)?$',
  );
  return regex.hasMatch(url);
}

// Ejercicio 10: Correo electrónico válido
bool esEmailValido(String email) {
  final regex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,6}$');
  return regex.hasMatch(email);
}

// Ejercicio 11: DNI español (8 dígitos + letra de control oficial)
bool esDniValido(String dni) {
  final regex = RegExp(r'^(\d{8})([A-HJ-NP-TV-Z])$');
  final match = regex.firstMatch(dni.toUpperCase());

  if (match == null) return false;

  int numero = int.parse(match.group(1)!);
  String letra = match.group(2)!;
  const String tablaLetras = 'TRWAGMYFPDXBNJZSQVHLCKE';

  return tablaLetras[numero % 23] == letra;
}