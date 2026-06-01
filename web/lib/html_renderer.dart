import 'dart:js_interop';
import 'package:web/web.dart' as web;

/// Clase base para renderizar componentes HTML de forma reutilizable
abstract class HtmlRenderer {
  /// Contenedor donde se renderiza el contenido
  late web.HTMLElement contenedor;

  /// Identificador del contenedor
  String get contenedorId => '#output';

  /// Inicia el renderizado. Se llama una sola vez al cargar la lección.
  void inicializar() {
    contenedor = web.document.querySelector(contenedorId) as web.HTMLElement;
    limpiar();
    renderizar();
  }

  /// Limpia el contenedor
  void limpiar() {
    contenedor.innerHTML = ''.toJS;
  }

  /// Método abstracto que cada lección debe implementar
  void renderizar();

  /// Método auxiliar para crear elementos
  web.HTMLElement crearElemento(
    String etiqueta, {
    String? id,
    String? clase,
    String? html,
    String? texto,
  }) {
    final elemento = web.document.createElement(etiqueta) as web.HTMLElement;

    if (id != null) elemento.id = id;
    if (clase != null) elemento.className = clase;
    if (html != null) elemento.innerHTML = html.toJS;
    if (texto != null) elemento.textContent = texto;

    return elemento;
  }

  /// Método auxiliar para añadir elementos al contenedor
  void anadir(web.HTMLElement elemento) {
    contenedor.appendChild(elemento);
  }

  /// Método auxiliar para usar el patrón builder (encadenamiento)
  void crearYAnadir(
    String etiqueta, {
    String? id,
    String? clase,
    String? html,
    String? texto,
    Function(web.HTMLElement)? configurar,
  }) {
    final elemento = crearElemento(
      etiqueta,
      id: id,
      clase: clase,
      html: html,
      texto: texto,
    );
    if (configurar != null) {
      configurar(elemento);
    }
    anadir(elemento);
  }
}
