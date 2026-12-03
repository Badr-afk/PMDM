import 'dart:io';
import 'Ejercicio17.dart';

void main() {
  stdout.write('Introduce la primera cadena: ');
  String cadena1 = stdin.readLineSync() ?? '';

  stdout.write('Introduce la segunda cadena: ');
  String cadena2 = stdin.readLineSync() ?? '';

  // 1. Llamada con caseSensitive a false
  int distInsensitive = distanciaHamming(cadena1, cadena2, caseSensitive: false);

  if (distInsensitive == -1) {
    print('Error: Las cadenas deben tener la misma longitud.');
    return;
  }

  print('Distancia Hamming (case-insensitive): $distInsensitive');

  // 2. Llamada sin pasar el parámetro opcional (por defecto caseSensitive = true)
  int distSensitive = distanciaHamming(cadena1, cadena2);
  print('Distancia Hamming (case-sensitive): $distSensitive');
}