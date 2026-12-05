import 'package:intl/intl.dart';

void main() {
  // 1. Obtener fecha y hora actuales y crear fechas específicas
  DateTime ahora = DateTime.now();
  DateTime fechaExamen = DateTime(2026, 12, 10, 9, 30); // Año, mes, día, hora, min
  DateTime fechaParseada = DateTime.parse('2026-12-25 14:00:00');

  print('--- FECHAS BASE ---');
  print('Ahora (raw): $ahora');
  print('ISO 8601: ${ahora.toIso8601String()}');

  // 2. Formatear fechas con el paquete intl (DateFormat)
  print('\n--- FORMATEO CON INTL ---');
  print('Formato español: ${DateFormat('dd/MM/yyyy HH:mm:ss').format(ahora)}');
  print('Solo fecha: ${DateFormat('yyyy-MM-dd').format(fechaExamen)}');
  print('Solo hora: ${DateFormat('HH:mm').format(ahora)}');

  // 3. Sumar y restar tiempo (add y subtract con Duration)
  DateTime dentroDeUnaSemana = ahora.add(Duration(days: 7));
  DateTime haceCincoHoras = ahora.subtract(Duration(hours: 5, minutes: 30));

  print('\n--- OPERACIONES CON DURATION ---');
  print('En 7 días: ${DateFormat('dd/MM/yyyy').format(dentroDeUnaSemana)}');
  print('Hace 5h 30m: ${DateFormat('dd/MM/yyyy HH:mm').format(haceCincoHoras)}');

  // 4. Comparar fechas (isBefore, isAfter, isAtSameMomentAs)
  print('\n--- COMPARACIONES ---');
  print('¿El examen es después de ahora?: ${fechaExamen.isAfter(ahora)}');
  print('¿Navidad es antes del examen?: ${fechaParseada.isBefore(fechaExamen)}');

  // 5. Calcular diferencias entre dos fechas (difference)
  Duration diferencia = fechaExamen.difference(ahora);
  print('\n--- DIFERENCIAS ---');
  print('Faltan ${diferencia.inDays} días (${diferencia.inHours} horas) para el examen.');
}