import 'dart:io';

void main() {
  List<String> colores = ['rojo', 'verde', 'azul'];
  int opcion = 0;

  while (opcion != 5) {
    print('\n--- MENÚ COLORES ---');
    print('1. Incluir color');
    print('2. Eliminar color');
    print('3. Buscar color');
    print('4. Mostrar lista de colores');
    print('5. Salir');
    stdout.write('Elige una opción: ');

    opcion = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (opcion) {
      case 1:
        stdout.write('Color a añadir: ');
        String nuevo = (stdin.readLineSync() ?? '').trim().toLowerCase();
        if (nuevo.isNotEmpty) {
          colores.add(nuevo);
          print('Añadido.');
        }
        break;
      case 2:
        stdout.write('Color a eliminar: ');
        String eliminar = (stdin.readLineSync() ?? '').trim().toLowerCase();
        int idx = colores.indexOf(eliminar);
        if (idx != -1) {
          colores.removeAt(idx);
          print('Eliminado.');
        } else {
          print('El color no está en la lista.');
        }
        break;
      case 3:
        stdout.write('Color a buscar: ');
        String buscar = (stdin.readLineSync() ?? '').trim().toLowerCase();
        int pos = colores.indexOf(buscar);
        print(pos != -1 ? 'Encontrado en la posición $pos.' : 'No encontrado.');
        break;
      case 4:
        print('Colores (${colores.length}): $colores');
        break;
      case 5:
        print('Saliendo...');
        break;
      default:
        print('Opción no válida.');
    }
  }
}