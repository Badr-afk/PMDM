library;

class Alumno {
  final String dni;
  final String nombre;
  final String email;
  final List<double> notas;
  final DateTime fechaAlta;

  Alumno({
    required this.dni,
    required this.nombre,
    required this.email,
    List<double>? notas,
    DateTime? fechaAlta,
  })  : notas = notas ?? [],
        fechaAlta = fechaAlta ?? DateTime.now();

  double get media {
    if (notas.isEmpty) return 0.0;
    double suma = notas.reduce((acum, n) => acum + n);
    return suma / notas.length;
  }

  bool get estaAprobado => media >= 5.0;
}

class Academia {
  final Map<String, Alumno> _alumnos = {};

  Map<String, Alumno> get alumnos => Map.unmodifiable(_alumnos);

  // Validaciones con RegExp
  static bool validarEmail(String email) {
    return RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,6}$').hasMatch(email);
  }

  static bool validarDni(String dni) {
    final match = RegExp(r'^(\d{8})([A-HJ-NP-TV-Z])$').firstMatch(dni.toUpperCase());
    if (match == null) return false;
    int numero = int.parse(match.group(1)!);
    String letra = match.group(2)!;
    const letras = 'TRWAGMYFPDXBNJZSQVHLCKE';
    return letras[numero % 23] == letra;
  }

  void matricular({
    required String dni,
    required String nombre,
    required String email,
  }) {
    String dniNormalizado = dni.toUpperCase().trim();

    if (!validarDni(dniNormalizado)) {
      throw FormatException('DNI no válido: $dni');
    }
    if (!validarEmail(email.trim())) {
      throw FormatException('Email no válido: $email');
    }
    if (_alumnos.containsKey(dniNormalizado)) {
      throw StateError('El alumno con DNI $dniNormalizado ya está matriculado');
    }

    _alumnos[dniNormalizado] = Alumno(
      dni: dniNormalizado,
      nombre: nombre.trim(),
      email: email.trim(),
    );
  }

  void agregarNota(String dni, double nota) {
    if (nota < 0 || nota > 10) {
      throw RangeError('La nota debe estar entre 0 y 10');
    }
    Alumno? alumno = _alumnos[dni.toUpperCase().trim()];
    if (alumno == null) {
      throw StateError('No existe ningún alumno con DNI $dni');
    }
    alumno.notas.add(nota);
  }

  List<Alumno> obtenerAprobados() {
    return _alumnos.values.where((a) => a.estaAprobado).toList();
  }
}