import 'ejercicio11.dart' show Fraccion;

// Mixin genérico
mixin Comparable<T> {
  int compararCon(T otro);

  bool esMayorQue(T otro) {
    return compararCon(otro) > 0;
  }

  bool esMenosQue(T otro) {
    return compararCon(otro) < 0;
  }

  bool esIgualA(T otro) {
    return compararCon(otro) == 0;
  }

  bool esMayorOIgualQue(T otro) {
    return compararCon(otro) >= 0;
  }

  bool esMenorOIgualQue(T otro) {
    return compararCon(otro) <= 0;
  }

  bool esDistintoQue(T otro) {
    return compararCon(otro) != 0;
  }
}

// Clase que utiliza el mixin
class FraccionComparable extends Fraccion with Comparable<Fraccion> {
  FraccionComparable(int numerador, int denominador)
    : super(numerador, denominador);

  @override
  int compararCon(Fraccion otra) {
    int valor1 = numerador * otra.denominador;
    int valor2 = otra.numerador * denominador;

    return valor1.compareTo(valor2);
  }
}

void main() {
  FraccionComparable f1 = FraccionComparable(1, 2);
  FraccionComparable f2 = FraccionComparable(1, 3);

  print(f1.esMayorQue(f2));
  print(f1.esMenosQue(f2));
  print(f1.esIgualA(f2));
  print(f1.esMayorOIgualQue(f2));
  print(f1.esMenorOIgualQue(f2));
  print(f1.esDistintoQue(f2));
}
