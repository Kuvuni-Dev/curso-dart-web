import 'package:web/web.dart' as web;
import '../lib/html_renderer.dart';

/// Lección 3: Tablas dinámicas
class Leccion03Tablas extends HtmlRenderer {
  @override
  void renderizar() {
    crearYAnadir('h2', texto: 'Lección 3: Tablas dinámicas');

    crearYAnadir(
      'p',
      html:
          '<em>Aprende a generar y manipular tablas de datos de forma dinámica</em>',
    );

    // Contenedor de entrada
    final inputContainer = crearElemento('div', clase: 'input-container');

    final nombre = crearElemento('input') as web.HTMLInputElement;
    nombre.placeholder = 'Nombre';
    inputContainer.appendChild(nombre);

    final edad = crearElemento('input') as web.HTMLInputElement;
    edad.type = 'number';
    edad.placeholder = 'Edad';
    edad.min = '1';
    edad.max = '120';
    inputContainer.appendChild(edad);

    final ciudad = crearElemento('input') as web.HTMLInputElement;
    ciudad.placeholder = 'Ciudad';
    inputContainer.appendChild(ciudad);

    final boton =
        crearElemento('button', texto: '➕ Añadir fila')
            as web.HTMLButtonElement;
    boton.className = 'btn btn-primary';
    inputContainer.appendChild(boton);

    anadir(inputContainer);

    // Tabla
    final tabla = crearElemento('table', id: 'tabla') as web.HTMLTableElement;

    // Cabecera
    final thead =
        web.document.createElement('thead') as web.HTMLTableSectionElement;
    final filaEncabezado = thead.insertRow();
    filaEncabezado.insertCell(0).textContent = 'Nombre';
    filaEncabezado.insertCell(1).textContent = 'Edad';
    filaEncabezado.insertCell(2).textContent = 'Ciudad';
    filaEncabezado.insertCell(3).textContent = 'Acciones';

    tabla.appendChild(thead);

    // Cuerpo
    final tbody =
        web.document.createElement('tbody') as web.HTMLTableSectionElement;
    tabla.appendChild(tbody);

    anadir(tabla);

    // Contador
    final contador = crearElemento('p', clase: 'contador');
    contador.textContent = 'Filas: 0';
    anadir(contador);

    // Función para actualizar contador
    void actualizarContador() {
      final filas = tbody.querySelectorAll('tr').length;
      contador.textContent = 'Filas: $filas';
    }

    // Función para añadir fila
    void agregarFila() {
      final nombreTxt = nombre.value.trim();
      final edadTxt = edad.value.trim();
      final ciudadTxt = ciudad.value.trim();

      if (nombreTxt.isEmpty || edadTxt.isEmpty || ciudadTxt.isEmpty) {
        contador.textContent = '❌ Rellena todos los campos';
        contador.style.color = 'red';
        return;
      }

      final fila = tbody.insertRow();
      fila.insertCell(0).textContent = nombreTxt;
      fila.insertCell(1).textContent = edadTxt;
      final celdaCiudad = fila.insertCell(2);
      celdaCiudad.textContent = ciudadTxt;

      // Botón de borrar
      final celdaAcciones = fila.insertCell(3);
      final btnBorrar =
          crearElemento('button', texto: '🗑️ Borrar') as web.HTMLButtonElement;
      btnBorrar.className = 'btn-tabla-borrar';
      btnBorrar.onClick.listen((_) {
        fila.remove();
        actualizarContador();
        contador.style.color = 'inherit';
      });

      celdaAcciones.appendChild(btnBorrar);

      nombre.value = '';
      edad.value = '';
      ciudad.value = '';
      nombre.focus();
      actualizarContador();
      contador.style.color = 'inherit';
    }

    boton.onClick.listen((_) => agregarFila());

    // Enfocar el primer input al cargar
    nombre.focus();
  }
}
