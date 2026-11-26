enum Rol { admin, usuario }

void main() {
  String base = 'Contenido: ';
  int entero = 42;
  double decimal = 3.14;
  bool booleano = true;
  List<int> lista = [1, 2, 3];
  Map<String, int> mapa = {'a': 1};
  Rol rol = Rol.admin;
  Set<String> conjunto = {'uno', 'dos'};

  print(base + entero.toString());
  print(base + decimal.toString());
  print(base + booleano.toString());
  print(base + lista.toString());
  print(base + mapa.toString());
  print(base + rol.toString());
  print(base + conjunto.toString());
}
