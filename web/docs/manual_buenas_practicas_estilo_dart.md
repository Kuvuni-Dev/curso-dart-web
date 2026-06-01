# Manual: Buenas Prácticas y Estilo en Dart

Autor: Julián / Kuvuni 
Versión: 1.0  
Fecha: 12 de julio de 2025

## Índice

- [Prólogo](#prologo)
  - [Introducción](#introduccion)
  - [Objetivos del manual](#objetivos-del-manual)
  - [Cómo usar este documento](#como-usar-este-documento)
- [Parte I: Fundamentos de estilo](#parte-i-fundamentos-de-estilo)
  - [Por que importa el estilo](#por-que-importa-el-estilo)
  - [Nombres claros y consistentes](#nombres-claros-y-consistentes)
  - [Estructura de archivos y carpetas](#estructura-de-archivos-y-carpetas)
  - [Formato y legibilidad](#formato-y-legibilidad)
- [Parte II: Buenas prácticas de código Dart](#parte-ii-buenas-practicas-de-codigo-dart)
  - [Variables, constantes e inmutabilidad](#variables-constantes-e-inmutabilidad)
  - [Funciones pequenas y expresivas](#funciones-pequenas-y-expresivas)
  - [Clases cohesionadas](#clases-cohesionadas)
  - [Uso responsable de null safety](#uso-responsable-de-null-safety)
  - [Manejo de errores y excepciones](#manejo-de-errores-y-excepciones)
- [Parte III: Calidad y mantenimiento](#parte-iii-calidad-y-mantenimiento)
  - [Comentarios útiles y documentación](#comentarios-utiles-y-documentacion)
  - [Testing como parte del estilo](#testing-como-parte-del-estilo)
  - [Code review efectivo](#code-review-efectivo)
  - [Refactorizacion continua](#refactorizacion-continua)
- [Parte IV: Checklist y ejemplos](#parte-iv-checklist-y-ejemplos)
  - [Checklist rápido antes de entregar](#checklist-rapido-antes-de-entregar)
  - [Ejemplo de código mejorable](#ejemplo-de-codigo-mejorable)
  - [Ejemplo de código mejorado](#ejemplo-de-codigo-mejorado)
  - [Ejercicios guiados](#ejercicios-guiados)
- [Cierre](#cierre)
  - [Resumen final](#resumen-final)
  - [Recursos recomendados](#recursos-recomendados)
  - [Licencia y uso](#licencia-y-uso)

<a id="prologo"></a>
## Prólogo

Escribir código que funcione es importante, pero escribir código claro, mantenible y profesional es clave para crecer como desarrollador.

Este manual recoge pautas prácticas para que los alumnos construyan habitos de calidad desde el inicio.

<a id="introduccion"></a>
### Introducción

Las buenas prácticas no son reglas rigidas: son acuerdos tecnicos que mejoran colaboracion, reducen errores y facilitan evolucion del proyecto.

En un curso, aplicar estilo consistente acelera el aprendizaje porque todos leen código con la misma estructura mental.

<a id="objetivos-del-manual"></a>
### Objetivos del manual

1. Entender por que el estilo de código impacta en la calidad.
2. Aplicar convenciones de nombres y estructura en Dart.
3. Escribir funciones y clases más simples de mantener.
4. Mejorar robustez con null safety, excepciones y testing.
5. Usar checklists para revisar código antes de entregar.

<a id="como-usar-este-documento"></a>
### Cómo usar este documento

1. Lee cada bloque y aplica una mejora inmediata en tus ejercicios.
2. Usa el checklist de la Parte IV antes de cada entrega.
3. Repite el ciclo: codificar, revisar, refactorizar y probar.

<a id="parte-i-fundamentos-de-estilo"></a>
## Parte I: Fundamentos de estilo

<a id="por-que-importa-el-estilo"></a>
### Por que importa el estilo

Un buen estilo:

- Reduce tiempo de lectura.
- Facilita detectar errores.
- Mejora trabajo en equipo.
- Disminuye deuda tecnica.

<a id="nombres-claros-y-consistentes"></a>
### Nombres claros y consistentes

Principios básicos:

- Usa nombres que expresen intencion: `totalCompra` mejor que `x`.
- Clases en PascalCase: `PedidoService`.
- Variables y funciones en lowerCamelCase: `calcularTotal()`.
- Constantes en lowerCamelCase o según convencion del equipo.

Evita abreviaturas ambiguas si no aportan claridad.

<a id="estructura-de-archivos-y-carpetas"></a>
### Estructura de archivos y carpetas

Organiza por responsabilidad:

- `models/` para entidades.
- `services/` para lógica de negocio o acceso a APIs.
- `utils/` para utilidades transversales.
- `widgets/` o `components/` si trabajas interfaz.

Mantener estructura estable ayuda a encontrar código más rápido.

<a id="formato-y-legibilidad"></a>
### Formato y legibilidad

Recomendaciones:

1. Lineas cortas y bloques visualmente limpios.
2. Sangria consistente.
3. Espacios en expresiones complejas.
4. Evitar funciones de 100+ lineas.

Usa herramientas automaticas de formato para mantener consistencia.

<a id="parte-ii-buenas-practicas-de-codigo-dart"></a>
## Parte II: Buenas prácticas de código Dart

<a id="variables-constantes-e-inmutabilidad"></a>
### Variables, constantes e inmutabilidad

Prioriza inmutabilidad cuando sea posible:

- `final` cuando el valor se asigna una sola vez.
- `const` para valores constantes en tiempo de compilacion.
- Evita variables globales mutables sin necesidad.

Ejemplo:

```dart
final tasaIva = 0.21;
const pais = 'ES';
```

<a id="funciones-pequenas-y-expresivas"></a>
### Funciones pequenas y expresivas

Una función ideal:

- Hace una sola cosa.
- Tiene nombre claro.
- Tiene pocos parametros.
- Devuelve un resultado predecible.

```dart
double calcularPrecioConIva(double base, double iva) {
  return base + (base * iva);
}
```

<a id="clases-cohesionadas"></a>
### Clases cohesionadas

Cada clase debe tener una responsabilidad principal.

Si una clase valida formularios, consume APIs y genera reportes, probablemente necesita dividirse.

<a id="uso-responsable-de-null-safety"></a>
### Uso responsable de null safety

Buenas prácticas:

1. Evita `!` salvo cuando estes totalmente seguro.
2. Usa tipos no nulos por defecto.
3. Define validaciones de entrada claras.
4. Aprovecha `?`, `??` y `??=` con criterio.

<a id="manejo-de-errores-y-excepciones"></a>
### Manejo de errores y excepciones

- Lanza excepciones con mensajes útiles.
- Captura errores donde puedas actuar.
- No silencies errores con bloques vacios.

```dart
try {
  final resultado = int.parse('42');
  print(resultado);
} catch (e) {
  print('No se pudo convertir el valor: $e');
}
```

<a id="parte-iii-calidad-y-mantenimiento"></a>
## Parte III: Calidad y mantenimiento

<a id="comentarios-utiles-y-documentacion"></a>
### Comentarios útiles y documentación

Comenta el por que, no el que.

Malo:

```dart
// Suma a y b
final total = a + b;
```

Mejor:

```dart
// Se aplica descuento sobre el subtotal antes de impuestos por regla de negocio.
final total = subtotal - descuento;
```

<a id="testing-como-parte-del-estilo"></a>
### Testing como parte del estilo

El código limpio tambien se valida.

- Prueba casos normales.
- Prueba casos limite.
- Prueba errores esperados.

Al menos una prueba por función critica mejora fiabilidad.

<a id="code-review-efectivo"></a>
### Code review efectivo

En una revision de código:

1. Busca claridad, no solo funcionamiento.
2. Revisa nombres, estructura y casos borde.
3. Pide cambios concretos y respetuosos.
4. Explica el motivo técnico de cada sugerencia.

<a id="refactorizacion-continua"></a>
### Refactorizacion continua

Refactorizar es mejorar diseño sin cambiar comportamiento observable.

Haz pequenas mejoras frecuentes en lugar de esperar una gran reescritura.

<a id="parte-iv-checklist-y-ejemplos"></a>
## Parte IV: Checklist y ejemplos

<a id="checklist-rapido-antes-de-entregar"></a>
### Checklist rápido antes de entregar

- Nombres claros en variables, funciones y clases.
- Funciones cortas y con responsabilidad unica.
- Sin duplicacion obvia de código.
- Manejo básico de errores.
- Formato consistente.
- Al menos pruebas basicas en partes criticas.

<a id="ejemplo-de-codigo-mejorable"></a>
### Ejemplo de código mejorable

```dart
double c(double a, double b, bool x) {
  if (x) {
    return a + b + (a + b) * 0.21;
  }
  return a + b;
}
```

Problemas:

- Nombre de función poco expresivo.
- Parametros ambiguos.
- Duplicacion de calculo.

<a id="ejemplo-de-codigo-mejorado"></a>
### Ejemplo de código mejorado

```dart
double calcularTotal(double subtotal, double iva, bool aplicarIva) {
  if (!aplicarIva) return subtotal;
  return subtotal + (subtotal * iva);
}
```

Mejoras:

- Nombre claro.
- Parametros con significado.
- Lógica más facil de leer.

<a id="ejercicios-guiados"></a>
### Ejercicios guiados

1. Renombra variables ambiguas en uno de tus ejercicios previos.
2. Divide una función larga en 2 o 3 funciones pequenas.
3. Agrega manejo de errores donde antes no existia.
4. Crea una mini checklist personal para tus entregas.

<a id="cierre"></a>
## Cierre

Aplicar buenas prácticas desde el inicio acelera el progreso técnico del alumno y mejora su capacidad para trabajar en equipo.

El objetivo no es escribir código perfecto, sino código cada vez más claro, robusto y mantenible.

<a id="resumen-final"></a>
### Resumen final

- Estilo consistente mejora comunicacion tecnica.
- Código simple es más facil de mantener.
- Testing y refactorizacion son parte del trabajo diario.
- Un buen checklist evita errores repetitivos.

<a id="recursos-recomendados"></a>
### Recursos recomendados

- Effective Dart: https://dart.dev/effective-dart
- Dart lints: https://dart.dev/tools/linter-rules
- Dart language tour: https://dart.dev/language
- Refactoring Guru: https://refactoring.guru

<a id="licencia-y-uso"></a>
### Licencia y uso

Este material esta orientado a formacion academica y puede reutilizarse citando la fuente y manteniendo su objetivo educativo.
