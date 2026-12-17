class Punto {
  double x;
  double y;
  double z;

  Punto(this.x, this.y, this.z);

  // Traslación horizontal
  void trasladarX(double cantidad) {
    x += cantidad;
  }

  // Traslación vertical
  void trasladarY(double cantidad) {
    y += cantidad;
  }

  // Traslación en la cota
  void trasladarZ(double cantidad) {
    z += cantidad;
  }

  @override
  String toString() {
    return "($x, $y, $z)";
  }
}

void main() {
  Punto p1 = Punto(2, 4, 6);

  print(p1);

  p1.trasladarX(5);
  p1.trasladarY(2);
  p1.trasladarZ(-3);

  print(p1);
}
