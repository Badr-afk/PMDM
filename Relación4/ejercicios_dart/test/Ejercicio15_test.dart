import 'package:test/test.dart';
import 'package:ejercicios_dart/ejercicio9.dart';

void main() {
  group("Pruebas de CuentaDebito", () {
    test("Constructor", () {
      CuentaDebito cuenta = CuentaDebito("001", "Andrea");

      expect(cuenta.numeroCuenta, "001");
      expect(cuenta.titular, "Andrea");
      expect(cuenta.saldo, 0);
      expect(cuenta.numeroOperaciones, 0);
    });

    test("Depositar dinero", () {
      CuentaDebito cuenta = CuentaDebito("001", "Andrea");

      expect(cuenta.depositar(100), true);
      expect(cuenta.saldo, 100);
      expect(cuenta.numeroOperaciones, 1);
    });

    test("Extraer dinero", () {
      CuentaDebito cuenta = CuentaDebito("001", "Andrea");

      cuenta.depositar(100);

      expect(cuenta.extraer(50), true);
      expect(cuenta.saldo, 50);
      expect(cuenta.numeroOperaciones, 2);
    });

    test("Extraer más dinero del disponible", () {
      CuentaDebito cuenta = CuentaDebito("001", "Andrea");

      cuenta.depositar(100);

      expect(cuenta.extraer(200), false);
      expect(cuenta.saldo, 100);
      expect(cuenta.numeroOperaciones, 1);
    });

    test("Puede extraer", () {
      CuentaDebito cuenta = CuentaDebito("001", "Andrea");

      cuenta.depositar(100);

      expect(cuenta.puedeExtraer(100), true);
      expect(cuenta.puedeExtraer(101), false);
    });

    test("Depositar cantidades inválidas", () {
      CuentaDebito cuenta = CuentaDebito("001", "Andrea");

      expect(cuenta.depositar(-100), false);
      expect(cuenta.depositar(0), false);
      expect(cuenta.saldo, 0);
      expect(cuenta.numeroOperaciones, 0);
    });

    test("Extraer cantidades negativas", () {
      CuentaDebito cuenta = CuentaDebito("001", "Andrea");

      expect(cuenta.extraer(-100), false);
      expect(cuenta.saldo, 0);
    });

    test("toString", () {
      CuentaDebito cuenta = CuentaDebito("001", "Andrea");

      expect(cuenta.toString(), contains("Andrea"));
      expect(cuenta.toString(), contains("001"));
    });
  });

  group("Pruebas de CuentaCredito", () {
    test("Constructor", () {
      CuentaCredito cuenta = CuentaCredito("002", "Pablo", 500);

      expect(cuenta.saldo, 0);
      expect(cuenta.limiteCredito, 500);
    });

    test("Permitir saldo negativo", () {
      CuentaCredito cuenta = CuentaCredito("002", "Pablo", 500);

      expect(cuenta.extraer(300), true);
      expect(cuenta.saldo, -300);
    });

    test("Superar límite de crédito", () {
      CuentaCredito cuenta = CuentaCredito("002", "Pablo", 500);

      expect(cuenta.extraer(600), false);
      expect(cuenta.saldo, 0);
      expect(cuenta.numeroOperaciones, 0);
    });

    test("Alcanzar exactamente el límite", () {
      CuentaCredito cuenta = CuentaCredito("002", "Pablo", 500);

      expect(cuenta.extraer(500), true);
      expect(cuenta.saldo, -500);
    });

    test("Puede extraer", () {
      CuentaCredito cuenta = CuentaCredito("002", "Pablo", 500);

      expect(cuenta.puedeExtraer(500), true);
      expect(cuenta.puedeExtraer(501), false);
    });

    test("Depositar con saldo negativo", () {
      CuentaCredito cuenta = CuentaCredito("002", "Pablo", 500);

      cuenta.extraer(300);
      cuenta.depositar(100);

      expect(cuenta.saldo, -200);
      expect(cuenta.numeroOperaciones, 2);
    });

    test("Límite inválido", () {
      expect(() => CuentaCredito("002", "Pablo", -500), throwsArgumentError);
    });
  });

  group("Pruebas de transferencias", () {
    test("Transferir dinero", () {
      CuentaDebito c1 = CuentaDebito("001", "Andrea");
      CuentaCredito c2 = CuentaCredito("002", "Pablo", 500);

      c1.depositar(200);

      expect(c1.transferir(c2, 100), true);
      expect(c1.saldo, 100);
      expect(c2.saldo, 100);
      expect(c1.numeroOperaciones, 2);
      expect(c2.numeroOperaciones, 1);
    });

    test("Transferencia sin saldo suficiente", () {
      CuentaDebito c1 = CuentaDebito("001", "Andrea");
      CuentaDebito c2 = CuentaDebito("002", "Pablo");

      expect(c1.transferir(c2, 500), false);
      expect(c1.saldo, 0);
      expect(c2.saldo, 0);
      expect(c1.numeroOperaciones, 0);
    });

    test("Transferir desde una cuenta de crédito", () {
      CuentaCredito c1 = CuentaCredito("001", "Andrea", 500);
      CuentaDebito c2 = CuentaDebito("002", "Pablo");

      expect(c1.transferir(c2, 200), true);
      expect(c1.saldo, -200);
      expect(c2.saldo, 200);
    });

    test("Transferencia a la misma cuenta", () {
      CuentaDebito c1 = CuentaDebito("001", "Andrea");

      c1.depositar(100);

      expect(c1.transferir(c1, 50), false);
      expect(c1.saldo, 100);
      expect(c1.numeroOperaciones, 1);
    });
  });
}
