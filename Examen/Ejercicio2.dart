import 'dart:io';

//Funciones
void generarEtiqueta(String producto, [String? categoria, String? descuento]) {
  if (descuento == null) {
    print('Nombre:$producto,${categoria ?? "General"},sin descuento');
  } else {
    print('Nombre:$producto,${categoria ?? "General"},$descuento');
  }
}

int potenciaRecursiva(int base, int exponente) {
  int resultado = 1;
  if (base < 0 || exponente < 0) {
    print('Error la base ni el exponente no pueden ser negativos');
  } else {
    for (int i = 0; i < exponente; i++) {
      resultado *= base;
    }
  }
  return resultado;
}

void anadirIVA(List<double>lista)=>lista.map((p)=>p*0.21);
//Main
void main() {
  List<double> precios = [1, 2, 3, 4];

  anadirIVA(precios);

  print('$precios');
}
