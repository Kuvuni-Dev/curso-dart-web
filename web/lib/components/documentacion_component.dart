import 'dart:convert';
import 'dart:js_interop';
import 'package:markdown/markdown.dart' as md;
import 'package:web/web.dart';

/// Renderiza las tarjetas de documentación cargando el manifest desde docs/manifest.json.
class DocumentacionComponent {
  /// Inicia la carga del manifest y renderiza las tarjetas en #documentacion-content.
  static void render() {
    final content =
        document.querySelector('#documentacion-content') as HTMLElement?;
    if (content == null) return;

    content.innerHTML =
        '<p class="loading-text">Cargando documentación...</p>'.toJS;

    _fetchText('docs/manifest.json').then((raw) {
      final lista = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();

      content.innerHTML = ''.toJS;
      final container = document.createElement('div') as HTMLElement;
      container.className = 'doc-container';

      for (final item in lista) {
        container.appendChild(_buildCard(item));
      }

      content.appendChild(container);
    });
  }

  static HTMLElement _buildCard(Map<String, dynamic> d) {
    final titulo = d['titulo'] as String;
    final descripcion = d['descripcion'] as String;
    final icono = d['icono'] as String;
    final archivo = d['archivo'] as String;
    final tipo = ((d['tipo'] as String?) ?? '').trim().toLowerCase();
    final esPdf = tipo == 'pdf' || _isPdf(archivo);

    final card = document.createElement('div') as HTMLElement;
    card.className = 'doc-card';
    card.innerHTML =
        '''
      <div class="doc-card-icon">$icono</div>
      <h3>$titulo</h3>
      <p>$descripcion</p>
      <button class="doc-btn">Leer →</button>
    '''
            .toJS;

    final btn = card.querySelector('.doc-btn') as HTMLButtonElement?;
    btn?.addEventListener(
      'click',
      (Event _) {
        if (esPdf) {
          _showPdfReader(titulo, archivo);
        } else {
          _showReader(titulo, archivo);
        }
      }.toJS,
    );

    return card;
  }

  static bool _isPdf(String archivo) {
    return archivo.toLowerCase().endsWith('.pdf');
  }

  static String _buildDocUrl(String archivo) {
    return Uri.encodeFull('docs/$archivo');
  }

  /// Abre un lector a pantalla completa con el contenido del MD renderizado.
  static void _showReader(String titulo, String archivo) {
    _fetchText(_buildDocUrl(archivo)).then((markdownText) {
      final html = md.markdownToHtml(
        markdownText,
        extensionSet: md.ExtensionSet.gitHubWeb,
      );

      final overlay = document.createElement('div') as HTMLElement;
      overlay.className = 'md-reader-overlay';
      overlay.innerHTML =
          '''
        <div class="md-reader" role="dialog" aria-modal="true" aria-label="$titulo">
          <div class="md-reader-header">
            <span class="md-reader-title">$titulo</span>
            <button class="md-reader-close" aria-label="Cerrar">✕ Cerrar</button>
          </div>
          <article class="md-reader-body md-prose"></article>
        </div>
      '''
              .toJS;

      // Insertar el HTML renderizado del markdown
      final article = overlay.querySelector('.md-reader-body') as HTMLElement?;
      article?.innerHTML = html.toJS;

      document.body?.appendChild(overlay);

      // Cerrar con el botón
      final closeBtn =
          overlay.querySelector('.md-reader-close') as HTMLButtonElement?;
      closeBtn?.addEventListener(
        'click',
        (Event _) {
          overlay.remove();
        }.toJS,
      );

      // Cerrar haciendo clic en el fondo
      overlay.addEventListener(
        'click',
        (Event ev) {
          if ((ev.target as HTMLElement?)?.className == 'md-reader-overlay') {
            overlay.remove();
          }
        }.toJS,
      );
    });
  }

  /// Abre un visor embebido para recursos PDF.
  static void _showPdfReader(String titulo, String archivo) {
    final pdfUrl = _buildDocUrl(archivo);
    final overlay = document.createElement('div') as HTMLElement;
    overlay.className = 'md-reader-overlay';
    overlay.innerHTML =
        '''
        <div class="md-reader" role="dialog" aria-modal="true" aria-label="$titulo">
          <div class="md-reader-header">
            <span class="md-reader-title">$titulo</span>
            <a class="doc-btn" href="$pdfUrl" target="_blank" rel="noopener noreferrer" style="margin-right:.5rem; text-decoration:none;">Descargar PDF</a>
            <button class="md-reader-close" aria-label="Cerrar">✕ Cerrar</button>
          </div>
          <article class="md-reader-body">
            <iframe
              title="$titulo"
              src="$pdfUrl"
              style="width:100%;height:75vh;border:0;"
            ></iframe>
          </article>
        </div>
      '''
            .toJS;

    document.body?.appendChild(overlay);

    // Cerrar con el botón
    final closeBtn =
        overlay.querySelector('.md-reader-close') as HTMLButtonElement?;
    closeBtn?.addEventListener(
      'click',
      (Event _) {
        overlay.remove();
      }.toJS,
    );

    // Cerrar haciendo clic en el fondo
    overlay.addEventListener(
      'click',
      (Event ev) {
        if ((ev.target as HTMLElement?)?.className == 'md-reader-overlay') {
          overlay.remove();
        }
      }.toJS,
    );
  }

  /// Descarga el texto de una URL relativa al servidor.
  static Future<String> _fetchText(String url) async {
    final response = await window.fetch(url.toJS).toDart;
    final jsText = await response.text().toDart;
    return jsText.toDart;
  }
}
