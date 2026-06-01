# Curso Dart Web

Repositorio de materiales y ejemplos del curso de Dart orientado a desarrollo web. La aplicación principal usa `package:web` para interactuar con el DOM y está organizada en componentes reutilizables para mostrar una interfaz educativa con secciones de documentación, ejemplos y ejercicios.

## Contenido

- Interfaz principal construida con componentes en `web/lib/components/`.
- Ejemplos de Dart en `web/examples/`.
- Ejercicios guiados en `web/exercises/`.
- Documentación y manuales en `web/docs/`.

## Requisitos

- Dart SDK 3.12 o superior.
- Extensión o entorno de ejecución para aplicaciones web de Dart.

## Ejecutar en local

Instala las dependencias del proyecto:

```bash
dart pub get
```

Inicia el servidor de desarrollo:

```bash
dart pub global activate webdev
webdev serve
```

## Generar versión para producción

Para crear una compilación lista para publicar:

```bash
webdev build
```

## Estructura principal

- `web/main.dart`: punto de entrada de la aplicación.
- `web/lib/`: lógica de renderizado y componentes visuales.
- `web/examples/`: ejemplos prácticos para el curso.
- `web/exercises/`: enunciados y soluciones de ejercicios.
- `web/docs/`: manuales y documentación de apoyo.


## Enlaces útiles

- [Documentación de `package:web`](https://pub.dev/packages/web)
- [Interoperabilidad con JavaScript en Dart](https://dart.dev/interop/js-interop)
