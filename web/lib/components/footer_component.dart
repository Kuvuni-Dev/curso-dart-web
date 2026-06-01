import 'dart:js_interop';
import 'package:web/web.dart';

/// Crea y monta el footer con el año en curso.
class FooterComponent {
  /// Construye el footer y lo añade al DOM.
  static void render() {
    final year = DateTime.now().year;

    final footer = document.createElement('footer') as HTMLElement;
    footer.className = 'site-footer';
    footer.innerHTML =
        '''
      <div class="footer-grid">

        <div class="footer-col footer-brand">
          <p class="footer-brand-name">Curso Dart y Flutter</p>
          <p class="footer-tagline">Aprende Dart desde cero</p>
          <p class="footer-copy">© $year Kuvuni</p>
        </div>

        <div class="footer-col">
          <h3 class="footer-heading">Recursos</h3>
          <nav aria-label="Recursos de Dart">
            <a href="https://dart.dev/guides" target="_blank" rel="noopener">Documentación oficial</a>
            <a href="https://pub.dev" target="_blank" rel="noopener">pub.dev</a>
            <a href="https://dartpad.dev" target="_blank" rel="noopener">DartPad</a>
          </nav>
        </div>

        <div class="footer-col">
          <h3 class="footer-heading">Contacto</h3>
          <nav aria-label="Redes del autor">
            <a class="footer-social-link" href="https://www.linkedin.com/in/juliangm/" target="_blank" rel="noopener">
              <svg class="footer-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false">
                <path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.037-1.852-3.037-1.853 0-2.136 1.445-2.136 2.939v5.667H9.351V9h3.414v1.561h.046c.477-.9 1.637-1.85 3.37-1.85 3.601 0 4.267 2.37 4.267 5.455v6.286zM5.337 7.433a2.062 2.062 0 0 1-2.063-2.065 2.064 2.064 0 1 1 2.063 2.065zm1.782 13.019H3.555V9h3.564v11.452zM22.225 0H1.771C.792 0 0 .774 0 1.729v20.542C0 23.227.792 24 1.771 24h20.451C23.2 24 24 23.227 24 22.271V1.729C24 .774 23.2 0 22.222 0h.003z"/>
              </svg>
              LinkedIn
            </a>
            <a class="footer-social-link" href="https://github.com/kuvuni-dart-flutter" target="_blank" rel="noopener">
              <svg class="footer-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false">
                <path d="M12 .297c-6.63 0-12 5.373-12 12 0 5.303 3.438 9.8 8.205 11.385.6.113.82-.258.82-.577 0-.285-.01-1.04-.015-2.04-3.338.724-4.042-1.61-4.042-1.61C4.422 18.07 3.633 17.7 3.633 17.7c-1.087-.744.084-.729.084-.729 1.205.084 1.838 1.236 1.838 1.236 1.07 1.835 2.809 1.305 3.495.998.108-.776.417-1.305.76-1.605-2.665-.3-5.466-1.332-5.466-5.93 0-1.31.465-2.38 1.235-3.22-.135-.303-.54-1.523.105-3.176 0 0 1.005-.322 3.3 1.23.96-.267 1.98-.399 3-.405 1.02.006 2.04.138 3 .405 2.28-1.552 3.285-1.23 3.285-1.23.645 1.653.24 2.873.12 3.176.765.84 1.23 1.91 1.23 3.22 0 4.61-2.805 5.625-5.475 5.92.42.36.81 1.096.81 2.22 0 1.606-.015 2.896-.015 3.286 0 .315.21.69.825.57C20.565 22.092 24 17.592 24 12.297c0-6.627-5.373-12-12-12"/>
              </svg>
              GitHub
            </a>
          </nav>
        </div>

      </div>

      <p class="footer-made-with">
        Hecho con
        <svg class="footer-icon footer-icon--dart" viewBox="0 0 24 24" aria-label="Dart" role="img" focusable="false">
          <path d="M4.105 4.105S9.158 1.58 11.684.316a3.079 3.079 0 0 1 1.481-.315c.766.047 1.677.788 1.677.788L24 9.948v9.789h-4.263V24H9.789L.316 14.526S-.21 13.796.105 13.08c.316-.715 4-8.975 4-8.975zm.788 15.019l1.05 1.05 2.367-2.367-1.05-1.05-2.367 2.367zm14.476-5.787L9.158 3.126 5.998 9.79 14.21 18zm-3.154 5.576L6.104 8.712 3.735 14.29l8.212 8.212 4.268-3.569z"/>
        </svg>
        Dart
      </p>
    '''
            .toJS;

    document.body?.appendChild(footer);
  }
}
