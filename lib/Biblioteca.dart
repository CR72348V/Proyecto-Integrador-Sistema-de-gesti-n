import 'dart:io';
import 'package:estructura_de_datos_ejemplo/Clases/Estructuras.dart';
import 'package:estructura_de_datos_ejemplo/Clases/Libro.dart';
import 'package:estructura_de_datos_ejemplo/Clases/Usuario.dart';

class Biblioteca {
  List<Libro> libros = [];
  List<Usuario> usuarios = [];

  // Tabla Hash: clave = ISBN -> valor = objeto Libro (búsqueda O(1) promedio)
  Map<String, Libro> tablaHashPorIsbn = {};
  // Registro de préstamos activos: clave = ISBN ----------> valor = matrícula del usuario
  Map<String, String> prestamosActivos = {};

  // Estructuras lineales y no lineales
  PilaHistorial historial = PilaHistorial();
  ColaEspera colaEspera = ColaEspera();
  ArbolBST arbolLibros = ArbolBST();
  GrafoLibros grafoRelaciones = GrafoLibros();

  int siguienteIdLibro = 1;
  int siguienteIdUsuario = 1;

  void registrarLibro() {
    print('\nREGISTRAR LIBRO');

    stdout.write('Título: ');
    String titulo = stdin.readLineSync()!.trim();
    stdout.write('Autor: ');
    String autor = stdin.readLineSync()!.trim();
    stdout.write('Categoría: ');
    String categoria = stdin.readLineSync()!.trim();
    stdout.write('ISBN: ');
    String isbn = stdin.readLineSync()!.trim();

    if (titulo.isEmpty ||
        autor.isEmpty ||
        categoria.isEmpty ||
        isbn.isEmpty) {
      print('Error: Todos los campos son obligatorios.');
      return;
    }

    // Verificación O(1) usando la tabla hash
    if (tablaHashPorIsbn.containsKey(isbn)) {
      print('Error: Este ISBN ya está registrado.');
      return;
    }

    Libro nuevoLibro = Libro(
      id: siguienteIdLibro,
      titulo: titulo,
      autor: autor,
      categoria: categoria,
      isbn: isbn,
    );

    libros.add(nuevoLibro);
    tablaHashPorIsbn[isbn] = nuevoLibro;
    arbolLibros.insertar(nuevoLibro);
    grafoRelaciones.agregarVertice(titulo);

    // Conectar automáticamente con libros de la misma categoría en el grafo
    for (Libro existente in libros) {
      if (existente.id != nuevoLibro.id &&
          existente.categoria.toLowerCase() == categoria.toLowerCase()) {
        grafoRelaciones.agregarRelacion(nuevoLibro.titulo, existente.titulo);
      }
    }
    historial.push('Libro registrado: "$titulo" (ID: $siguienteIdLibro, ISBN: $isbn)');
    siguienteIdLibro++;
    
    print('Libro registrado correctamente.');
  }

  void registrarUsuario() {
    print('\n REGISTRAR USUARIO');

    stdout.write('Nombre: ');
    String nombre = stdin.readLineSync()!.trim();
    stdout.write('Matrícula: ');
    String matricula = stdin.readLineSync()!.trim();

    if (nombre.isEmpty || matricula.isEmpty) {
      print('Error: Todos los campos son obligatorios.');
      return;
    }

    for (Usuario usuario in usuarios) {
      if (usuario.matricula == matricula) {
        print('Error: La matrícula ya está registrada.');
        return;
      }
    }

    Usuario nuevoUsuario = Usuario(
      id: siguienteIdUsuario,
      nombre: nombre,
      matricula: matricula,
    );

    usuarios.add(nuevoUsuario);
    historial.push('Usuario registrado: $nombre (Matrícula: $matricula)');
    siguienteIdUsuario++;

    print('Usuario registrado correctamente.');
  }

  void mostrarCatalogo() {
    print('\n CATÁLOGO DE LIBROS ');

    if (libros.isEmpty) {
      print('No hay libros registrados.');
      return;
    }

    for (Libro libro in libros) {
      libro.mostrarInfo();
    }
  }

  void mostrarUsuarios() {
    print('\n LISTA DE USUARIOS ');

    if (usuarios.isEmpty) {
      print('No hay usuarios registrados.');
      return;
    }

    for (Usuario usuario in usuarios) {
      usuario.mostrarInfo();
    }
  }

  void buscarLibroSecuencial() {
    print('\nBÚSQUEDA SECUENCIAL ');

    stdout.write('Ingresa el título del libro: ');
    String titulo = stdin.readLineSync()!.trim().toLowerCase();

    for (Libro libro in libros) {
      if (libro.titulo.toLowerCase() == titulo) {
        print('Libro encontrado:');
        libro.mostrarInfo();
        historial.push('Búsqueda secuencial exitosa: "${libro.titulo}"');
        return;
      }
    }

    print('No se encontró el libro.');
  }

