import 'dart:io';
import 'package:ejercicio20/gestion_alumnos.dart';

void main() {
  Academia academia = Academia();

  while (true) {
    print('\n--- GESTIÓN DE ACADEMIA (EJERCICIO 20) ---');
    print('1. Matricular alumno');
    print('2. Añadir nota a alumno');
    print('3. Listar alumnos y medias');
    print('4. Mostrar solo aprobados');
    print('0. Salir');
    stdout.write('Elige una opción: ');

    String? opcion = stdin.readLineSync();

    try {
      switch (opcion) {
        case '1':
          stdout.write('DNI (ej. 12345678Z): ');
          String dni = stdin.readLineSync() ?? '';
          stdout.write('Nombre completo: ');
          String nombre = stdin.readLineSync() ?? '';
          stdout.write('Email: ');
          String email = stdin.readLineSync() ?? '';

          academia.matricular(dni: dni, nombre: nombre, email: email);
          print('Alumno matriculado correctamente.');
          break;

        case '2':
          stdout.write('DNI del alumno: ');
          String dni = stdin.readLineSync() ?? '';
          stdout.write('Nota (0 - 10): ');
          double nota = double.parse(stdin.readLineSync() ?? '');

          academia.agregarNota(dni, nota);
          print('Nota registrada.');
          break;

        case '3':
          if (academia.alumnos.isEmpty) {
            print('No hay alumnos registrados.');
          } else {
            academia.alumnos.forEach((dni, al) {
              String fecha =
                  '${al.fechaAlta.day.toString().padLeft(2, '0')}/${al.fechaAlta.month.toString().padLeft(2, '0')}/${al.fechaAlta.year}';
              print(
                '[$dni] ${al.nombre} (${al.email}) | Alta: $fecha | Notas: ${al.notas} | Media: ${al.media.toStringAsFixed(2)}',
              );
            });
          }
          break;

        case '4':
          var aprobados = academia.obtenerAprobados();
          print('Total aprobados: ${aprobados.length}');
          for (var al in aprobados) {
            print('  -> ${al.nombre}: ${al.media.toStringAsFixed(2)}');
          }
          break;

        case '0':
          print('Saliendo...');
          return;

        default:
          print('Opción no válida.');
      }
    } on FormatException catch (e) {
      print('Error de formato: ${e.message}');
    } on RangeError catch (e) {
      print('Error de rango: ${e.message}');
    } on StateError catch (e) {
      print('Error de estado: ${e.message}');
    }
  }
}