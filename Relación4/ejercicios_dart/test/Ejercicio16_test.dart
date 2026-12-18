import 'package:test/test.dart';
import 'package:ejercicios_dart/ejercicio11.dart';

void main() {
  group("Pruebas de Fraccion", () {
    test("Constructor", () {
      Fraccion f = Fraccion(1, 2);

      expect(f.numerador, 1);
      expect(f.denominador, 2);
    });

    test("Sumar", () {
      Fraccion f1 = Fraccion(1, 2);
      Fraccion f2 = Fraccion(1, 3);

      expect(f1.sumar(f2).toString(), "5/6");
    });

    test("Restar", () {
      Fraccion f1 = Fraccion(1, 2);
      Fraccion f2 = Fraccion(1, 3);

      expect(f1.restar(f2).toString(), "1/6");
    });

    test("Multiplicar", () {
      Fraccion f1 = Fraccion(1, 2);
      Fraccion f2 = Fraccion(1, 3);

      expect(f1.multiplicar(f2).toString(), "1/6");
    });

    test("Dividir", () {
      Fraccion f1 = Fraccion(1, 2);
      Fraccion f2 = Fraccion(1, 3);

      expect(f1.dividir(f2).toString(), "3/2");
    });

    test("Simplificar", () {
      Fraccion f = Fraccion(4, 8);

      expect(f.simplificar().toString(), "1/2");
    });

    test("Máximo común divisor", () {
      expect(Fraccion.mcd(12, 8), 4);
    });

    test("toString", () {
      Fraccion f = Fraccion(3, 4);

      expect(f.toString(), "3/4");
    });

    test("Denominador igual a 0", () {
      expect(() => Fraccion(1, 0), throwsArgumentError);
    });

    test("División entre 0", () {
      Fraccion f1 = Fraccion(1, 2);
      Fraccion f2 = Fraccion(0, 1);

      expect(() => f1.dividir(f2), throwsArgumentError);
    });

    test("Denominador negativo", () {
      Fraccion f = Fraccion(1, -2);

      expect(f.toString(), "-1/2");
    });

    test("Simplificar fracción igual a cero", () {
      Fraccion f = Fraccion(0, 8);

      expect(f.simplificar().toString(), "0/1");
    });
  });
}
