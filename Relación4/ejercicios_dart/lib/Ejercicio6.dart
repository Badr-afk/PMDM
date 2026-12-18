import 'dart:math';

import 'ejercicio4.dart' show Punto;

class Vector {
  Punto origen;
  Punto destino;

  Vector(this.origen, this.destino);

  double get x => destino.x - origen.x;
  double get y => destino.y - origen.y;
  double get z => destino.z - origen.z;

  // Producto escalar
  double productoEscalar(Vector otro) {
    return x * otro.x + y * otro.y + z * otro.z;
  }

  // Multiplicar por un escalar
  Vector multiplicarPorEscalar(double escalar) {
    return Vector(
      Punto(origen.x, origen.y, origen.z),
      Punto(
        origen.x + x * escalar,
        origen.y + y * escalar,
        origen.z + z * escalar,
      ),
    );
  }

  // Sumar vectores
  Vector suma(Vector otro) {
    return Vector(
      Punto(origen.x, origen.y, origen.z),
      Punto(destino.x + otro.x, destino.y + otro.y, destino.z + otro.z),
    );
  }

  // Calcular módulo
  double modulo() {
    return sqrt(x * x + y * y + z * z);
  }

  @override
  String toString() {
    return "$origen -> $destino";
  }
}

void main() {
  Vector v1 = Vector(Punto(0, 0, 0), Punto(3, 4, 0));

  Vector v2 = Vector(Punto(0, 0, 0), Punto(2, 1, 0));

  print("Producto escalar: ${v1.productoEscalar(v2)}");
  print("Multiplicación: ${v1.multiplicarPorEscalar(2)}");
  print("Suma: ${v1.suma(v2)}");
  print("Módulo: ${v1.modulo()}");
}
