enum Orientacion { horizontal, vertical }

class BanderaFranjas {
  Orientacion orientacion;
  List<String> colores;
  String? nombre;

  BanderaFranjas(this.orientacion, this.colores, [this.nombre]);

  // Mostrar bandera
  void mostrarBandera() {
    print(nombre ?? "Sin nombre");

    if (orientacion == Orientacion.horizontal) {
      for (String color in colores) {
        print("---------- $color ----------");
      }
    } else {
      print(colores.join(" | "));
    }
  }

  // Comprobar si los colores son iguales
  bool mismosColores(BanderaFranjas otra) {
    if (colores.length != otra.colores.length) {
      return false;
    }

    for (int i = 0; i < colores.length; i++) {
      if (colores[i] != otra.colores[i]) {
        return false;
      }
    }

    return true;
  }

  // Comparar dos banderas
  bool sonIdenticas(BanderaFranjas otra) {
    return orientacion == otra.orientacion &&
        mismosColores(otra);
  }

  // Mismas franjas con distinta orientación
  bool distintaOrientacion(BanderaFranjas otra) {
    return orientacion != otra.orientacion &&
        mismosColores(otra);
  }

  // Invertir colores
  void invertirColores() {
    colores = colores.reversed.toList();
  }

  // Invertir orientación
  void invertirOrientacion() {
    if (orientacion == Orientacion.horizontal) {
      orientacion = Orientacion.vertical;
    } else {
      orientacion = Orientacion.horizontal;
    }
  }
}

void main() {
  BanderaFranjas b1 = BanderaFranjas(
    Orientacion.horizontal,
    ["Rojo", "Blanco", "Azul"],
    "País 1",
  );

  BanderaFranjas b2 = BanderaFranjas(
    Orientacion.vertical,
    ["Rojo", "Blanco", "Azul"],
    "País 2",
  );

  b1.mostrarBandera();
  b2.mostrarBandera();

  print(b1.sonIdenticas(b2));
  print(b1.distintaOrientacion(b2));

  b1.invertirColores();
  b1.invertirOrientacion();

  b1.mostrarBandera();
}