import 'dart:js_interop';
import 'package:web/web.dart';

/// Crea y monta la sección hero de bienvenida.
class HeroComponent {
  /// Construye el hero y lo añade al DOM.
  static void render() {
    final section = document.createElement('section') as HTMLElement;
    section.className = 'hero';
    section.setAttribute('aria-label', 'Bienvenida al curso');
    section.innerHTML =
        '''
      <div class="hero-content">
        <img src="assets/images/base_transparente.png"
             alt="Patito programador"
             class="hero-image">
        <h2>Curso de Dart</h2>
        <p class="hero-sub">Aprende a programar con Dart desde cero hasta nivel avanzado</p>
        <div class="hero-badges">
          <span class="hero-badge">Dart 3+</span>
          <span class="hero-badge">Web con Dart</span>
          <span class="hero-badge">POO</span>
          <span class="hero-badge">Tu patito cree en ti</span>
        </div>
        <div class="hero-actions">
          <button id="hero-btn-ejemplos" class="btn-hero-primary">Ver ejemplos</button>
          <button id="hero-btn-ejercicios" class="btn-hero-secondary">Practicar</button>
        </div>
      </div>
    '''
            .toJS;

    document.body?.appendChild(section);

    // Conectar los botones CTA a las pestañas correspondientes.
    // Los botones de .tab-btn se crean por TabsComponent.render() justo después,
    // por lo que los listeners se disparan cuando ya existen en el DOM.
    (document.querySelector('#hero-btn-ejemplos') as HTMLButtonElement?)
        ?.addEventListener(
          'click',
          (Event e) {
            (document.querySelector('.tab-btn[data-tab="ejemplos"]')
                    as HTMLButtonElement?)
                ?.click();
          }.toJS,
        );

    (document.querySelector('#hero-btn-ejercicios') as HTMLButtonElement?)
        ?.addEventListener(
          'click',
          (Event e) {
            (document.querySelector('.tab-btn[data-tab="ejercicios"]')
                    as HTMLButtonElement?)
                ?.click();
          }.toJS,
        );
  }
}
