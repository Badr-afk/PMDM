import 'package:ejercicio17/factorial.dart';
import 'package:test/test.dart';

void main() {
  test('Factorial de números positivos', () {
    expect(factorial(5), equals(120));
    expect(factorial(4), equals(24));
  });

  test('Casos base: factorial de 0 y 1 debe ser 1', () {
    expect(factorial(0), equals(1));
    expect(factorial(1), equals(1));
  });

  test('Factorial de número negativo lanza ArgumentError', () {
    expect(() => factorial(-3), throwsArgumentError);
  });
}