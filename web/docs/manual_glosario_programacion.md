# Manual: Glosario Técnico Básico de Programación

Autor: Julián / Kuvuni  
Versión: 1.0  
Fecha: 1 de junio de 2026

## Índice

- [Prólogo](#prologo)
  - [Introducción al glosario](#introduccion-al-glosario)
  - [Cómo usar este documento](#como-usar-este-documento)
- [Parte I: Conceptos fundamentales](#parte-i-conceptos-fundamentales)
  - [Algoritmo](#algoritmo)
  - [Aplicación](#aplicacion)
  - [Argumento](#argumento)
  - [Bug](#bug)
  - [Compilador](#compilador)
  - [Condicional](#condicional)
  - [Constante](#constante)
  - [Depuración](#depuracion)
  - [Estructura de datos](#estructura-de-datos)
  - [Framework](#framework)
- [Parte II: Programación y código](#parte-ii-programacion-y-codigo)
  - [Función](#funcion)
  - [Git](#git)
  - [GitHub](#github)
  - [IDE](#ide)
  - [Iteración](#iteracion)
  - [Librería](#libreria)
  - [Lenguaje de programación](#lenguaje-de-programacion)
  - [Método](#metodo)
  - [Null Safety](#null-safety)
  - [Objeto](#objeto)
- [Parte III: Calidad y despliegue](#parte-iii-calidad-y-despliegue)
  - [Pseudocódigo](#pseudocodigo)
  - [Repositorio](#repositorio)
  - [Scope](#scope)
  - [Sintaxis](#sintaxis)
  - [Testing](#testing)
  - [Tipado](#tipado)
  - [Variable](#variable)
  - [Versionado](#versionado)
- [Parte IV: Anexos para estudiantes](#parte-iv-anexos-para-estudiantes)
  - [Preguntas rápidas de autoevaluación](#preguntas-rapidas-de-autoevaluacion)
  - [Mini actividades en clase](#mini-actividades-en-clase)
  - [Recursos recomendados](#recursos-recomendados)
  - [Licencia y uso](#licencia-y-uso)

<a id="prologo"></a>
## Prólogo

Este manual presenta un glosario técnico básico para estudiantes que están empezando en programación.

El objetivo es que el alumno tenga definiciones claras, cortas y útiles para usar en ejercicios, proyectos y explicaciones en clase.

<a id="introduccion-al-glosario"></a>
### Introducción al glosario

En programación hay muchas palabras nuevas que pueden resultar confusas al principio.

Este glosario reúne conceptos frecuentes que aparecen en clases, tutoriales, repositorios y entrevistas técnicas iniciales.

<a id="como-usar-este-documento"></a>
### Cómo usar este documento

1. Lee las definiciones por bloques (fundamentos, código, calidad).
2. Marca los términos que ya dominas y los que necesitas practicar.
3. Revisa el glosario mientras resuelves ejercicios.
4. Usa las mini actividades al final como repaso rápido.

<a id="parte-i-conceptos-fundamentales"></a>
## Parte I: Conceptos fundamentales

<a id="algoritmo"></a>
### Algoritmo

Conjunto ordenado de pasos para resolver un problema.

Ejemplo: una receta de cocina es un algoritmo para preparar un plato.

<a id="aplicacion"></a>
### Aplicación

Programa que resuelve necesidades del usuario final (móvil, web, escritorio, etc.).

<a id="argumento"></a>
### Argumento

Dato que se envía a una función para que pueda trabajar con el.

Ejemplo: en `sumar(2, 3)`, los valores `2` y `3` son argumentos.

<a id="bug"></a>
### Bug

Error o fallo en el software que produce un comportamiento incorrecto.

<a id="compilador"></a>
### Compilador

Herramienta que traduce código fuente a otro formato ejecutable (o intermedio).

<a id="condicional"></a>
### Condicional

Estructura de control que ejecuta bloques distintos según se cumpla o no una condición (`if`, `else`, `switch`).

<a id="constante"></a>
### Constante

Valor que no cambia durante la ejecución del programa.

En Dart, suele declararse con `const`.

<a id="depuracion"></a>
### Depuración

Proceso de encontrar, entender y corregir errores en el código.

<a id="estructura-de-datos"></a>
### Estructura de datos

Forma de organizar información para usarla eficientemente.

Ejemplos: lista, set, mapa, cola, pila, árbol.

<a id="framework"></a>
### Framework

Conjunto de herramientas y reglas que acelera el desarrollo de aplicaciones.

Ejemplo: Flutter es un framework para interfaces multiplataforma.

<a id="parte-ii-programacion-y-codigo"></a>
## Parte II: Programación y código

<a id="funcion"></a>
### Función

Bloque reutilizable de código que realiza una tarea concreta y puede devolver un resultado.

<a id="git"></a>
### Git

Sistema de control de versiones distribuido para registrar cambios en el código.

<a id="github"></a>
### GitHub

Plataforma online para alojar repositorios Git, colaborar en equipo y gestionar proyectos.

<a id="ide"></a>
### IDE

Entorno de desarrollo integrado.

Incluye editor, depurador, terminal y herramientas para programar de forma productiva.

<a id="iteracion"></a>
### Iteración

Repeticion de instrucciones en un bucle (`for`, `while`, `do-while`).

<a id="libreria"></a>
### Librería

Conjunto de funciones, clases o módulos reutilizables para no reinventar soluciones.

<a id="lenguaje-de-programacion"></a>
### Lenguaje de programación

Sistema formal con reglas de sintaxis y semántica para escribir instrucciones que entiende una maquina.

<a id="metodo"></a>
### Método

Función que pertenece a una clase u objeto.

<a id="null-safety"></a>
### Null Safety

Caracteristica del lenguaje que ayuda a evitar errores por valores nulos no controlados.

Dart aplica null safety de forma fuerte y estatica.

<a id="objeto"></a>
### Objeto

Instancia concreta de una clase, con estado (atributos) y comportamiento (metodos).

<a id="parte-iii-calidad-y-despliegue"></a>
## Parte III: Calidad y despliegue

<a id="pseudocodigo"></a>
### Pseudocódigo

Descripcion de un algoritmo en lenguaje natural estructurado, sin depender de un lenguaje real.

<a id="repositorio"></a>
### Repositorio

Carpeta de proyecto controlada por Git donde se guarda historial de versiones.

<a id="scope"></a>
### Scope

Ambito de visibilidad de variables y funciones.

Puede ser global, local o de bloque.

<a id="sintaxis"></a>
### Sintaxis

Reglas de escritura correcta de un lenguaje de programación.

<a id="testing"></a>
### Testing

Proceso de verificar que el software funciona como se espera.

Incluye pruebas unitarias, de integración y end-to-end.

<a id="tipado"></a>
### Tipado

Mecanismo por el que un lenguaje clasifica los datos (int, String, bool, etc.).

Puede ser estático o dinámico, fuerte o débil.

<a id="variable"></a>
### Variable

Espacio con nombre donde se almacena un valor que puede cambiar durante la ejecución.

<a id="versionado"></a>
### Versionado

Práctica de gestionar cambios y releases de software de forma ordenada.

Ejemplo: `v1.0.0`, `v1.1.0`, `v2.0.0`.

<a id="parte-iv-anexos-para-estudiantes"></a>
## Parte IV: Anexos para estudiantes

<a id="preguntas-rapidas-de-autoevaluacion"></a>
### Preguntas rápidas de autoevaluación

1. Cuál es la diferencia entre función y método?
2. Qué problema resuelve Git en un equipo?
3. Qué significa null safety en Dart?
4. Cuando conviene usar una constante en lugar de una variable?
5. Qué diferencia hay entre sintaxis y semántica?

<a id="mini-actividades-en-clase"></a>
### Mini actividades en clase

1. Escribe un ejemplo de algoritmo de 5 pasos en pseudocódigo.
2. Identifica 3 bugs comunes al empezar a programar.
3. Crea una lista de 10 términos del glosario y redacta un ejemplo de uso para cada uno.
4. Explica con tus palabras la utilidad del testing en un proyecto real.

<a id="recursos-recomendados"></a>
### Recursos recomendados

- Documentación oficial de Dart: https://dart.dev
- Documentación oficial de Flutter: https://docs.flutter.dev
- Guía oficial de Git: https://git-scm.com/doc
- Manual de Markdown: https://www.markdownguide.org

<a id="licencia-y-uso"></a>
### Licencia y uso

Este material se puede usar en contexto formativo, citando la fuente y manteniendo su enfoque educativo.
