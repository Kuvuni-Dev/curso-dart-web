# Manual: Errores Frecuentes en Dart y Como Solucionarlos

Autor: Julián / Kuvuni  
Versión: 1.0  
Fecha: 25 de mayo de 2025

## Índice

- [Prólogo](#prologo)
  - [Introducción](#introduccion)
  - [Objetivos del manual](#objetivos-del-manual)
  - [Como trabajar este manual](#como-trabajar-este-manual)
- [Parte I: Errores de sintaxis y tipado](#parte-i-errores-de-sintaxis-y-tipado)
  - [Error: falta de punto y coma](#error-falta-de-punto-y-coma)
  - [Error: tipos incompatibles](#error-tipos-incompatibles)
  - [Error: variable no inicializada](#error-variable-no-inicializada)
  - [Error: uso incorrecto de final y const](#error-uso-incorrecto-de-final-y-const)
- [Parte II: Errores con null safety](#parte-ii-errores-con-null-safety)
  - [Error: null check operator used on a null value](#error-null-check-operator-used-on-a-null-value)
  - [Error: asignar null a tipo no anulable](#error-asignar-null-a-tipo-no-anulable)
  - [Error: late initialization error](#error-late-initialization-error)
- [Parte III: Errores de colecciones y control de flujo](#parte-iii-errores-de-colecciones-y-control-de-flujo)
  - [Error: range error en listas](#error-range-error-en-listas)
  - [Error: no such method por dato null](#error-no-such-method-por-dato-null)
  - [Error: forEach con async](#error-foreach-con-async)
  - [Error: comparaciones mal planteadas](#error-comparaciones-mal-planteadas)
- [Parte IV: Errores en funciones y POO](#parte-iv-errores-en-funciones-y-poo)
  - [Error: parametros obligatorios omitidos](#error-parametros-obligatorios-omitidos)
  - [Error: confusion entre parametros posicionales y nombrados](#error-confusion-entre-parametros-posicionales-y-nombrados)
  - [Error: override mal definido](#error-override-mal-definido)
  - [Error: acceso a miembros privados](#error-acceso-a-miembros-privados)
- [Parte V: Depuración y prevención](#parte-v-depuracion-y-prevencion)
  - [Checklist de diagnostico rápido](#checklist-de-diagnostico-rapido)
  - [Estrategia de depuración paso a paso](#estrategia-de-depuracion-paso-a-paso)
  - [Buenas prácticas para evitar errores](#buenas-practicas-para-evitar-errores)
  - [Ejercicios propuestos](#ejercicios-propuestos)
- [Cierre](#cierre)
  - [Resumen final](#resumen-final)
  - [Recursos recomendados](#recursos-recomendados)
  - [Licencia y uso](#licencia-y-uso)

<a id="prologo"></a>
## Prólogo

Cometer errores es parte natural del aprendizaje en programación.

Este manual esta diseñado para que el alumno identifique los fallos más comunes en Dart y aprenda a resolverlos con método.

<a id="introduccion"></a>
### Introducción

Muchos bloqueos al programar no se deben a conceptos avanzados, sino a errores pequenos y repetitivos: tipos, null safety, indices fuera de rango o parametros mal definidos.

Con ejemplos cortos y practicos, este documento convierte esos tropiezos en aprendizaje reutilizable.

<a id="objetivos-del-manual"></a>
### Objetivos del manual

1. Reconocer errores frecuentes en Dart en contexto real.
2. Entender por que ocurren esos errores.
3. Aplicar soluciones claras y seguras.
4. Desarrollar una rutina de depuración efectiva.
5. Reducir errores repetitivos en ejercicios y proyectos.

<a id="como-trabajar-este-manual"></a>
### Como trabajar este manual

1. Lee cada error y su causa.
2. Ejecuta el ejemplo en tu entorno.
3. Corrige el código con la propuesta.
4. Repite con variantes para consolidar.

<a id="parte-i-errores-de-sintaxis-y-tipado"></a>
## Parte I: Errores de sintaxis y tipado

<a id="error-falta-de-punto-y-coma"></a>
### Error: falta de punto y coma

Situacion comun:

```dart
void main() {
  print('Hola')
}
```

Problema:

Falta `;` al final de la instruccion.

Solucion:

```dart
void main() {
  print('Hola');
}
```

<a id="error-tipos-incompatibles"></a>
### Error: tipos incompatibles

Situacion comun:

```dart
int edad = '25';
```

Problema:

Se intenta asignar un `String` a una variable `int`.

Solucion:

```dart
int edad = int.parse('25');
```

<a id="error-variable-no-inicializada"></a>
### Error: variable no inicializada

Situacion comun:

```dart
String nombre;
print(nombre);
```

Problema:

En null safety, una variable no anulable debe inicializarse.

Solucion:

```dart
String nombre = 'Sin nombre';
print(nombre);
```

<a id="error-uso-incorrecto-de-final-y-const"></a>
### Error: uso incorrecto de final y const

Situacion comun:

```dart
const fecha = DateTime.now();
```

Problema:

`DateTime.now()` no es constante en tiempo de compilacion.

Solucion:

```dart
final fecha = DateTime.now();
```

<a id="parte-ii-errores-con-null-safety"></a>
## Parte II: Errores con null safety

<a id="error-null-check-operator-used-on-a-null-value"></a>
### Error: null check operator used on a null value

Situacion comun:

```dart
String? email;
print(email!.length);
```

Problema:

Se fuerza `!` sobre un valor que realmente es `null`.

Solucion:

```dart
String? email;
print(email?.length ?? 0);
```

<a id="error-asignar-null-a-tipo-no-anulable"></a>
### Error: asignar null a tipo no anulable

Situacion comun:

```dart
int cantidad = null;
```

Problema:

`int` no admite `null` sin `?`.

Solucion:

```dart
int? cantidad = null;
```

<a id="error-late-initialization-error"></a>
### Error: late initialization error

Situacion comun:

```dart
late String token;
print(token);
```

Problema:

Se usa una variable `late` antes de asignarle valor.

Solucion:

```dart
late String token;
token = 'abc123';
print(token);
```

<a id="parte-iii-errores-de-colecciones-y-control-de-flujo"></a>
## Parte III: Errores de colecciones y control de flujo

<a id="error-range-error-en-listas"></a>
### Error: range error en listas

Situacion comun:

```dart
final numeros = [10, 20, 30];
print(numeros[3]);
```

Problema:

Índice fuera de rango (últimos indices válidos: 0, 1, 2).

Solucion:

```dart
final numeros = [10, 20, 30];
if (3 < numeros.length) {
  print(numeros[3]);
}
```

<a id="error-no-such-method-por-dato-null"></a>
### Error: no such method por dato null

Situacion comun:

```dart
String? ciudad;
print(ciudad.toUpperCase());
```

Problema:

Se llama un método sobre una referencia potencialmente nula.

Solucion:

```dart
String? ciudad;
print(ciudad?.toUpperCase() ?? 'SIN CIUDAD');
```

<a id="error-foreach-con-async"></a>
### Error: forEach con async

Situacion comun:

```dart
final items = [1, 2, 3];
items.forEach((item) async {
  await Future.delayed(const Duration(milliseconds: 100));
  print(item);
});
```

Problema:

`forEach` no espera correctamente operaciones async.

Solucion:

```dart
final items = [1, 2, 3];
for (final item in items) {
  await Future.delayed(const Duration(milliseconds: 100));
  print(item);
}
```

<a id="error-comparaciones-mal-planteadas"></a>
### Error: comparaciones mal planteadas

Situacion comun:

```dart
int edad = 18;
if (edad > 18) {
  print('Mayor de edad');
}
```

Problema:

La condición excluye exactamente el valor 18.

Solucion:

```dart
int edad = 18;
if (edad >= 18) {
  print('Mayor de edad');
}
```

<a id="parte-iv-errores-en-funciones-y-poo"></a>
## Parte IV: Errores en funciones y POO

<a id="error-parametros-obligatorios-omitidos"></a>
### Error: parametros obligatorios omitidos

Situacion comun:

```dart
String saludar(String nombre) => 'Hola, $nombre';

void main() {
  print(saludar());
}
```

Problema:

La función requiere un argumento obligatorio.

Solucion:

```dart
String saludar(String nombre) => 'Hola, $nombre';

void main() {
  print(saludar('Lucia'));
}
```

<a id="error-confusion-entre-parametros-posicionales-y-nombrados"></a>
### Error: confusion entre parametros posicionales y nombrados

Situacion comun:

```dart
void crearUsuario({required String nombre, required int edad}) {
  print('$nombre - $edad');
}

void main() {
  crearUsuario('Ana', 20);
}
```

Problema:

La función espera parametros nombrados, no posicionales.

Solucion:

```dart
void crearUsuario({required String nombre, required int edad}) {
  print('$nombre - $edad');
}

void main() {
  crearUsuario(nombre: 'Ana', edad: 20);
}
```

<a id="error-override-mal-definido"></a>
### Error: override mal definido

Situacion comun:

```dart
class Animal {
  void hablar() {
    print('Sonido');
  }
}

class Perro extends Animal {
  void habla() {
    print('Guau');
  }
}
```

Problema:

No se sobreescribe el método correcto (`hablar`).

Solucion:

```dart
class Animal {
  void hablar() {
    print('Sonido');
  }
}

class Perro extends Animal {
  @override
  void hablar() {
    print('Guau');
  }
}
```

<a id="error-acceso-a-miembros-privados"></a>
### Error: acceso a miembros privados

Situacion comun:

Se intenta acceder desde otro archivo a un miembro que empieza por `_`.

Problema:

En Dart, el guion bajo define privacidad a nivel de librería.

Solucion:

Exponer un método público o mover la lógica al mismo archivo/librería según diseño.

<a id="parte-v-depuracion-y-prevencion"></a>
## Parte V: Depuración y prevención

<a id="checklist-de-diagnostico-rapido"></a>
### Checklist de diagnostico rápido

- Lee el mensaje exacto de error.
- Identifica archivo y linea.
- Reproduce el fallo con el caso más simple posible.
- Verifica tipos y null safety.
- Reejecuta tras una sola correccion cada vez.

<a id="estrategia-de-depuracion-paso-a-paso"></a>
### Estrategia de depuración paso a paso

1. Aisla el bloque donde falla.
2. Inserta prints o usa el depurador.
3. Comprueba entradas y salidas de funciones.
4. Valida condiciones y casos borde.
5. Refactoriza si la complejidad impide leer con claridad.

<a id="buenas-practicas-para-evitar-errores"></a>
### Buenas prácticas para evitar errores

- Usa nombres claros y funciones pequenas.
- Activa lints y respeta advertencias.
- Escribe pruebas para casos criticos.
- Revisa código antes de ejecutar.
- Haz commits pequenos y frecuentes.

<a id="ejercicios-propuestos"></a>
### Ejercicios propuestos

1. Corrige 5 ejemplos con errores de tipos y null safety.
2. Reescribe un bloque con `forEach async` usando `for-in`.
3. Crea una clase base y una derivada corrigiendo un mal override.
4. Diseña una lista de 10 errores comunes que hayas cometido y su solucion.

<a id="cierre"></a>
## Cierre

La diferencia entre un programador principiante y uno en crecimiento no es no cometer errores, sino aprender a diagnosticarlos rápido y corregirlos con criterio.

Este manual puede usarse como referencia continua durante todo el curso.

<a id="resumen-final"></a>
### Resumen final

- Los errores más frecuentes tienen patrones repetibles.
- Null safety y tipado ayudan, pero exigen disciplina.
- Una buena estrategia de depuración ahorra mucho tiempo.
- Practicar con errores reales acelera el aprendizaje.

<a id="recursos-recomendados"></a>
### Recursos recomendados

- Documentación oficial Dart: https://dart.dev
- Effective Dart: https://dart.dev/effective-dart
- Linter rules: https://dart.dev/tools/linter-rules
- DartPad para pruebas rápidas: https://dartpad.dev

<a id="licencia-y-uso"></a>
### Licencia y uso

Este material puede utilizarse en contextos formativos, citando la fuente y manteniendo su enfoque educativo.
