abstract class CuentaBancaria {
  String numeroCuenta;
  String titular;
  double saldo = 0;
  int numeroOperaciones = 0;

  CuentaBancaria(this.numeroCuenta, this.titular);

  // Método abstracto
  bool puedeExtraer(double cantidad);

  bool depositar(double cantidad) {
    if (cantidad <= 0 || !cantidad.isFinite) {
      return false;
    }

    saldo += cantidad;
    numeroOperaciones++;
    return true;
  }

  bool extraer(double cantidad) {
    if (cantidad <= 0 || !cantidad.isFinite || !puedeExtraer(cantidad)) {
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
        "Operaciones: $numeroOperaciones";
  }
}

// Cuenta de débito
class CuentaDebito extends CuentaBancaria {
  CuentaDebito(String numeroCuenta, String titular)
    : super(numeroCuenta, titular);

  @override
  bool puedeExtraer(double cantidad) {
    return saldo >= cantidad;
  }
}

// Cuenta de crédito
class CuentaCredito extends CuentaBancaria {
  final double limiteCredito;

  CuentaCredito(String numeroCuenta, String titular, this.limiteCredito)
    : super(numeroCuenta, titular) {
    if (limiteCredito < 0 || !limiteCredito.isFinite) {
      throw ArgumentError("Límite de crédito inválido");
    }
  }

  @override
  bool puedeExtraer(double cantidad) {
    return saldo - cantidad >= -limiteCredito;
  }
}

void main() {
  CuentaDebito debito = CuentaDebito("001", "Andrea");

  CuentaCredito credito = CuentaCredito("002", "Pablo", 500);

  debito.depositar(100);

  print(debito.extraer(150)); // false
  print(debito.extraer(50)); // true

  print(credito.extraer(300)); // true
  print(credito.extraer(250)); // false

  print("----------------");
  print(debito);

  print("----------------");
  print(credito);
}
