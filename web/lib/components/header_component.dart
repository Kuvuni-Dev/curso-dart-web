import 'dart:js_interop';
import 'package:web/web.dart';

/// Crea y gestiona el header con el toggle de tema claro/oscuro.
class HeaderComponent {
  static const _storageKey = 'kuvuni-theme';

  /// Construye el header, lo monta en el DOM y activa el toggle de tema.
  static void render() {
    final header = document.createElement('header') as HTMLElement;
    header.className = 'site-header';
    header.setAttribute('role', 'banner');
    header.innerHTML =
        '''
      <div class="brand">
        <img src="assets/images/base_transparente.png" alt="Patito Kuvuni" class="logo">
        <div>
          <h1 class="brand-name">Curso Dart</h1>
          <p class="brand-sub">Aprende Dart con Julián - Kuvuni</p>
        </div>
      </div>
      <div class="theme-control">
        <input class="theme-switch-input" type="checkbox" id="themeToggleCheckbox"
               aria-label="Alternar tema claro y oscuro" />
        <label id="themeToggleLabel" class="theme-toggle"
               for="themeToggleCheckbox" aria-hidden="true">🌙</label>
      </div>
    '''
            .toJS;

    document.body?.appendChild(header);
    _initThemeToggle();
  }

  /// Conecta el checkbox al sistema de temas.
  static void _initThemeToggle() {
    final checkbox =
        document.querySelector('#themeToggleCheckbox') as HTMLInputElement?;
    final label = document.querySelector('#themeToggleLabel') as HTMLElement?;

    final savedTheme = window.localStorage.getItem(_storageKey) ?? 'light';
    _applyTheme(savedTheme, checkbox, label);

    checkbox?.addEventListener(
      'change',
      (Event e) {
        final next = checkbox.checked ? 'dark' : 'light';
        _applyTheme(next, checkbox, label);
        window.localStorage.setItem(_storageKey, next);
      }.toJS,
    );
  }

  static void _applyTheme(
    String theme,
    HTMLInputElement? checkbox,
    HTMLElement? label,
  ) {
    if (theme == 'dark') {
      document.body?.setAttribute('data-theme', 'dark');
      if (checkbox != null) checkbox.checked = true;
      if (label != null) {
        label.classList.add('on');
        label.textContent = '☀️';
      }
    } else {
      document.body?.removeAttribute('data-theme');
      if (checkbox != null) checkbox.checked = false;
      if (label != null) {
        label.classList.remove('on');
        label.textContent = '🌙';
      }
    }
  }
}
