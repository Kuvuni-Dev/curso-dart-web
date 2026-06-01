import 'dart:js_interop';
import 'dart:convert';
import 'package:web/web.dart';

/// Renderiza la cuadrícula de ejemplos cargando el manifest desde examples/manifest.json.
class EjemplosComponent {
  /// Inicia la carga del manifest y renderiza las tarjetas en #ejemplos-content.
  static void render() {
    final content = document.querySelector('#ejemplos-content') as HTMLElement?;
    if (content == null) return;

    content.innerHTML = '<p class="loading-text">Cargando ejemplos...</p>'.toJS;

    _fetchText('examples/manifest.json').then((raw) {
      final lista = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();

      content.innerHTML = ''.toJS;
      final grid = document.createElement('div') as HTMLElement;
      grid.className = 'ejemplos-grid';

      for (final item in lista) {
        grid.appendChild(_buildCard(item));
      }

      content.appendChild(grid);
    });
  }

  static HTMLElement _buildCard(Map<String, dynamic> e) {
    final titulo = e['titulo'] as String;
    final descripcion = e['descripcion'] as String;
    final archivo = e['archivo'] as String;
    final icono = e['icono'] as String;

    final card = document.createElement('div') as HTMLElement;
    card.className = 'example-card';
    card.innerHTML =
        '''
      <div class="example-card-header">
        <span class="example-icon">$icono</span>
        <h3>$titulo</h3>
      </div>
      <p class="example-description">$descripcion</p>
      <div class="example-footer">
        <code class="example-file">$archivo</code>
        <button class="example-btn">Ver código</button>
      </div>
    '''
            .toJS;

    final btn = card.querySelector('.example-btn') as HTMLButtonElement?;
    btn?.addEventListener(
      'click',
      (Event _) {
        _showModal(titulo, archivo);
      }.toJS,
    );

    return card;
  }

  /// Muestra un modal con el contenido real del archivo .dart.
  static void _showModal(String titulo, String archivo) {
    _fetchText('examples/$archivo').then((codigo) {
      final overlay = document.createElement('div') as HTMLElement;
      overlay.className = 'code-modal-overlay';
      overlay.innerHTML =
          '''
        <div class="code-modal" role="dialog" aria-modal="true" aria-label="$titulo">
          <div class="code-modal-header">
            <h2 class="code-modal-title">$titulo</h2>
            <button class="code-modal-close" aria-label="Cerrar">✕</button>
          </div>
          <div class="code-modal-body">
            <pre><code class="language-dart"></code></pre>
          </div>
        </div>
      '''
              .toJS;

      // Insertar el código como texto plano para evitar inyección HTML
      final codeEl = overlay.querySelector('code') as HTMLElement?;
      codeEl?.textContent = codigo;

      document.body?.appendChild(overlay);

      // Cerrar con el botón ✕
      final closeBtn =
          overlay.querySelector('.code-modal-close') as HTMLButtonElement?;
      closeBtn?.addEventListener(
        'click',
        (Event _) {
          overlay.remove();
        }.toJS,
      );

      // Cerrar haciendo clic fuera del modal
      overlay.addEventListener(
        'click',
        (Event ev) {
          if ((ev.target as HTMLElement?)?.className == 'code-modal-overlay') {
            overlay.remove();
          }
        }.toJS,
      );
    });
  }

  /// Descarga el texto de una URL relativa al servidor.
  static Future<String> _fetchText(String url) async {
    final response = await window.fetch(url.toJS).toDart;
    final jsText = await response.text().toDart;
    return jsText.toDart;
  }
}
