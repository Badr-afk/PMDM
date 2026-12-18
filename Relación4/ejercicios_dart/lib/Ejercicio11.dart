class Fraccion {
  final int numerador;
  final int denominador;

  // Constructor
  Fraccion(int numerador, int denominador)
    : numerador = denominador < 0 ? -numerador : numerador,
      denominador = denominador.abs() {
    if (denominador == 0) {
      throw ArgumentError("El denominador no puede ser 0");
    }
  }

  // Sumar
  Fraccion sumar(Fraccion otra) {
    return Fraccion(
      numerador * otra.denominador + otra.numerador * denominador,
      denominador * otra.denominador,
    ).simplificar();
  }

  // Restar
  Fraccion restar(Fraccion otra) {
    return Fraccion(
      numerador * otra.denominador - otra.numerador * denominador,
      denominador * otra.denominador,
    ).simplificar();
  }

  // Multiplicar
  Fraccion multiplicar(Fraccion otra) {
    return Fraccion(
      numerador * otra.numerador,
      denominador * otra.denominador,
    ).simplificar();
  }

  // Dividir
  Fraccion dividir(Fraccion otra) {
    if (otra.numerador == 0) {
      throw ArgumentError("No se puede dividir entre 0");
    }

    return Fraccion(
      numerador * otra.denominador,
      denominador * otra.numerador,
    ).simplificar();
  }

  // Máximo común divisor
  static int mcd(int a, int b) {
    a = a.abs();
    b = b.abs();

    while (b != 0) {
      int resto = a % b;
      a = b;
      b = resto;
    }

    return a;
  }

  // Simplificar
  Fraccion simplificar() {
    int divisor = mcd(numerador, denominador);

    return Fraccion(numerador ~/ divisor, denominador ~/ divisor);
  }

  @override
  String toString() {
    return "$numerador/$denominador";
  }
}

void main() {
  Fraccion f1 = Fraccion(1, 2);
  Fraccion f2 = Fraccion(1, 3);

  print("Suma: ${f1.sumar(f2)}");
  print("Resta: ${f1.restar(f2)}");
  print("Multiplicación: ${f1.multiplicar(f2)}");
  print("División: ${f1.dividir(f2)}");

  Fraccion f3 = Fraccion(4, 8);

  print("Simplificada: ${f3.simplificar()}");
  print("MCD: ${Fraccion.mcd(12, 8)}");
}
