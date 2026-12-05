int factorial(int n) {
  if (n < 0) {
    throw ArgumentError('El número no puede ser negativo');
  }
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}