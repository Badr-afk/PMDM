class CuentaBancaria {
  String numeroCuenta;
  String titular;
  double saldo = 0;
  int numeroOperaciones = 0;

  CuentaBancaria(this.numeroCuenta, this.titular);

  // Depositar dinero
  bool depositar(double cantidad) {
    if (cantidad <= 0 || !cantidad.isFinite) {
      return false;
    }

    saldo += cantidad;
    numeroOperaciones++;
    return true;
  }

  // Extraer dinero
  bool extraer(double cantidad) {
    if (cantidad <= 0 || !cantidad.isFinite) {
      return false;
    }

    saldo -= cantidad;
    numeroOperaciones++;
    return true;
  }

  // Transferir dinero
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
        "Operaciones: $numeroOperaciones";
  }
}

void main() {
  CuentaBancaria c1 = CuentaBancaria("001", "Andrea");
  CuentaBancaria c2 = CuentaBancaria("002", "Pablo");

  c1.depositar(1000);
  c1.extraer(200);
  c1.transferir(c2, 300);

  print(c1);
  print("----------------");
  print(c2);
}
