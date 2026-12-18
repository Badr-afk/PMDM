import 'package:test/test.dart';
import 'package:ejercicios_dart/ejercicio4.dart';
import 'package:ejercicios_dart/ejercicio5.dart';

void main() {
  group("Pruebas de Punto", () {

    test("Constructor", () {
      Punto p = Punto(1, 2, 3);

      expect(p.x, 1);
      expect(p.y, 2);
      expect(p.z, 3);
    });

    test("Trasladar X", () {
      Punto p = Punto(1, 2, 3);

      p.trasladarX(5);

      expect(p.x, 6);
    });

    test("Trasladar Y", () {
      Punto p = Punto(1, 2, 3);

      p.trasladarY(5);

      expect(p.y, 7);
    });

    test("Trasladar Z", () {
      Punto p = Punto(1, 2, 3);

      p.trasladarZ(5);

      expect(p.z, 8);
    });

    test("toString", () {
      Punto p = Punto(1, 2, 3);

      expect(p.toString(), "(1.0, 2.0, 3.0)");
    });
  });

  group("Pruebas de Vector", () {

    test("Constructor y componentes", () {
      Vector v = Vector(Punto(1, 1, 1), Punto(3, 4, 5));

      expect(v.inicio.x, 1);
      expect(v.fin.x, 3);
      expect(v.x, 2);
      expect(v.y, 3);
      expect(v.z, 4);
    });

    test("Trasladar X", () {
      Vector v = Vector(Punto(0, 0, 0), Punto(1, 2, 3));

      v.trasladarX(5);

      expect(v.inicio.x, 5);
      expect(v.fin.x, 6);
      expect(v.x, 1);
    });

    test("Trasladar Y", () {
      Vector v = Vector(Punto(0, 0, 0), Punto(1, 2, 3));

      v.trasladarY(5);

      expect(v.inicio.y, 5);
      expect(v.fin.y, 7);
      expect(v.y, 2);
    });

    test("Trasladar Z", () {
      Vector v = Vector(Punto(0, 0, 0), Punto(1, 2, 3));

      v.trasladarZ(5);

      expect(v.inicio.z, 5);
      expect(v.fin.z, 8);
      expect(v.z, 3);
    });

    test("Multiplicar por escalar", () {
      Vector v = Vector(Punto(0, 0, 0), Punto(1, 2, 3));

      Vector resultado = v.multiplicarPorEscalar(2);

      expect(resultado.x, 2);
      expect(resultado.y, 4);
      expect(resultado.z, 6);
    });

    test("Sumar vectores", () {
      Vector v1 = Vector(Punto(0, 0, 0), Punto(1, 2, 3));
      Vector v2 = Vector(Punto(0, 0, 0), Punto(2, 3, 4));

      Vector resultado = v1.sumar(v2);

      expect(resultado.x, 3);
      expect(resultado.y, 5);
      expect(resultado.z, 7);
    });

    test("Producto vectorial", () {
      Vector v1 = Vector(Punto(0, 0, 0), Punto(1, 0, 0));
      Vector v2 = Vector(Punto(0, 0, 0), Punto(0, 1, 0));

      Vector resultado = v1.productoVectorial(v2);

      expect(resultado.x, 0);
      expect(resultado.y, 0);
      expect(resultado.z, 1);
    });

    test("toString", () {
      Vector v = Vector(Punto(0, 0, 0), Punto(1, 2, 3));

      expect(
        v.toString(),
        "(0.0, 0.0, 0.0) -> (1.0, 2.0, 3.0)",
      );
    });
  });
}