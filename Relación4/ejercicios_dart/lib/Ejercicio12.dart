import 'ejercicio11.dart' show Fraccion;

class FraccionComparable extends Fraccion {
  FraccionComparable(int numerador, int denominador)
    : super(numerador, denominador);

  bool esMayorQue(Fraccion otra) {
    return numerador * otra.denominador > otra.numerador * denominador;
  }

  bool esMenosQue(Fraccion otra) {
    return numerador * otra.denominador < otra.numerador * denominador;
  }

  bool esIgualA(Fraccion otra) {
    return numerador * otra.denominador == otra.numerador * denominador;
  }

  bool esMayorOIgualQue(Fraccion otra) {
    return esMayorQue(otra) || esIgualA(otra);
  }

  bool esMenorOIgualQue(Fraccion otra) {
    return esMenosQue(otra) || esIgualA(otra);
  }

  bool esDistintoQue(Fraccion otra) {
    return !esIgualA(otra);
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
