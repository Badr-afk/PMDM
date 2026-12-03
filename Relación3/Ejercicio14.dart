import 'dart:io';

void main() {
  Map<String, String> grupoWhatsapp = {
    'Pepe': '111111111',
    'María': '222222222',
    'Ana': '3333333',
  };
  int opcion = 0;

  while (opcion != 5) {
    print('\n--- GRUPO WHATSAPP ---');
    print('1. Incluir persona');
    print('2. Eliminar persona');
    print('3. Buscar persona');
    print('4. Mostrar componentes grupo');
    print('5. Salir');
    stdout.write('Elige una opción: ');

    opcion = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (opcion) {
      case 1:
        stdout.write('Nombre: ');
        String nombre = (stdin.readLineSync() ?? '').trim();
        stdout.write('Teléfono: ');
        String telefono = (stdin.readLineSync() ?? '').trim();
        if (nombre.isNotEmpty && telefono.isNotEmpty) {
          grupoWhatsapp.putIfAbsent(nombre, () => telefono);
          print('Operación realizada.');
        }
        break;
      case 2:
        stdout.write('Nombre a eliminar: ');
        String nombre = (stdin.readLineSync() ?? '').trim();
        if (grupoWhatsapp.remove(nombre) != null) {
          print('$nombre eliminado del grupo.');
        } else {
          print('Esa persona no existe en el grupo.');
        }
        break;
      case 3:
        stdout.write('Nombre a buscar: ');
        String nombre = (stdin.readLineSync() ?? '').trim();
        if (grupoWhatsapp.containsKey(nombre)) {
          print('Teléfono de $nombre: ${grupoWhatsapp[nombre]}');
        } else {
          print('No encontrado.');
        }
        break;
      case 4:
        if (grupoWhatsapp.isEmpty) {
          print('El grupo está vacío.');
        } else {
          print('Miembros (${grupoWhatsapp.length}):');
          for (var entry in grupoWhatsapp.entries) {
            print('- ${entry.key}: ${entry.value}');
          }
        }
        break;
      case 5:
        print('Saliendo...');
        break;
      default:
        print('Opción no válida.');
    }
  }
}