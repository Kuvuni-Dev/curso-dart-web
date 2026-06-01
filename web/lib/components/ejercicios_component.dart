import 'dart:convert';
import 'dart:js_interop';
import 'package:markdown/markdown.dart' as md;
import 'package:web/web.dart';

/// Renderiza la cuadrícula de ejercicios cargando el manifest desde exercises/manifest.json.
class EjerciciosComponent {
  /// Inicia la carga del manifest y renderiza las tarjetas en #ejercicios-content.
  static void render() {
    final content =
        document.querySelector('#ejercicios-content') as HTMLElement?;
    if (content == null) return;

    content.innerHTML =
        '<p class="loading-text">Cargando ejercicios...</p>'.toJS;

    _fetchText('exercises/manifest.json').then((raw) {
      final lista = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();

      content.innerHTML = ''.toJS;
      final grid = document.createElement('div') as HTMLElement;
      grid.className = 'ejercicios-grid';

      for (final item in lista) {
        grid.appendChild(_buildCard(item));
      }

      content.appendChild(grid);
    });
  }

  static HTMLElement _buildCard(Map<String, dynamic> e) {
    final titulo = e['titulo'] as String;
    final descripcion = e['descripcion'] as String;
    final nivel = e['nivel'] as String;
    final icono = e['icono'] as String;
    final enunciado = e['enunciado'] as String;
    final solucion = e['solucion'] as String?;
    final plantilla = e['plantilla'] as String?;

    final nivelClass = nivel.toLowerCase().replaceAll(RegExp(r'\s+'), '-');

    final card = document.createElement('div') as HTMLElement;
    card.className = 'exercise-card';

    final solucionBtn = solucion != null
        ? '<button class="exercise-btn exercise-btn--code">Ver solución</button>'
        : '<span class="exercise-btn exercise-btn--pending">Sin solución aún</span>';

    final practicarBtn = plantilla != null
        ? '<button class="exercise-btn exercise-btn--dartpad">Practicar</button>'
        : '';

    card.innerHTML =
        '''
      <div class="exercise-header">
        <span class="level-badge level-$nivelClass">$nivel</span>
        <span class="exercise-icon">$icono</span>
      </div>
      <h3>$titulo</h3>
      <p>$descripcion</p>
      <div class="exercise-footer">
        <button class="exercise-btn exercise-btn--enunciado">Ver enunciado</button>
        $solucionBtn
        $practicarBtn
      </div>
    '''
            .toJS;

    // Botón enunciado → lector MD
    final btnEnunciado =
        card.querySelector('.exercise-btn--enunciado') as HTMLButtonElement?;
    btnEnunciado?.onClick.listen((_) {
      _showReader(titulo, enunciado);
    });

    // Botón solución → modal de código (solo si existe)
    if (solucion != null) {
      final btnCodigo =
          card.querySelector('.exercise-btn--code') as HTMLButtonElement?;
      btnCodigo?.onClick.listen((_) {
        _showCodeModal(titulo, solucion);
      });
    }

    // Botón practicar → DartPad embed
    if (plantilla != null) {
      final btnPracticar =
          card.querySelector('.exercise-btn--dartpad') as HTMLButtonElement?;
      btnPracticar?.onClick.listen((_) {
        _showDartPad(titulo, plantilla);
      });
    }

    return card;
  }

  /// Abre el lector de markdown con el enunciado del ejercicio.
  static void _showReader(String titulo, String archivo) {
    _fetchText('exercises/$archivo').then((markdownText) {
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

      final article = overlay.querySelector('.md-reader-body') as HTMLElement?;
      article?.innerHTML = html.toJS;

      document.body?.appendChild(overlay);

      final closeBtn =
          overlay.querySelector('.md-reader-close') as HTMLButtonElement?;
      closeBtn?.onClick.listen((_) {
        overlay.remove();
      });

      overlay.onClick.listen((ev) {
        if ((ev.target as HTMLElement?)?.className == 'md-reader-overlay') {
          overlay.remove();
        }
      });
    });
  }