  void ordenarBubbleSort() {
    print('\n ORDENAMIENTO BUBBLE SORT ');

    if (libros.isEmpty) {
      print('No hay libros para ordenar.');
      return;
    }

    ordenarListaPorTitulo();
    historial.push('Catálogo ordenado por título (Bubble Sort)');

    print('Libros ordenados por título.');
    mostrarCatalogo();
  }

  void ordenarInsertionSort() {
    print('\n ORDENAMIENTO INSERTION SORT ');

    if (libros.isEmpty) {
      print('No hay libros para ordenar.');
      return;
    }

    for (int i = 1; i < libros.length; i++) {
      Libro actual = libros[i];
      int j = i - 1;

      while (j >= 0 &&
          libros[j].autor.toLowerCase().compareTo(
                actual.autor.toLowerCase(),
              ) >
              0) {
        libros[j + 1] = libros[j];
        j--;
      }

      libros[j + 1] = actual;
    }

    historial.push('Catálogo ordenado por autor (Insertion Sort)');
    print('Libros ordenados por autor.');
    mostrarCatalogo();
  }

  void buscarLibroBinario() {
    print('\nBÚSQUEDA BINARIA (DIVIDE Y VENCERÁS)');

    if (libros.isEmpty) {
      print('No hay libros registrados.');
      return;
    }

    ordenarListaPorTitulo();

    stdout.write('Ingresa el título del libro: ');
    String titulo = stdin.readLineSync()!.trim().toLowerCase();

    int izquierda = 0;
    int derecha = libros.length - 1;

    while (izquierda <= derecha) {
      int medio = (izquierda + derecha) ~/ 2;

      int comparacion = libros[medio].titulo.toLowerCase().compareTo(titulo);

      if (comparacion == 0) {
        print('Libro encontrado:');
        libros[medio].mostrarInfo();
        historial.push('Búsqueda binaria exitosa: "${libros[medio].titulo}"');
        return;
      } else if (comparacion < 0) {
        izquierda = medio + 1;
      } else {
        derecha = medio - 1;
      }
    }

    print('No se encontró el libro.');
  }

  void ordenarListaPorTitulo() {
    for (int i = 0; i < libros.length - 1; i++) {
      for (int j = 0; j < libros.length - 1 - i; j++) {
        if (libros[j].titulo.toLowerCase().compareTo(
              libros[j + 1].titulo.toLowerCase(),
            ) >
            0) {
          Libro temporal = libros[j];
          libros[j] = libros[j + 1];
          libros[j + 1] = temporal;
        }
      }
    }
  }

  void eliminarLibro() {
    print('\n ELIMINAR LIBRO ');

    stdout.write('Ingresa el ID del libro: ');
    int? id = int.tryParse(stdin.readLineSync()!);

    if (id == null) {
      print('Error: ID inválido.');
      return;
    }

    for (int i = 0; i < libros.length; i++) {
      if (libros[i].id == id) {
        Libro eliminado = libros[i];
        libros.removeAt(i);
        tablaHashPorIsbn.remove(eliminado.isbn);
        prestamosActivos.remove(eliminado.isbn);
        arbolLibros.eliminar(eliminado.id);
        grafoRelaciones.eliminarVertice(eliminado.titulo);

        historial.push('Libro eliminado: "${eliminado.titulo}" (ID: $id)');
        print('Libro eliminado correctamente.');
        return;
      }
    }

    print('No se encontró el libro.');
  }

  /// BÚSQUEDA RÁPIDA CON TABLA HASH (O(1) promedio por ISBN)
  void buscarLibroPorIsbnHash() {
    print('\n BÚSQUEDA RÁPIDA POR ISBN (TABLA HASH) ');

    stdout.write('Ingresa el ISBN del libro: ');
    String isbn = stdin.readLineSync()!.trim();

    Libro? libro = tablaHashPorIsbn[isbn];
    if (libro != null) {
      print('Libro localizado instantáneamente:');
      libro.mostrarInfo();
      historial.push('Consulta Hash por ISBN: $isbn');
    } else {
      print('No existe ningún libro con el ISBN "$isbn".');
    }
  }

  /// PRÉSTAMO DE LIBRO + COLA DE ESPERA (FIFO)
  void registrarPrestamo() {
    print('\n REGISTRAR PRÉSTAMO ');
    stdout.write('Ingresa la matrícula del usuario: ');
    String matricula = stdin.readLineSync()!.trim();

    bool usuarioExiste = usuarios.any((u) => u.matricula == matricula);
    if (!usuarioExiste) {
      print('Error: No existe un usuario con esa matrícula.');
      return;
    }

    stdout.write('Ingresa el ISBN del libro a prestar: ');
    String isbn = stdin.readLineSync()!.trim();

    Libro? libro = tablaHashPorIsbn[isbn];
    if (libro == null) {
      print('Error: No se encontró un libro con ese ISBN.');
      return;
    }

    if (libro.disponible) {
      libro.disponible = false;
      prestamosActivos[isbn] = matricula;
      historial.push('Préstamo: "${libro.titulo}" -> Matrícula $matricula');
      print('Préstamo registrado con éxito.');
    } else {
      print('El libro "${libro.titulo}" está prestado actualmente (a ${prestamosActivos[isbn]}).');
      stdout.write('¿Deseas agregar al usuario a la cola de espera? (s/n): ');
      String resp = stdin.readLineSync()!.trim().toLowerCase();
      if (resp == 's') {
        colaEspera.encolar(matricula, isbn);
        historial.push('Cola de espera: Matrícula $matricula espera ISBN $isbn');
        print('Usuario agregado a la cola de espera (FIFO).');
      }
    }
  }

