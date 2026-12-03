// ============================================================================
// GUÍA DE REFERENCIA RÁPIDA DE DART - PMDM (RELACIONES 1, 2 Y 3)
// Ejecuta este archivo con: dart run guia_dart_examen.dart
// ============================================================================

import 'dart:io';
import 'dart:math';

void main() {
  print('=== 1. TIPOS DE DATOS Y CONVERSIONES ===');
  ejemplosTiposYConversiones();

  print('\n=== 2. STRINGS Y MANIPULACIÓN DE TEXTO ===');
  ejemplosStrings();

  print('\n=== 3. COLECCIONES (LIST, SET, MAP) ===');
  ejemplosColecciones();

  print('\n=== 4. FUNCIONES (OPCIONALES, FLECHA, ANÓNIMAS, RECURSIVAS) ===');
  ejemplosFunciones();

  print('\n=== 5. EXPRESIONES REGULARES (REGEXP) ===');
  ejemplosRegExp();

  print('\n=== 6. FECHAS (DATETIME) Y URIS ===');
  ejemplosDateTimeYUri();

  // Descomenta la siguiente línea para probar la entrada por teclado:
  // ejemplosEntradaTeclado();
}

// ============================================================================
// 1. TIPOS DE DATOS, NULL SAFETY Y PARSEO
// ============================================================================
void ejemplosTiposYConversiones() {
  int entero = 10;
  double decimal = 3.14159;
  bool activo = true;
  String texto = 'Hola Dart';

  // Null Safety (?, ??, !)
  String? nullableText; // Puede ser null
  String valorSeguro = nullableText ?? 'Valor por defecto'; // Operador coalesce
  print('Valor seguro: $valorSeguro');

  // De número/objeto a String
  String deEntero = entero.toString();
  String decimalFormateado = decimal.toStringAsFixed(2); // "3.14"
  print('Entero: $deEntero | Decimal (2 dec): $decimalFormateado | Bool: $activo | Texto: $texto');

  // De String a número (parse vs tryParse)
  int n1 = int.parse('42'); // Lanza FormatException si falla
  int? n2 = int.tryParse('abc'); // Devuelve null si falla (más seguro)
  double d1 = double.parse('9.99');
  print('Parseados -> n1: $n1, n2: $n2, d1: $d1');
}

// ============================================================================
// 2. STRINGS (MÉTODOS CLAVE)
// ============================================================================
void ejemplosStrings() {
  String frase = 'Dabale arroz a la zorra el abad';

  print('Longitud: ${frase.length}');
  print('Mayúsculas: ${frase.toUpperCase()}');
  print('Minúsculas: ${frase.toLowerCase()}');
  print('¿Contiene "zorra"?: ${frase.contains('zorra')}');
  print('Primera posición de "a": ${frase.indexOf('a')}');
  print('Última posición de "a": ${frase.lastIndexOf('a')}');
  print('Subcadena (0..6): ${frase.substring(0, 6)}');
  print('Reemplazar espacios: ${frase.replaceAll(' ', '')}');

  // Invertir palabras
  String palabrasInvertidas = frase.split(' ').reversed.join(' ');
  print('Palabras al revés: $palabrasInvertidas');

  // Invertir carácter a carácter
  String charsInvertidos = frase.split('').reversed.join('');
  print('Caracteres al revés: $charsInvertidos');

  // String multilínea
  String multilinea = '''
Línea 1
Línea 2''';
  print('Multilínea:\n$multilinea');
}

// ============================================================================
// 3. COLECCIONES: LIST, SET Y MAP
// ============================================================================
void ejemplosColecciones() {
  // --- LIST (Permite duplicados, ordenada por índice) ---
  List<String> colores = ['rojo', 'verde', 'azul'];
  colores.add('amarillo');
  colores.addAll(['negro', 'blanco']);
  colores.remove('verde');
  if (colores.isNotEmpty) {
    colores.removeAt(0); // Elimina el primero
  }
  int posAzul = colores.indexOf('azul'); // -1 si no existe
  colores.sort(); // Ordena alfabéticamente
  print('Lista ordenada (pos azul=$posAzul): $colores');

  // --- SET (No permite duplicados) ---
  Set<int> unicos = {1, 2, 2, 3, 3};
  unicos.add(4);
  print('Set sin duplicados: $unicos');

  // --- MAP (Clave : Valor) ---
  Map<String, String> agenda = {
    'Pepe': '111111111',
    'Ana': '222222222',
  };
  agenda['Luis'] = '333333333'; // Añade o sobrescribe
  agenda.putIfAbsent('Ana', () => '999999999'); // NO sobrescribe porque 'Ana' ya existe
  agenda.remove('Pepe');

  print('¿Existe Ana?: ${agenda.containsKey('Ana')}');
  print('Claves: ${agenda.keys} | Valores: ${agenda.values} | Total: ${agenda.length}');

  for (var entry in agenda.entries) {
    print('  -> ${entry.key}: ${entry.value}');
  }
}

