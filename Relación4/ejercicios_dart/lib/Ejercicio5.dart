import 'ejercicio4.dart' show Punto;

class Vector {
  Punto inicio;
  Punto fin;

  Vector(this.inicio, this.fin);

  // Componentes del vector
  double get x => fin.x - inicio.x;
  double get y => fin.y - inicio.y;
  double get z => fin.z - inicio.z;

  // Traslación horizontal
  void trasladarX(double cantidad) {
    inicio.trasladarX(cantidad);
    fin.trasladarX(cantidad);
  }

  // Traslación vertical
  void trasladarY(double cantidad) {
    inicio.trasladarY(cantidad);
    fin.trasladarY(cantidad);
  }

  // Traslación en Z
  void trasladarZ(double cantidad) {
    inicio.trasladarZ(cantidad);
    fin.trasladarZ(cantidad);
  }

  // Multiplicar por un escalar
  Vector multiplicarPorEscalar(double escalar) {
    return Vector(
      Punto(inicio.x, inicio.y, inicio.z),
      Punto(
        inicio.x + x * escalar,
        inicio.y + y * escalar,
        inicio.z + z * escalar,
      ),
    );
  }

  // Sumar dos vectores
  Vector sumar(Vector otro) {
    return Vector(
      Punto(inicio.x, inicio.y, inicio.z),
      Punto(fin.x + otro.x, fin.y + otro.y, fin.z + otro.z),
    );
  }

  // Producto vectorial
  Vector productoVectorial(Vector otro) {
    return Vector(
      Punto(0, 0, 0),
      Punto(
        y * otro.z - z * otro.y,
        z * otro.x - x * otro.z,
        x * otro.y - y * otro.x,
      ),
    );
  }

  @override
  String toString() {
    return "$inicio -> $fin";
  }
}

void main() {
  Vector v1 = Vector(Punto(0, 0, 0), Punto(2, 3, 4));

  Vector v2 = Vector(Punto(0, 0, 0), Punto(1, 2, 3));

  print("Vector 1: $v1");
  print("Vector 2: $v2");

  print("Suma: ${v1.sumar(v2)}");
  print("Multiplicación: ${v1.multiplicarPorEscalar(2)}");
  print("Producto vectorial: ${v1.productoVectorial(v2)}");

  v1.trasladarX(3);

  print("Vector trasladado: $v1");
}