  /// DEVOLUCIÓN DE LIBRO + ASIGNACIÓN AUTOMÁTICA DESDE LA COLA
  void registrarDevolucion() {
    print('\n REGISTRAR DEVOLUCIÓN ');
    stdout.write('Ingresa el ISBN del libro devuelto: ');
    String isbn = stdin.readLineSync()!.trim();

    Libro? libro = tablaHashPorIsbn[isbn];
    if (libro == null) {
      print('Error: No se encontró un libro con ese ISBN.');
      return;
    }

    if (libro.disponible) {
      print('El libro ya figuraba como disponible.');
      return;
    }

    String usuarioAnterior = prestamosActivos.remove(isbn) ?? 'Desconocido';
    historial.push('Devolución: "${libro.titulo}" devuelto por $usuarioAnterior');

    // Revisar si hay alguien esperando este ISBN en la cola FIFO
    SolicitudEspera? siguiente = colaEspera.desencolarPorIsbn(isbn);
    if (siguiente != null) {
      libro.disponible = false;
      prestamosActivos[isbn] = siguiente.matriculaUsuario;
      historial.push(
        'Asignación automática (Cola): "${libro.titulo}" = Matrícula ${siguiente.matriculaUsuario}',
      );
      print(
        'Devolución registrada. El libro se asignó automáticamente al siguiente en cola: ${siguiente.matriculaUsuario}.',
      );
    } else {
      libro.disponible = true;
      print('Devolución registrada. El libro vuelve a estar disponible.');
    }
  }

  void mostrarHistorialPila() {
    print('');
    historial.mostrar();
  }

  void mostrarColaEspera() {
    print('');
    colaEspera.mostrar();
  }

  /// ÁRBOL BINARIO DE BÚSQUEDA (BST) Y RECURSIVIDAD
  void menuArbolBST() {
    print('\n ÁRBOL BINARIO DE BÚSQUEDA (BST) ');
    if (libros.isEmpty) {
      print('El catálogo está vacío.');
      return;
    }
    arbolLibros.recorridoInorden();
    arbolLibros.recorridoPreorden();
    arbolLibros.recorridoPostorden();
    print('Total de libros disponibles (conteo recursivo): ${arbolLibros.contarDisponibles()}');

    stdout.write('Ingresa un ID para buscar en el BST (o Enter para omitir): ');
    String entrada = stdin.readLineSync()!.trim();
    if (entrada.isNotEmpty) {
      int? id = int.tryParse(entrada);
      if (id != null) {
        Libro? encontrado = arbolLibros.buscar(id);
        if (encontrado != null) {
          print('Encontrado en BST:');
          encontrado.mostrarInfo();
        } else {
          print('ID no encontrado en el BST.');
        }
      }
    }
  }

  /// DEMOSTRACIÓN DE ÁRBOL AVL (DESBALANCEO Y ROTACIÓN)
  void demostrarArbolAVL() {
    print('\n DEMOSTRACIÓN DE ÁRBOL AVL (BALANCEO Y ROTACIONES)');
    ArbolAVL avl = ArbolAVL();
    List<int> secuencia = [30, 20, 10, 40, 50, 25];
    print('Insertando secuencia que provoca desbalanceo: $secuencia');
    for (int v in secuencia) {
      print('Insertando $v...');
      avl.insertarConTraza(v);
    }
    print('\nEstructura final balanceada del Árbol AVL (h=altura, FB=factor de balance):');
    avl.imprimirArbol(avl.raiz);
  }

  /// GRAFO DE LIBROS RELACIONADOS
  void gestionarGrafoLibros() {
    print('\n GRAFO DE LIBROS RELACIONADOS ');
    grafoRelaciones.mostrarGrafo();
    stdout.write('\n¿Deseas crear una relación manual entre dos libros? (s/n): ');
    String resp = stdin.readLineSync()!.trim().toLowerCase();
    if (resp == 's') {
      stdout.write('Título del primer libro: ');
      String libroA = stdin.readLineSync()!.trim();
      stdout.write('Título del segundo libro: ');
      String libroB = stdin.readLineSync()!.trim();
      if (libroA.isNotEmpty && libroB.isNotEmpty) {
        grafoRelaciones.agregarRelacion(libroA, libroB);
        historial.push('Relación en grafo: "$libroA" <-> "$libroB"');
        print('Relación agregada.');
        grafoRelaciones.mostrarGrafo();
      }
    }
  }
}