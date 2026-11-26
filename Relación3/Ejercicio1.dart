import 'dart:io';

int sumarNaturales(int n) {
  int suma = 0;
  for (int i = 1; i <= n; i++) {
    suma += i;
  }
  return suma;
}

void main() {
  stdout.write('Introduce un número: ');

  try {
    int n = int.parse(stdin.readLineSync()!);
    print('La suma es: ${sumarNaturales(n)}');
  } catch (e) {
    print('Error: Debes introducir un número entero válido.');
  }
}