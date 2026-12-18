class CuentaBancaria {
  String numeroCuenta;
  String titular;
  double saldo = 0;
  int numeroOperaciones = 0;
  final double limiteCredito;

  CuentaBancaria(this.numeroCuenta, this.titular, {this.limiteCredito = 0}) {
    if (limiteCredito < 0 || !limiteCredito.isFinite) {
      throw ArgumentError("Límite de crédito inválido");
    }
  }

  bool depositar(double cantidad) {
    if (cantidad <= 0 || !cantidad.isFinite) {
      return false;
    }

    saldo += cantidad;
    numeroOperaciones++;
    return true;
  }

  bool extraer(double cantidad) {
    if (cantidad <= 0 || !cantidad.isFinite) {
      return false;
    }

    if (saldo - cantidad < -limiteCredito) {
      return false;
    }

    saldo -= cantidad;
    numeroOperaciones++;
    return true;
  }

  bool transferir(CuentaBancaria destino, double cantidad) {
    if (identical(this, destino)) {
      return false;
    }

    if (extraer(cantidad)) {
      destino.depositar(cantidad);
      return true;
    }

    return false;
  }

  @override
  String toString() {
    return "Cuenta: $numeroCuenta\n"
        "Titular: $titular\n"
        "Saldo: $saldo euros\n"
        "Límite: $limiteCredito euros\n"
        "Operaciones: $numeroOperaciones";
  }
}

void main() {
  // Cuenta de débito: límite de 0
  CuentaBancaria debito = CuentaBancaria("001", "Andrea");

  // Cuenta de crédito: límite de 500
  CuentaBancaria credito = CuentaBancaria("002", "Pablo", limiteCredito: 500);

  debito.depositar(100);

  print(debito.extraer(200)); // false
  print(credito.extraer(200)); // true

  print(debito);
  print(credito);
}