  /// Abre el modal de código con la solución del ejercicio.
  static void _showCodeModal(String titulo, String archivo) {
    _fetchText('exercises/$archivo').then((codigo) {
      final overlay = document.createElement('div') as HTMLElement;
      overlay.className = 'code-modal-overlay';
      overlay.innerHTML =
          '''
        <div class="code-modal" role="dialog" aria-modal="true" aria-label="$titulo">
          <div class="code-modal-header">
            <h2 class="code-modal-title">$titulo — Solución</h2>
            <button class="code-modal-close" aria-label="Cerrar">✕</button>
          </div>
          <div class="code-modal-body">
            <pre><code class="language-dart"></code></pre>
          </div>
        </div>
      '''
              .toJS;

      final codeEl = overlay.querySelector('code') as HTMLElement?;
      codeEl?.textContent = codigo;

      document.body?.appendChild(overlay);

      final closeBtn =
          overlay.querySelector('.code-modal-close') as HTMLButtonElement?;
      closeBtn?.onClick.listen((_) {
        overlay.remove();
      });

      overlay.onClick.listen((ev) {
        if ((ev.target as HTMLElement?)?.className == 'code-modal-overlay') {
          overlay.remove();
        }
      });
    });
  }

  /// Abre DartPad embed en un modal y le envía la plantilla por postMessage.
  static void _showDartPad(String titulo, String plantilla) {
    _fetchText('exercises/' + plantilla).then((codigo) {
      final overlay = document.createElement('div') as HTMLElement;
      overlay.className = 'code-modal-overlay';
      overlay.innerHTML =
          '''
        <div class="code-modal" role="dialog" aria-modal="true" aria-label="DartPad">
          <div class="code-modal-header">
            <h2 class="code-modal-title">$titulo — Practica en DartPad</h2>
            <button class="code-modal-close" aria-label="Cerrar">✕</button>
          </div>
          <div class="code-modal-body" style="padding:0;">
            <iframe id="dartpad-iframe" src="https://dartpad.dev/embed-dart.html?theme=dark&null_safety=true" style="width:100%;height:500px;border:none;overflow:hidden;border-radius:0 0 12px 12px;"></iframe>
          </div>
        </div>
      '''
              .toJS;
      document.body?.appendChild(overlay);
      final closeBtn =
          overlay.querySelector('.code-modal-close') as HTMLButtonElement?;
      closeBtn?.onClick.listen((ev) {
        overlay.remove();
      });
      overlay.onClick.listen((ev) {
        if ((ev.target as HTMLElement?)?.className == 'code-modal-overlay') {
          overlay.remove();
        }
      });
      // Espera a que el iframe cargue y envía el código
      final iframe =
          overlay.querySelector('#dartpad-iframe') as HTMLIFrameElement?;
      iframe?.onClick.listen((ev) {
        // Alternativa: serializar a JSON para máxima compatibilidad
        // iframe.contentWindow?.postMessage(jsonEncode({
        //   'sourceCode': codigo,
        //   'type': 'sourceCode',
        //   'channel': 'dartpad.embed',
        // }), '*');

        // Alternativa recomendada: enviar el mapa directamente (moderno)
        final message = {
          'sourceCode': codigo,
          'type': 'sourceCode',
          'channel': 'dartpad.embed',
        }.jsify();

        iframe.contentWindow?.postMessage(message, '*'.toJS);
      });
    });
  }

  /// Descarga el texto de una URL relativa al servidor.
  static Future<String> _fetchText(String url) async {
    // 1. fetch devuelve un JSPromise → convertirlo a Future
    final jsResponse = await window.fetch(url.toJS).toDart;

    // 2. jsResponse.text() devuelve otro JSPromise → convertirlo también
    final jsText = await jsResponse.text().toDart;

    // 3. jsText es un JSString → convertirlo a String Dart
    return jsText.toDart;
  }
}
