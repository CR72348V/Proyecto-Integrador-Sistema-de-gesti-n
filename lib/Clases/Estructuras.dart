import 'dart:collection';
import 'package:estructura_de_datos_ejemplo/Clases/Libro.dart';

/// 1. PILA (LIFO) - Historial de movimientos recientes
class PilaHistorial {
  final List<String> _elementos = [];

  void push(String accion) {
    _elementos.add(accion);
  }

  String? pop() {
    if (_elementos.isEmpty) return null;
    return _elementos.removeLast();
  }

  bool get isEmpty => _elementos.isEmpty;

  void mostrar() {
    if (_elementos.isEmpty) {
      print('El historial de acciones está vacío.');
      return;
    }
    print('--- HISTORIAL (Más reciente primero / LIFO) ---');
    for (int i = _elementos.length - 1; i >= 0; i--) {
      print('${_elementos.length - i}. ${_elementos[i]}');
    }
  }
}

/// 2. COLA (FIFO) - Lista de espera por libro prestado
class SolicitudEspera {
  final String matriculaUsuario;
  final String isbnLibro;

  SolicitudEspera(this.matriculaUsuario, this.isbnLibro);
}

class ColaEspera {
  final Queue<SolicitudEspera> _cola = Queue<SolicitudEspera>();

  void encolar(String matricula, String isbn) {
    _cola.addLast(SolicitudEspera(matricula, isbn));
  }

  SolicitudEspera? desencolarPorIsbn(String isbn) {
    for (SolicitudEspera solicitud in _cola) {
      if (solicitud.isbnLibro == isbn) {
        _cola.remove(solicitud);
        return solicitud;
      }
    }
    return null;
  }

  void mostrar() {
    if (_cola.isEmpty) {
      print('No hay usuarios en lista de espera.');
      return;
    }
    print('--- LISTA DE ESPERA (FIFO) ---');
    int turno = 1;
    for (var item in _cola) {
      print('$turno. Matrícula: ${item.matriculaUsuario} | ISBN: ${item.isbnLibro}');
      turno++;
    }
  }
}

/// 3. ÁRBOL BINARIO DE BÚSQUEDA (BST) 
class NodoBST {
  Libro libro;
  NodoBST? izquierdo;
  NodoBST? derecho;

  NodoBST(this.libro);
}

class ArbolBST {
  NodoBST? raiz;

  void insertar(Libro libro) {
    raiz = _insertarRec(raiz, libro);
  }

  NodoBST _insertarRec(NodoBST? nodo, Libro libro) {
    // Caso base: posición vacía encontrada
    if (nodo == null) return NodoBST(libro);

    if (libro.id < nodo.libro.id) {
      nodo.izquierdo = _insertarRec(nodo.izquierdo, libro);
    } else if (libro.id > nodo.libro.id) {
      nodo.derecho = _insertarRec(nodo.derecho, libro);
    }
    return nodo;
  }

  Libro? buscar(int id) => _buscarRec(raiz, id);

  Libro? _buscarRec(NodoBST? nodo, int id) {
    // Caso base: árbol vacío o coincidencia exacta
    if (nodo == null) return null;
    if (nodo.libro.id == id) return nodo.libro;

    if (id < nodo.libro.id) {
      return _buscarRec(nodo.izquierdo, id);
    } else {
      return _buscarRec(nodo.derecho, id);
    }
  }

  void eliminar(int id) {
    raiz = _eliminarRec(raiz, id);
  }

  NodoBST? _eliminarRec(NodoBST? nodo, int id) {
    if (nodo == null) return null;

    if (id < nodo.libro.id) {
      nodo.izquierdo = _eliminarRec(nodo.izquierdo, id);
    } else if (id > nodo.libro.id) {
      nodo.derecho = _eliminarRec(nodo.derecho, id);
    } else {
      // Nodo encontrado: 0 o 1 hijo
      if (nodo.izquierdo == null) return nodo.derecho;
      if (nodo.derecho == null) return nodo.izquierdo;

      // 2 hijos: reemplazar por el sucesor inorden (mínimo del subárbol derecho)
      NodoBST sucesor = _minimo(nodo.derecho!);
      nodo.libro = sucesor.libro;
      nodo.derecho = _eliminarRec(nodo.derecho, sucesor.libro.id);
    }
    return nodo;
  }

  NodoBST _minimo(NodoBST nodo) {
    while (nodo.izquierdo != null) {
      nodo = nodo.izquierdo!;
    }
    return nodo;
  }

  /// Recorridos recursivos: Inorden, Preorden y Postorden
  void recorridoInorden() {
    print('Inorden (ID ascendente):');
    _inordenRec(raiz);
  }

  void _inordenRec(NodoBST? nodo) {
    if (nodo == null) return; // Caso base
    _inordenRec(nodo.izquierdo);
    print('  [ID ${nodo.libro.id}] ${nodo.libro.titulo}');
    _inordenRec(nodo.derecho);
  }

  void recorridoPreorden() {
    print('Preorden (Raíz -> Izq -> Der):');
    _preordenRec(raiz);
  }

  void _preordenRec(NodoBST? nodo) {
    if (nodo == null) return; // Caso base
    print('  [ID ${nodo.libro.id}] ${nodo.libro.titulo}');
    _preordenRec(nodo.izquierdo);
    _preordenRec(nodo.derecho);
  }

  void recorridoPostorden() {
    print('Postorden (Izq -> Der -> Raíz):');
    _postordenRec(raiz);
  }

  void _postordenRec(NodoBST? nodo) {
    if (nodo == null) return; // Caso base
    _postordenRec(nodo.izquierdo);
    _postordenRec(nodo.derecho);
    print('  [ID ${nodo.libro.id}] ${nodo.libro.titulo}');
  }

