import 'dart:io';
import 'package:estructura_de_datos_ejemplo/Biblioteca.dart';

void main() {
  Biblioteca biblioteca = Biblioteca();
  int opcion = 0;

  do {
    print('       SISTEMA DE BIBLIOTECA DIGITAL      ');
    print('1.  Registrar libro');
    print('2.  Registrar usuario');
    print('3.  Mostrar catálogo');
    print('4.  Mostrar usuarios');
    print('5.  Buscar libro (secuencial por título)');
    print('6.  Buscar libro (binaria por título)');
    print('7.  Buscar libro por ISBN (Tabla Hash)');
    print('8.  Ordenar libros por título (Bubble Sort)');
    print('9.  Ordenar libros por autor (Insertion Sort)');
    print('10. Eliminar libro');
    print('11. Registrar préstamo');
    print('12. Registrar devolución');
    print('13. Ver historial de movimientos (Pila)');
    print('14. Ver lista de espera (Cola)');
    print('15. Recorridos y búsqueda en Árbol BST');
    print('16. Demostración de balanceo en Árbol AVL');
    print('17. Ver / vincular libros relacionados (Grafo)');
    print('18. Salir');
   

    stdout.write('Selecciona una opción: ');
    opcion = int.tryParse(stdin.readLineSync()!) ?? 0;

    switch (opcion) {
      case 1:
        biblioteca.registrarLibro();
        break;
      case 2:
        biblioteca.registrarUsuario();
        break;
      case 3:
        biblioteca.mostrarCatalogo();
        break;
      case 4:
        biblioteca.mostrarUsuarios();
        break;
      case 5:
        biblioteca.buscarLibroSecuencial();
        break;
      case 6:
        biblioteca.buscarLibroBinario();
        break;
      case 7:
        biblioteca.buscarLibroPorIsbnHash();
        break;
      case 8:
        biblioteca.ordenarBubbleSort();
        break;
      case 9:
        biblioteca.ordenarInsertionSort();
        break;
      case 10:
        biblioteca.eliminarLibro();
        break;
      case 11:
        biblioteca.registrarPrestamo();
        break;
      case 12:
        biblioteca.registrarDevolucion();
        break;
      case 13:
        biblioteca.mostrarHistorialPila();
        break;
      case 14:
        biblioteca.mostrarColaEspera();
        break;
      case 15:
        biblioteca.menuArbolBST();
        break;
      case 16:
        biblioteca.demostrarArbolAVL();
        break;
      case 17:
        biblioteca.gestionarGrafoLibros();
        break;
      case 18:
        print('Saliendo del sistema...');
        break;
      default:
        print('Opción inválida.');
    }
  } while (opcion != 18);
}