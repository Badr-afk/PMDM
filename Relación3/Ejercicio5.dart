void main() {
  // Parseo de tipos básicos
  int entero = int.parse('120');
  double decimal = double.parse('45.6789');
  bool booleano = bool.parse('true'); 

  print('Parsed: $entero, $decimal, $booleano');

  // Formateo de double a String
  print('2 decimales (toStringAsFixed): ${decimal.toStringAsFixed(2)}');
  print('Precisión total (toStringAsPrecision): ${decimal.toStringAsPrecision(3)}');
  print('Notación científica (toStringAsExponential): ${decimal.toStringAsExponential(2)}');
}