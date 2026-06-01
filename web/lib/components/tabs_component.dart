import 'dart:js_interop';
import 'package:web/web.dart';
import 'ejemplos_component.dart';
import 'ejercicios_component.dart';
import 'documentacion_component.dart';

/// Crea la navegación de pestañas, el contenido principal y gestiona la lógica de cambio.
class TabsComponent {
  /// Construye el nav + main, los monta en el DOM, y carga el contenido inicial.
  static void render() {
    // --- Barra de pestañas ---
    final nav = document.createElement('nav') as HTMLElement;
    nav.className = 'tabs-navigation';
    nav.setAttribute('role', 'tablist');
    nav.innerHTML =
        '''
      <button class="tab-btn active" data-tab="ejemplos" role="tab" aria-selected="true">
        <span class="tab-icon">📚</span>Ejemplos
      </button>
      <button class="tab-btn" data-tab="ejercicios" role="tab" aria-selected="false">
        <span class="tab-icon">✏️</span>Ejercicios
      </button>
      <button class="tab-btn" data-tab="documentacion" role="tab" aria-selected="false">
        <span class="tab-icon">📖</span>Documentación
      </button>
    '''
            .toJS;
    document.body?.appendChild(nav);

    // --- Paneles de contenido ---
    final main = document.createElement('main') as HTMLElement;
    main.id = 'main';
    main.setAttribute('tabindex', '0');
    main.innerHTML =
        '''
      <section id="ejemplos" class="tab-content active" role="tabpanel">
        <div class="section-header">
          <h2>Ejemplos Prácticos</h2>
          <p class="section-subtitle">Aprende con ejemplos paso a paso</p>
        </div>
        <section id="ejemplos-content" class="content-area"></section>
      </section>
      <section id="ejercicios" class="tab-content" role="tabpanel">
        <div class="section-header">
          <h2>Ejercicios</h2>
          <p class="section-subtitle">Practica lo que has aprendido</p>
        </div>
        <section id="ejercicios-content" class="content-area"></section>
      </section>
      <section id="documentacion" class="tab-content" role="tabpanel">
        <div class="section-header">
          <h2>Documentación</h2>
          <p class="section-subtitle">Referencias y guías completas</p>
        </div>
        <section id="documentacion-content" class="content-area"></section>
      </section>
    '''
            .toJS;
    document.body?.appendChild(main);

    _initListeners();
    EjemplosComponent.render(); // contenido inicial
  }

  /// Inicializa los listeners de las pestañas.
  static void _initListeners() {
    final tabs = document.querySelectorAll('.tab-btn');

    for (int i = 0; i < tabs.length; i++) {
      final tab = tabs.item(i) as HTMLButtonElement;

      tab.addEventListener(
        'click',
        (Event e) {
          final tabName = tab.getAttribute('data-tab') ?? '';
          _activateTab(tabName, tabs);
          _loadContent(tabName);
        }.toJS,
      );
    }
  }

  /// Activa visualmente la pestaña seleccionada.
  static void _activateTab(String tabName, NodeList tabs) {
    // Desactivar todos los botones
    for (int j = 0; j < tabs.length; j++) {
      final btn = tabs.item(j) as HTMLButtonElement;
      btn.classList.remove('active');
      btn.setAttribute('aria-selected', 'false');
    }

    // Activar el botón pulsado
    final activeBtn =
        document.querySelector('.tab-btn[data-tab="$tabName"]')
            as HTMLButtonElement?;
    activeBtn?.classList.add('active');
    activeBtn?.setAttribute('aria-selected', 'true');

    // Desactivar todos los paneles de contenido
    final contents = document.querySelectorAll('.tab-content');
    for (int j = 0; j < contents.length; j++) {
      (contents.item(j) as HTMLElement).classList.remove('active');
    }

    // Activar el panel correspondiente
    (document.querySelector('#$tabName') as HTMLElement?)?.classList.add(
      'active',
    );
  }

  /// Delega la carga de contenido al componente correspondiente.
  static void _loadContent(String tabName) {
    switch (tabName) {
      case 'ejemplos':
        EjemplosComponent.render();
        break;
      case 'ejercicios':
        EjerciciosComponent.render();
        break;
      case 'documentacion':
        DocumentacionComponent.render();
        break;
    }
  }
}
