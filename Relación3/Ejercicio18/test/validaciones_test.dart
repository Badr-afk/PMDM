import 'package:ejercicio18/validaciones.dart';
import 'package:test/test.dart';

void main() {
  group('Pruebas de Color Hexadecimal', () {
    test('Colores válidos de 3 y 6 dígitos', () {
      expect(esColorHexValido('#FFF'), isTrue);
      expect(esColorHexValido('#982A3B'), isTrue);
    });

    test('Colores inválidos sin almohadilla o longitud incorrecta', () {
      expect(esColorHexValido('982A3B'), isFalse);
      expect(esColorHexValido('#12345'), isFalse);
      expect(esColorHexValido('#ZZZZZZ'), isFalse);
    });
  });

  group('Pruebas de Correo Electrónico', () {
    test('Emails con formato correcto', () {
      expect(esEmailValido('alumno@iesplayamar.es'), isTrue);
      expect(esEmailValido('badr.dev@dominio.com'), isTrue);
    });

    test('Emails mal formados', () {
      expect(esEmailValido('alumnoiesplayamar.es'), isFalse);
      expect(esEmailValido('alumno@dominio'), isFalse);
    });
  });

  group('Pruebas de URL', () {
    test('URLs válidas con y sin protocolo', () {
      expect(esUrlValida('https://iesplayamar.es'), isTrue);
      expect(esUrlValida('www.github.com/Badr-afk'), isTrue);
    });

    test('URLs inválidas', () {
      expect(esUrlValida('htp://mal'), isFalse);
      expect(esUrlValida('sin_punto'), isFalse);
    });
  });

  group('Pruebas de DNI Español', () {
    test('DNI con letra correcta', () {
      expect(esDniValido('12345678Z'), isTrue);
    });

    test('DNI con letra incorrecta o formato inválido', () {
      expect(esDniValido('12345678A'), isFalse);
      expect(esDniValido('1234Z'), isFalse);
    });
  });
}