class Pila {
  // Atributos privados
  late List<int> _pila;
  late int _longitud;
  late int _items;

  // Constructor: inicia la lista vacía, ítems a 0 y recibe el tamaño máximo
  Pila(int tamano) {
    _pila = [];
    _longitud = tamano;
    _items = 0;
  }

  // Añade un elemento por el extremo; devuelve null si la pila ya está llena
  bool? push(int elemento) {
    if (_items >= _longitud) {
      return null;
    }
    _pila.add(elemento);
    _items++;
    return true;
  }

  // Extrae el último elemento añadido (LIFO); devuelve null si está vacía
  int? pop() {
    if (_items == 0) {
      return null;
    }
    _items--;
    return _pila.removeLast();
  }

  // Devuelve la pila completa en el momento actual
  List<int> getPila() {
    return List.unmodifiable(_pila);
  }

  // Getter auxiliar para consultar el número actual de elementos
  int get items => _items;
}