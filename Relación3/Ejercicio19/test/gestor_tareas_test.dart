import 'package:ejercicio19/gestor_tareas.dart';
import 'package:test/test.dart';

void main() {
  late GestorTareas gestor;

  // Se ejecuta antes de cada test individual para aislar las pruebas
  setUp(() {
    gestor = GestorTareas();
  });

  group('Añadir y consultar tareas', () {
    test('Empieza vacío al instanciarse', () {
      expect(gestor.total, equals(0));
      expect(gestor.tareas, isEmpty);
    });

    test('Agrega tareas limpiando espacios sobrantes', () {
      gestor.agregar('  Estudiar Dart  ');
      gestor.agregar('Hacer ejercicios');

      expect(gestor.total, equals(2));
      expect(gestor.tareas, contains('Estudiar Dart'));
    });

    test('Lanza ArgumentError si la tarea está vacía o solo tiene espacios', () {
      expect(() => gestor.agregar(''), throwsArgumentError);
      expect(() => gestor.agregar('   '), throwsArgumentError);
    });
  });

  group('Buscar y eliminar tareas', () {
    test('Busca sin distinguir mayúsculas ni minúsculas', () {
      gestor.agregar('Repasar RegExp en Dart');
      gestor.agregar('Subir código a GitHub');

      List<String> resultados = gestor.buscar('dart');
      expect(resultados, hasLength(1));
      expect(resultados.first, equals('Repasar RegExp en Dart'));
    });

    test('Elimina una tarea existente y devuelve true', () {
      gestor.agregar('Tarea temporal');
      expect(gestor.eliminar('Tarea temporal'), isTrue);
      expect(gestor.total, equals(0));
    });

    test('Devuelve false al intentar eliminar una tarea inexistente', () {
      expect(gestor.eliminar('No existe'), isFalse);
    });
  });
}