library examen_2025;

// ============================================================================
// EJERCICIO 1: Distancia Hamming
// ============================================================================
int distanciaHamming(
  String stringA,
  String stringB, {
  bool caseSensitive = true,
}) {
  // Si las longitudes no coinciden, devolvemos -1
  if (stringA.length != stringB.length) {
    return -1;
  }

  // Si no distingue mayúsculas/minúsculas, normalizamos ambos textos
  String cadena1 = caseSensitive ? stringA : stringA.toLowerCase();
  String cadena2 = caseSensitive ? stringB : stringB.toLowerCase();

  int diferencias = 0;
  for (int i = 0; i < cadena1.length; i++) {
    if (cadena1[i] != cadena2[i]) {
      diferencias++;
    }
  }

  return diferencias;
}

// ============================================================================
// EJERCICIO 2: Comprobar si una lista es sublista contigua en el mismo orden
// ============================================================================
bool esSublista(List<int> lista, List<int> sublista) {
  // Una lista vacía siempre está contenida; si sublista es mayor que lista, false
  if (sublista.isEmpty) return true;
  if (sublista.length > lista.length) return false;

  // Recorremos 'lista' hasta la última posición donde aún cabe 'sublista'
  for (int i = 0; i <= lista.length - sublista.length; i++) {
    bool coincide = true;

    for (int j = 0; j < sublista.length; j++) {
      if (lista[i + j] != sublista[j]) {
        coincide = false;
        break;
      }
    }

    if (coincide) {
      return true;
    }
  }

  return false;
}