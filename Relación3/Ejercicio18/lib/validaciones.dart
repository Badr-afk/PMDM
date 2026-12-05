library validaciones;

bool esColorHexValido(String color) {
  return RegExp(r'^#([0-9A-Fa-f]{3}|[0-9A-Fa-f]{6})$').hasMatch(color);
}

bool esEmailValido(String email) {
  return RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,6}$').hasMatch(email);
}

bool esUrlValida(String url) {
  return RegExp(
    r'^(https?:\/\/)?([\w\-]+\.)+[\w\-]+(\/[\w\-._~:/?#[\]@!$&()*+,;=]*)?$',
  ).hasMatch(url);
}

bool esDniValido(String dni) {
  final match = RegExp(r'^(\d{8})([A-HJ-NP-TV-Z])$').firstMatch(dni.toUpperCase());
  if (match == null) return false;

  int numero = int.parse(match.group(1)!);
  String letra = match.group(2)!;
  const letras = 'TRWAGMYFPDXBNJZSQVHLCKE';

  return letras[numero % 23] == letra;
}