import 'validaciones.dart';

void main() {
  print('Color #982A3B: ${esColorHexValido('#982A3B')}'); // true
  print('Color 882244: ${esColorHexValido('882244')}');   // false
  print('URL: ${esUrlValida('https://iesplayamar.es')}');
  print('Email: ${esEmailValido('alumno@iesplayamar.es')}');
  print('DNI: ${esDniValido('12345678Z')}');
}