  /// Recursividad extra: contar libros disponibles en el BST
  int contarDisponibles() => _contarDisponiblesRec(raiz);

  int _contarDisponiblesRec(NodoBST? nodo) {
    if (nodo == null) return 0; // Caso base
    int actual = nodo.libro.disponible ? 1 : 0;
    return actual +
        _contarDisponiblesRec(nodo.izquierdo) +
        _contarDisponiblesRec(nodo.derecho);
  }
}

/// 4. ÁRBOL AVL - Demostración de desbalanceo y rotación simple/doble
class NodoAVL {
  int valor;
  int altura;
  NodoAVL? izquierdo;
  NodoAVL? derecho;

  NodoAVL(this.valor) : altura = 1;
}

class ArbolAVL {
  NodoAVL? raiz;

  int _altura(NodoAVL? n) => n?.altura ?? 0;

  int _factorBalance(NodoAVL? n) =>
      n == null ? 0 : _altura(n.izquierdo) - _altura(n.derecho);

  int _max(int a, int b) => a > b ? a : b;

  NodoAVL _rotacionDerecha(NodoAVL y) {
    NodoAVL x = y.izquierdo!;
    NodoAVL? t2 = x.derecho;

    x.derecho = y;
    y.izquierdo = t2;

    y.altura = _max(_altura(y.izquierdo), _altura(y.derecho)) + 1;
    x.altura = _max(_altura(x.izquierdo), _altura(x.derecho)) + 1;
    return x;
  }

  NodoAVL _rotacionIzquierda(NodoAVL x) {
    NodoAVL y = x.derecho!;
    NodoAVL? t2 = y.izquierdo;

    y.izquierdo = x;
    x.derecho = t2;

    x.altura = _max(_altura(x.izquierdo), _altura(x.derecho)) + 1;
    y.altura = _max(_altura(y.izquierdo), _altura(y.derecho)) + 1;
    return y;
  }

  void insertarConTraza(int valor) {
    raiz = _insertarRec(raiz, valor);
  }

  NodoAVL _insertarRec(NodoAVL? nodo, int valor) {
    if (nodo == null) return NodoAVL(valor);

    if (valor < nodo.valor) {
      nodo.izquierdo = _insertarRec(nodo.izquierdo, valor);
    } else if (valor > nodo.valor) {
      nodo.derecho = _insertarRec(nodo.derecho, valor);
    } else {
      return nodo;
    }

    nodo.altura = 1 + _max(_altura(nodo.izquierdo), _altura(nodo.derecho));
    int balance = _factorBalance(nodo);

    // Caso Izquierda-Izquierda
    if (balance > 1 && valor < nodo.izquierdo!.valor) {
      print('  -> Desbalanceo en nodo ${nodo.valor} (FB=$balance): aplicando Rotación Simple Derecha.');
      return _rotacionDerecha(nodo);
    }

    // Caso Derecha-Derecha
    if (balance < -1 && valor > nodo.derecho!.valor) {
      print('  -> Desbalanceo en nodo ${nodo.valor} (FB=$balance): aplicando Rotación Simple Izquierda.');
      return _rotacionIzquierda(nodo);
    }

    // Caso Izquierda-Derecha
    if (balance > 1 && valor > nodo.izquierdo!.valor) {
      print('  -> Desbalanceo en nodo ${nodo.valor} (FB=$balance): aplicando Rotación Doble Izquierda-Derecha.');
      nodo.izquierdo = _rotacionIzquierda(nodo.izquierdo!);
      return _rotacionDerecha(nodo);
    }

    // Caso Derecha-Izquierda
    if (balance < -1 && valor < nodo.derecho!.valor) {
      print('  -> Desbalanceo en nodo ${nodo.valor} (FB=$balance): aplicando Rotación Doble Derecha-Izquierda.');
      nodo.derecho = _rotacionDerecha(nodo.derecho!);
      return _rotacionIzquierda(nodo);
    }

    return nodo;
  }

  void imprimirArbol(NodoAVL? nodo, [String prefijo = '', bool esIzquierdo = true]) {
    if (nodo == null) return;
    print('$prefijo${esIzquierdo ? "├── " : "└── "}${nodo.valor} (h=${nodo.altura}, FB=${_factorBalance(nodo)})');
    imprimirArbol(nodo.izquierdo, '$prefijo${esIzquierdo ? "│   " : "    "}', true);
    imprimirArbol(nodo.derecho, '$prefijo${esIzquierdo ? "│   " : "    "}', false);
  }
}

/// 5. GRAFO (Lista de adyacencia) - Relaciones entre libros
class GrafoLibros {
  final Map<String, Set<String>> _adyacencia = {};

  void agregarVertice(String tituloLibro) {
    _adyacencia.putIfAbsent(tituloLibro, () => <String>{});
  }

  void agregarRelacion(String libroA, String libroB) {
    agregarVertice(libroA);
    agregarVertice(libroB);
    _adyacencia[libroA]!.add(libroB);
    _adyacencia[libroB]!.add(libroA);
  }

  void eliminarVertice(String tituloLibro) {
    _adyacencia.remove(tituloLibro);
    for (var vecinos in _adyacencia.values) {
      vecinos.remove(tituloLibro);
    }
  }

  void mostrarGrafo() {
    if (_adyacencia.isEmpty) {
      print('El grafo de relaciones está vacío.');
      return;
    }
    print('--- GRAFO DE LIBROS RELACIONADOS (Lista de Adyacencia) ---');
    _adyacencia.forEach((libro, relacionados) {
      String lista = relacionados.isEmpty ? 'Sin relaciones' : relacionados.join(', ');
      print('• "$libro" -> [$lista]');
    });
  }
}