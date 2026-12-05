class GestorTareas {
  final List<String> _tareas = [];

  List<String> get tareas => List.unmodifiable(_tareas);
  int get total => _tareas.length;

  void agregar(String tarea) {
    if (tarea.trim().isEmpty) {
      throw ArgumentError('La tarea no puede estar vacía');
    }
    _tareas.add(tarea.trim());
  }

  bool eliminar(String tarea) {
    return _tareas.remove(tarea);
  }

  List<String> buscar(String texto) {
    return _tareas
        .where((t) => t.toLowerCase().contains(texto.toLowerCase()))
        .toList();
  }

  void limpiar() {
    _tareas.clear();
  }
}