// ============================================================================
// 4. FUNCIONES (POSICIONALES, NOMBRADAS, FLECHA, ANÓNIMAS, RECURSIVAS)
// ============================================================================

// Parámetros opcionales posicionales [...] con nullable
void infoEmpleadoPosicional(String nombre, [String? apellido]) {
  print('Posicional -> $nombre ${apellido ?? "(sin apellido)"}');
}

// Parámetros opcionales nombrados {...} con valores por defecto
void infoEmpleadoNombrado({String nombre = 'Desconocido', int id = 999}) {
  print('Nombrado -> ID: $id | Nombre: $nombre');
}

// Función flecha (una sola expresión)
int multiplicar(int a, int b) => a * b;

// Función de orden superior (recibe otra función como parámetro)
void operar(int a, int b, int Function(int, int) operacion) {
  print('Resultado operación: ${operacion(a, b)}');
}

// Función recursiva (siempre requiere caso base)
int factorialRecursivo(int n) {
  if (n <= 1) return 1; // Caso base
  return n * factorialRecursivo(n - 1);
}

void ejemplosFunciones() {
  infoEmpleadoPosicional('Badr');
  infoEmpleadoNombrado(nombre: 'Badr', id: 10);
  infoEmpleadoNombrado();

  // Función anónima en variable
  var saludar = (String nombre) => print('Hola anónimo, $nombre');
  saludar('Carlos');

  // Función anónima como argumento
  operar(8, 3, (x, y) => x - y);

  // Métodos funcionales en listas (.forEach, .where, .map, .reduce)
  List<int> nums = [1, 2, 3, 4, 5, 6];
  List<int> paresAlCuadrado = nums
      .where((n) => n % 2 == 0) // Filtra: [2, 4, 6]
      .map((n) => n * n)        // Transforma: [4, 16, 36]
      .toList();
  int sumaTotal = nums.reduce((acum, n) => acum + n); // 21

  print('Pares al cuadrado: $paresAlCuadrado | Suma total: $sumaTotal');
  print('Factorial recursivo de 5: ${factorialRecursivo(5)}');
}

// ============================================================================
// 5. EXPRESIONES REGULARES (REGEXP)
// ============================================================================
bool validarColorHex(String hex) => RegExp(r'^#([0-9A-Fa-f]{3}|[0-9A-Fa-f]{6})$').hasMatch(hex);

bool validarEmail(String email) => RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,6}$').hasMatch(email);

bool validarDni(String dni) {
  final match = RegExp(r'^(\d{8})([A-HJ-NP-TV-Z])$').firstMatch(dni.toUpperCase());
  if (match == null) return false;
  int num = int.parse(match.group(1)!);
  String letra = match.group(2)!;
  const letras = 'TRWAGMYFPDXBNJZSQVHLCKE';
  return letras[num % 23] == letra;
}

void ejemplosRegExp() {
  print('Hex #982A3B: ${validarColorHex('#982A3B')}');
  print('Email test@ies.es: ${validarEmail('test@ies.es')}');
  print('DNI 12345678Z: ${validarDni('12345678Z')}');
}

// ============================================================================
// 6. DATETIME Y URI
// ============================================================================
void ejemplosDateTimeYUri() {
  // DateTime
  DateTime ahora = DateTime.now();
  DateTime enTresDias = ahora.add(Duration(days: 3));
  DateTime haceDosHoras = ahora.subtract(Duration(hours: 2));

  String fechaFormateada =
      '${ahora.day.toString().padLeft(2, '0')}/${ahora.month.toString().padLeft(2, '0')}/${ahora.year}';
  print('Fecha actual: $fechaFormateada');
  print('Diferencia en días: ${enTresDias.difference(ahora).inDays}');
  print('¿Es anterior?: ${haceDosHoras.isBefore(ahora)}');

  // Uri
  String urlRaw = 'https://iesplayamar.es:8080/dam/pmdm?alumno=Badr%20Dev#tema1';
  Uri uri = Uri.parse(urlRaw);
  print('Scheme: ${uri.scheme} | Host: ${uri.host} | Path: ${uri.path}');
  print('Fragment: ${uri.fragment} | QueryParams: ${uri.queryParameters}');
}

// ============================================================================
// 7. ENTRADA POR CONSOLA CON VALIDACIÓN (TRY-CATCH) Y RANDOM
// ============================================================================
void ejemplosEntradaTeclado() {
  int aleatorio = Random().nextInt(100) + 1; // Entre 1 y 100
  print('Número aleatorio generado (1-100): $aleatorio');

  stdout.write('Introduce un número entero: ');
  try {
    String? entrada = stdin.readLineSync();
    int numero = int.parse(entrada!);
    print('Has introducido el número: $numero');
  } on FormatException {
    print('Error: No has introducido un número entero válido.');
  } catch (e) {
    print('Error inesperado: $e');
  }
}
