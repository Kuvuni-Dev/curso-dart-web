import 'package:web/web.dart' as web;
import '../lib/html_renderer.dart';

/// Lección 2: Listas dinámicas
class Leccion02Listas extends HtmlRenderer {
  @override
  void renderizar() {
    crearYAnadir('h2', texto: 'Lección 2: Listas dinámicas');

    crearYAnadir(
      'p',
      html:
          '<em>Crea una lista interactiva donde puedes añadir y eliminar elementos</em>',
    );

    // Contenedor de entrada
    final inputContainer = crearElemento('div', clase: 'input-container');

    final input = crearElemento('input') as web.HTMLInputElement;
    input.id = 'nuevoElemento';
    input.placeholder = 'Escribe un elemento...';
    inputContainer.appendChild(input);

    final boton =
        crearElemento('button', texto: '➕ Añadir') as web.HTMLButtonElement;
    boton.className = 'btn btn-success';
    inputContainer.appendChild(boton);

    anadir(inputContainer);

    // Lista
    final lista = crearElemento('ul', id: 'lista') as web.HTMLUListElement;
    anadir(lista);

    // Contador
    final contador = crearElemento('p', clase: 'contador');
    contador.textContent = 'Elementos: 0';
    anadir(contador);

    // Función para actualizar contador
    void actualizarContador() {
      final items = lista.querySelectorAll('li').length;
      contador.textContent = 'Elementos: $items';
    }

    // Función para añadir elemento
    void agregarElemento() {
      final texto = input.value.trim();
      if (texto.isEmpty) {
        input.focus();
        return;
      }

      final li = crearElemento('li', texto: texto) as web.HTMLLIElement;

      // Botón para marcar como completado
      final btnCompletar =
          crearElemento('button', texto: '✓') as web.HTMLButtonElement;
      btnCompletar.className = 'btn-completar';
      btnCompletar.onClick.listen((_) {
        li.classList.toggle('completado');
      });

      // Botón para borrar
      final btnBorrar =
          crearElemento('button', texto: '✕') as web.HTMLButtonElement;
      btnBorrar.className = 'btn-borrar';
      btnBorrar.onClick.listen((_) {
        li.remove();
        actualizarContador();
      });

      final botones = crearElemento('div', clase: 'botones-item');
      botones.appendChild(btnCompletar);
      botones.appendChild(btnBorrar);

      li.appendChild(botones);
      lista.appendChild(li);

      input.value = '';
      input.focus();
      actualizarContador();
    }

    boton.onClick.listen((_) => agregarElemento());
    input.onKeyUp.listen((e) {
      if ((e).key == 'Enter') agregarElemento();
    });

    // Enfocar el input al cargar
    input.focus();
  }
}
