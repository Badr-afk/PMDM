import 'dart:math';

abstract class Figura {
  double get area;
  double get perimetro;

  void printValores() {
    print("Figura: $runtimeType");
    print("Área: $area");
    print("Perímetro: $perimetro");
    print("----------------");
  }
}

// Clase Cuadrado
class Cuadrado extends Figura {
  final double lado;

  Cuadrado(this.lado);

  @override
  double get area => lado * lado;

  @override
  double get perimetro => 4 * lado;
}

// Clase Circulo
class Circulo extends Figura {
  final double radio;

  Circulo(this.radio);

  @override
  double get area => pi * radio * radio;

  @override
  double get perimetro => 2 * pi * radio;
}

// Clase Triangulo
class Triangulo extends Figura {
  final double lado1;
  final double lado2;
  final double lado3;

  Triangulo(this.lado1, this.lado2, this.lado3);

  @override
  double get perimetro => lado1 + lado2 + lado3;

  @override
  double get area {
    double s = perimetro / 2;

    return sqrt(
      s * (s - lado1) * (s - lado2) * (s - lado3),
    );
  }
}

void main() {
  List<Figura> figuras = [
    Cuadrado(5),
    Circulo(3),
    Triangulo(3, 4, 5),
  ];

  for (Figura figura in figuras) {
    figura.printValores();
  }
}