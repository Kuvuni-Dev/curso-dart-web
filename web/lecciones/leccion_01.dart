import 'dart:js_interop';
import 'package:web/web.dart' as web;
import '../lib/html_renderer.dart';

/// Lección 1: Formularios interactivos
class Leccion01Formularios extends HtmlRenderer {
  @override
  void renderizar() {
    // Título
    crearYAnadir('h2', texto: 'Lección 1: Formularios interactivos');

    // Descripción
    crearYAnadir(
      'p',
      html:
          '<em>En esta lección aprenderemos a crear y validar un formulario simple usando package:web</em>',
    );

    // Contenedor principal
    final formulario = crearElemento(
      'div',
      id: 'formulario',
      clase: 'formulario',
    );

    // Campo de nombre
    crearYAnadir('label', html: '<strong>🔤 Nombre:</strong>', clase: 'label');
    final nombre = crearElemento('input') as web.HTMLInputElement;
    nombre.id = 'nombre';
    nombre.type = 'text';
    nombre.placeholder = 'Tu nombre completo';
    formulario.appendChild(nombre);

    // Campo de email
    crearYAnadir('label', html: '<strong>📧 Email:</strong>', clase: 'label');
    final email = crearElemento('input') as web.HTMLInputElement;
    email.id = 'email';
    email.type = 'email';
    email.placeholder = 'tu@email.com';
    formulario.appendChild(email);

    // Campo de edad
    crearYAnadir('label', html: '<strong>🎂 Edad:</strong>', clase: 'label');
    final edad = crearElemento('input') as web.HTMLInputElement;
    edad.type = 'number';
    edad.placeholder = '0';
    edad.min = '1';
    edad.max = '120';
    formulario.appendChild(edad);

    // Botón
    final boton =
        crearElemento('button', texto: '✓ Enviar') as web.HTMLButtonElement;
    boton.className = 'btn btn-primary';
    formulario.appendChild(boton);

    // Área de resultado
    final resultado = crearElemento('div', id: 'resultado', clase: 'resultado');
    resultado.style.display = 'none';
    formulario.appendChild(resultado);

    // Escuchar el botón
    boton.onClick.listen((_) {
      final nombreTxt = nombre.value.trim();
      final emailTxt = email.value.trim();
      final edadTxt = edad.value.trim();

      if (nombreTxt.isEmpty || emailTxt.isEmpty || edadTxt.isEmpty) {
        resultado.style.display = 'block';
        resultado.className = 'resultado error';
        resultado.textContent = '❌ Rellena todos los campos';
        return;
      }

      resultado.style.display = 'block';
      resultado.className = 'resultado success';
      resultado.innerHTML =
          '<strong>✓ Datos válidos:</strong><br>👤 $nombreTxt<br>📧 $emailTxt<br>🎂 $edadTxt años'
              .toJS;
    });

    // Permitir enviar con Enter
    nombre.onKeyUp.listen((e) {
      if ((e).key == 'Enter') email.focus();
    });
    email.onKeyUp.listen((e) {
      if ((e).key == 'Enter') edad.focus();
    });
    edad.onKeyUp.listen((e) {
      if ((e).key == 'Enter') boton.click();
    });

    anadir(formulario);
  }
}
