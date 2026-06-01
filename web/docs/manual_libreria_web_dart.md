# Manual completo de la librería `package:web` en Dart

Autor: Julián / Kuvuni  
Versión: 1.1  
Fecha: 27 de mayo de 2026

Este manual explica cómo usar la librería `package:web` de Dart para crear aplicaciones web interactivas desde cero. Es el sucesor moderno de `dart:html` y está alineado con los estándares del navegador.

---

## Índice

1. [Instalación y configuración](#1-instalacion-y-configuracion)
2. [Estructura de un proyecto web con Dart](#2-estructura-de-un-proyecto-web-con-dart)
3. [Importar la librería](#3-importar-la-libreria)
4. [El objeto `document`](#4-el-objeto-document)
5. [Seleccionar elementos del DOM](#5-seleccionar-elementos-del-dom)
6. [Crear y añadir elementos](#6-crear-y-anadir-elementos)
7. [Leer y modificar contenido](#7-leer-y-modificar-contenido)
8. [Modificar estilos y clases CSS](#8-modificar-estilos-y-clases-css)
9. [Atributos HTML](#9-atributos-html)
10. [Eventos del usuario](#10-eventos-del-usuario)
11. [Trabajar con formularios e inputs](#11-trabajar-con-formularios-e-inputs)
12. [Manipular listas y tablas](#12-manipular-listas-y-tablas)
13. [Timers y temporizadores](#13-timers-y-temporizadores)
14. [Peticiones HTTP con `fetch`](#14-peticiones-http-con-fetch)
15. [LocalStorage y SessionStorage](#15-localstorage-y-sessionstorage)
16. [Tipos de elementos más usados](#16-tipos-de-elementos-mas-usados)
17. [Diferencias con `dart:html`](#17-diferencias-con-darthtml)
18. [Ejemplo completo](#18-ejemplo-completo)

---

## 1. Instalación y configuración

### Añadir la dependencia en `pubspec.yaml`

```yaml
dependencies:
  web: ^1.1.1

dev_dependencies:
  build_runner: ^2.4.15
  build_web_compilers: ^4.1.6
```

Después ejecuta:

```bash
dart pub get
```

### Lanzar el servidor de desarrollo

```bash
dart pub global activate webdev
dart pub global run webdev serve
```

La aplicación estará disponible en `http://localhost:8080`.

---

## 2. Estructura de un proyecto web con Dart

```text
mi_web/
├── web/
│   ├── index.html      ← Punto de entrada HTML
│   ├── main.dart       ← Código Dart principal
│   └── styles.css      ← Estilos
├── pubspec.yaml
└── pubspec.lock
```

### `web/index.html` mínimo

```html
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>Mi app Dart</title>
  <link rel="stylesheet" href="styles.css">
  <script defer src="main.dart.js"></script>
</head>
<body>
  <h1 id="titulo">Hola</h1>
  <section id="output"></section>
</body>
</html>
```

El atributo `defer` en el `<script>` es importante: garantiza que el HTML esté cargado antes de ejecutar el código Dart.

---

## 3. Importar la librería

```dart
import 'package:web/web.dart' as web;
```

Se recomienda usar el alias `web` para evitar conflictos de nombres con otras partes del código.

---

## 4. El objeto `document`

El objeto `document` representa la página HTML completa y es el punto de entrada para acceder al DOM.

```dart
import 'package:web/web.dart' as web;

void main() {
  // El título de la página
  print(web.document.title);

  // La URL actual
  print(web.window.location.href);
}
```

---

## 5. Seleccionar elementos del DOM

### Seleccionar un solo elemento

```dart
// Por ID (devuelve Element? — puede ser null)
final elemento = web.document.getElementById('titulo');

// Por selector CSS (más flexible)
final h1 = web.document.querySelector('h1');
final boton = web.document.querySelector('#miBoton');
final primero = web.document.querySelector('.mi-clase');
```

### Seleccionar varios elementos

```dart
// Devuelve una NodeList con todos los que coincidan
final items = web.document.querySelectorAll('li');

for (int i = 0; i < items.length; i++) {
  print(items.item(i)?.textContent);
}
```

### Castear al tipo concreto

Cuando usas `querySelector`, el resultado es de tipo `Element?`. Para acceder a propiedades específicas, debes hacer un cast:

```dart
final div = web.document.querySelector('#output') as web.HTMLDivElement;
final input = web.document.querySelector('#nombre') as web.HTMLInputElement;
final boton = web.document.querySelector('#btn') as web.HTMLButtonElement;
```

---

## 6. Crear y añadir elementos

### Crear un nuevo elemento

```dart
final parrafo = web.document.createElement('p') as web.HTMLParagraphElement;
parrafo.textContent = 'Texto del párrafo';
```

### Añadir al DOM

```dart
final contenedor = web.document.querySelector('#output') as web.HTMLDivElement;

// Añadir al final
contenedor.appendChild(parrafo);

// Insertar antes de otro elemento
final referencia = contenedor.firstChild;
contenedor.insertBefore(parrafo, referencia);
```

### Eliminar un elemento

```dart
parrafo.remove();

// O desde el padre
contenedor.removeChild(parrafo);
```

### Limpiar el contenido de un contenedor

```dart
contenedor.innerHTML = '';
```

---

## 7. Leer y modificar contenido

### Texto plano

```dart
// Leer
final texto = elemento.textContent;

// Escribir
elemento.textContent = 'Nuevo texto';
```

### HTML interno

```dart
// Leer HTML dentro del elemento
final html = contenedor.innerHTML;

// Escribir HTML (úsalo solo con contenido de confianza)
contenedor.innerHTML = '<strong>Texto en negrita</strong>';
```

> **Advertencia de seguridad:** No uses `innerHTML` con datos introducidos por el usuario. Puede provocar ataques XSS (Cross-Site Scripting). Usa siempre `textContent` para mostrar datos de usuario.

---

## 8. Modificar estilos y clases CSS

### Estilos en línea

```dart
final caja = web.document.querySelector('#caja') as web.HTMLDivElement;

// Cambiar color de fondo
caja.style.backgroundColor = 'lightblue';

// Cambiar tamaño de fuente
caja.style.fontSize = '20px';

// Cambiar visibilidad
caja.style.display = 'none';    // ocultar
caja.style.display = 'block';   // mostrar
```

### Clases CSS

```dart
// Añadir una clase
caja.classList.add('activo');

// Eliminar una clase
caja.classList.remove('activo');

// Alternar (si la tiene la quita, si no la tiene la añade)
caja.classList.toggle('activo');

// Comprobar si tiene una clase
final tieneClase = caja.classList.contains('activo');
print(tieneClase); // true o false
```

---

## 9. Atributos HTML

### Leer atributos

```dart
final enlace = web.document.querySelector('a') as web.HTMLAnchorElement;

// Forma directa para atributos conocidos
print(enlace.href);

// Forma genérica para cualquier atributo
final valor = enlace.getAttribute('data-id');
```

### Escribir atributos

```dart
enlace.href = 'https://dart.dev';
enlace.setAttribute('data-id', '42');
```

### Eliminar atributos

```dart
enlace.removeAttribute('data-id');
```

---

## 10. Eventos del usuario

### Escuchar un clic

```dart
final boton = web.document.querySelector('#btn') as web.HTMLButtonElement;

boton.onClick.listen((web.MouseEvent evento) {
  print('Botón pulsado');
});
```

### Eventos de teclado

```dart
final input = web.document.querySelector('#nombre') as web.HTMLInputElement;

input.onKeyUp.listen((web.KeyboardEvent evento) {
  print('Tecla: ${evento.key}');
  print('Valor actual: ${input.value}');
});
```

### Evento `change` en un select

```dart
final selector = web.document.querySelector('#opciones') as web.HTMLSelectElement;

selector.onChange.listen((_) {
  print('Seleccionado: ${selector.value}');
});
```

### Evento `submit` de un formulario

```dart
final formulario = web.document.querySelector('#miFormulario') as web.HTMLFormElement;

formulario.onSubmit.listen((web.Event evento) {
  evento.preventDefault(); // Evita que recargue la página
  print('Formulario enviado');
});
```

### Referencia de eventos comunes

| Evento       | Stream en Dart          | Descripción                         |
|--------------|-------------------------|-------------------------------------|
| click        | `.onClick`              | Clic del ratón                      |
| keyup        | `.onKeyUp`              | Tecla soltada                       |
| keydown      | `.onKeyDown`            | Tecla pulsada                       |
| change       | `.onChange`             | Cambio de valor                     |
| input        | `.onInput`              | Escritura en tiempo real            |
| submit       | `.onSubmit`             | Envío de formulario                 |
| mouseover    | `.onMouseOver`          | Ratón encima del elemento           |
| mouseout     | `.onMouseOut`           | Ratón sale del elemento             |
| focus        | `.onFocus`              | Elemento recibe el foco             |
| blur         | `.onBlur`               | Elemento pierde el foco             |
| dblclick     | `.onDoubleClick`        | Doble clic                          |

---

## 11. Trabajar con formularios e inputs

### Leer el valor de un input de texto

```dart
final campo = web.document.querySelector('#nombre') as web.HTMLInputElement;
final valor = campo.value;
print(valor);
```

### Limpiar un campo

```dart
campo.value = '';
```

### Checkbox

```dart
final check = web.document.querySelector('#acepto') as web.HTMLInputElement;

// Leer estado
print(check.checked); // true o false

// Cambiar estado
check.checked = true;
```

### Select (lista desplegable)

```dart
final select = web.document.querySelector('#ciudad') as web.HTMLSelectElement;

// Leer valor seleccionado
print(select.value);

// Leer índice seleccionado
print(select.selectedIndex);
```

### Área de texto

```dart
final area = web.document.querySelector('#descripcion') as web.HTMLTextAreaElement;
print(area.value);
area.value = 'Nuevo contenido';
```

---

## 12. Manipular listas y tablas

### Añadir elementos a una lista `<ul>`

```dart
final lista = web.document.querySelector('#miLista') as web.HTMLUListElement;

final item = web.document.createElement('li') as web.HTMLLIElement;
item.textContent = 'Nuevo elemento';
lista.appendChild(item);
```

### Generar una lista desde un array Dart

```dart
final frutas = ['Manzana', 'Naranja', 'Plátano'];
final lista = web.document.querySelector('#lista') as web.HTMLUListElement;

lista.innerHTML = '';

for (final fruta in frutas) {
  final li = web.document.createElement('li') as web.HTMLLIElement;
  li.textContent = fruta;
  lista.appendChild(li);
}
```

### Generar filas en una tabla

```dart
final tabla = web.document.querySelector('#miTabla') as web.HTMLTableElement;
final cuerpo = tabla.tBodies.item(0) as web.HTMLTableSectionElement;

final fila = cuerpo.insertRow();
final celda1 = fila.insertCell(0);
final celda2 = fila.insertCell(1);

celda1.textContent = 'Juan';
celda2.textContent = '25';
```

---

## 13. Timers y temporizadores

La librería `dart:async` proporciona temporizadores que funcionan bien con el DOM.

### Ejecutar código una sola vez tras un retraso

```dart
import 'dart:async';
import 'package:web/web.dart' as web;

void main() {
  Timer(Duration(seconds: 2), () {
    web.document.querySelector('#mensaje')!.textContent = 'Han pasado 2 segundos';
  });
}
```

### Ejecutar código de forma repetida

```dart
Timer.periodic(Duration(seconds: 1), (timer) {
  final ahora = DateTime.now();
  web.document.querySelector('#reloj')!.textContent =
      '${ahora.hour}:${ahora.minute.toString().padLeft(2, '0')}:${ahora.second.toString().padLeft(2, '0')}';
});
```

### Cancelar un temporizador periódico

```dart
late Timer reloj;

reloj = Timer.periodic(Duration(seconds: 1), (timer) {
  // ... actualizar reloj
});

// Para detenerlo más adelante
reloj.cancel();
```

---

## 14. Peticiones HTTP con `fetch`

Para hacer peticiones a APIs externas o locales, usa `web.window.fetch`.

### Petición GET básica

```dart
import 'dart:js_interop';
import 'package:web/web.dart' as web;

void main() async {
  final respuesta = await web.window.fetch('https://api.example.com/datos'.toJS).toDart;
  final json = await respuesta.text().toDart;
  print(json);
}
```

### Petición con cabeceras personalizadas

```dart
final opciones = web.RequestInit(
  method: 'GET',
);
final respuesta = await web.window
    .fetch('https://api.example.com/usuarios'.toJS, opciones)
    .toDart;
```

> Para proyectos más complejos se recomienda usar el paquete `package:http`, que es más sencillo de usar en Dart.

---

## 15. LocalStorage y SessionStorage

Permiten guardar datos en el navegador del usuario.

### LocalStorage (persiste después de cerrar el navegador)

```dart
// Guardar un valor
web.window.localStorage.setItem('usuario', 'Julian');

// Leer un valor
final nombre = web.window.localStorage.getItem('usuario');
print(nombre); // Julian

// Eliminar un valor
web.window.localStorage.removeItem('usuario');

// Limpiar todo
web.window.localStorage.clear();
```

### SessionStorage (solo dura mientras la pestaña esté abierta)

```dart
web.window.sessionStorage.setItem('token', 'abc123');
final token = web.window.sessionStorage.getItem('token');
```

---

## 16. Tipos de elementos más usados

Al usar `querySelector`, el resultado debe castearse al tipo concreto para acceder a sus propiedades específicas.

| Etiqueta HTML         | Tipo en `package:web`         |
|-----------------------|-------------------------------|
| `<div>`               | `HTMLDivElement`              |
| `<span>`              | `HTMLSpanElement`             |
| `<p>`                 | `HTMLParagraphElement`        |
| `<h1>` – `<h6>`       | `HTMLHeadingElement`          |
| `<button>`            | `HTMLButtonElement`           |
| `<input>`             | `HTMLInputElement`            |
| `<textarea>`          | `HTMLTextAreaElement`         |
| `<select>`            | `HTMLSelectElement`           |
| `<form>`              | `HTMLFormElement`             |
| `<a>`                 | `HTMLAnchorElement`           |
| `<img>`               | `HTMLImageElement`            |
| `<ul>`                | `HTMLUListElement`            |
| `<ol>`                | `HTMLOListElement`            |
| `<li>`                | `HTMLLIElement`               |
| `<table>`             | `HTMLTableElement`            |
| `<tr>`                | `HTMLTableRowElement`         |
| `<td>` / `<th>`       | `HTMLTableCellElement`        |
| `<canvas>`            | `HTMLCanvasElement`           |

---

## 17. Diferencias con `dart:html`

| Concepto                  | `dart:html` (antiguo)                  | `package:web` (nuevo)                        |
|---------------------------|----------------------------------------|----------------------------------------------|
| Importar                  | `import 'dart:html'`                   | `import 'package:web/web.dart' as web`       |
| Seleccionar elemento      | `querySelector('#id')`                 | `web.document.querySelector('#id')`          |
| Texto de un elemento      | `elemento.text = 'Hola'`               | `elemento.textContent = 'Hola'`              |
| Escuchar eventos          | `element.onClick.listen(...)`          | `element.onClick.listen(...)`                |
| Crear elementos           | `DivElement()` o `createElement('div')`| `web.document.createElement('div') as web.HTMLDivElement` |
| Fetch / peticiones HTTP   | `HttpRequest.getString(...)`           | `web.window.fetch(...)`                      |

---

## 18. Ejemplo completo

El siguiente ejemplo muestra una pequeña aplicación que permite añadir y eliminar elementos de una lista, usando solo `package:web`.

### `web/index.html`

```html
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>Lista de tareas</title>
  <link rel="stylesheet" href="styles.css">
  <script defer src="main.dart.js"></script>
</head>
<body>
  <h1>Lista de tareas</h1>

  <input id="nuevaTarea" type="text" placeholder="Escribe una tarea">
  <button id="btnAnadir">Añadir</button>

  <ul id="listaTareas"></ul>
</body>
</html>
```

### `web/main.dart`

```dart
import 'package:web/web.dart' as web;

void main() {
  final input = web.document.querySelector('#nuevaTarea') as web.HTMLInputElement;
  final boton = web.document.querySelector('#btnAnadir') as web.HTMLButtonElement;
  final lista = web.document.querySelector('#listaTareas') as web.HTMLUListElement;

  boton.onClick.listen((_) {
    final texto = input.value.trim();

    if (texto.isEmpty) return;

    // Crear el elemento de lista
    final li = web.document.createElement('li') as web.HTMLLIElement;
    li.textContent = texto;

    // Crear botón de borrar
    final btnBorrar = web.document.createElement('button') as web.HTMLButtonElement;
    btnBorrar.textContent = ' X';
    btnBorrar.onClick.listen((_) => li.remove());

    li.appendChild(btnBorrar);
    lista.appendChild(li);

    // Limpiar el input
    input.value = '';
    input.focus();
  });

  // También permitir añadir con la tecla Enter
  input.onKeyUp.listen((web.KeyboardEvent e) {
    if (e.key == 'Enter') boton.click();
  });
}
```

Con este ejemplo prácticas: selección de elementos, creación de nodos, gestión de eventos, interacción con inputs y eliminación dinámica de elementos.

---

## Resumen rápido de métodos más usados

| Tarea                              | Código                                                           |
|------------------------------------|------------------------------------------------------------------|
| Seleccionar por ID                 | `web.document.querySelector('#id')`                            |
| Seleccionar por clase              | `web.document.querySelector('.clase')`                         |
| Seleccionar todos                  | `web.document.querySelectorAll('li')`                          |
| Crear elemento                     | `web.document.createElement('div')`                            |
| Añadir al final                    | `padre.appendChild(hijo)`                                       |
| Eliminar elemento                  | `elemento.remove()`                                             |
| Cambiar texto                      | `elemento.textContent = 'texto'`                               |
| Cambiar HTML                       | `elemento.innerHTML = '<b>texto</b>'`                          |
| Cambiar estilo                     | `elemento.style.color = 'red'`                                 |
| Añadir clase CSS                   | `elemento.classList.add('activo')`                             |
| Escuchar clic                      | `elemento.onClick.listen((_) { ... })`                         |
| Leer valor de input                | `(input as HTMLInputElement).value`                            |
| Guardar en LocalStorage            | `web.window.localStorage.setItem('k', 'v')`                   |
| Leer de LocalStorage               | `web.window.localStorage.getItem('k')`                        |
