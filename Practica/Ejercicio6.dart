void main() {
  Map<String, int> edades = {'Carlos': 20, 'Lucía': 22, 'Marcos': 19};

  edades['Sofía'] = 21;
  edades['Carlos'] = 21;

  edades.forEach((nombre, edad) {
    print('$nombre tiene $edad años');
  });
}
