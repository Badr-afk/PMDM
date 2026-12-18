class Persona {
  String nombre;
  int edad;
  double altura;

  // Constructor
  Persona(this.nombre, this.edad, this.altura);

  // Método de descripción
  void personaDescripcion() {
    print("Mi nombre es $nombre. Tengo $edad años, "
        "tengo $altura metros de altura.");
  }

  @override
  String toString() {
    return "Nombre: $nombre, Edad: $edad, Altura: $altura";
  }
}

void main() {
  Persona p1 = Persona("Andrea", 36, 1.84);
  Persona p2 = Persona("Pablo", 25, 1.75);

  p1.personaDescripcion();
  p2.personaDescripcion();

  print(p1.toString());
  print(p2.toString());
}