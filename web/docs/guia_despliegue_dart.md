# Exportar una web hecha con Dart a producción

Esta guía explica cómo generar una versión de producción de una aplicación web creada con Dart y cómo publicarla en un servidor estático.

## 1. Requisitos

Antes de exportar la aplicación, comprueba que:

- Dart está instalado.
- El proyecto tiene descargadas sus dependencias.
- La aplicación funciona correctamente en local.

En este proyecto, la configuración principal está en:

- Dart/mi_web/pubspec.yaml
- Dart/mi_web/web/index.html
- Dart/mi_web/web/main.dart

## 2. Instalar dependencias

Desde la carpeta del proyecto:

```bash
cd Dart/mi_web
dart pub get
```

## 3. Probar la aplicación en local

Antes de generar la versión final, conviene comprobar que la web funciona en desarrollo.

Puedes levantar un servidor local con:

```bash
dart pub global run webdev serve
```

Después abre en el navegador una dirección parecida a esta:

```text
http://localhost:8080
```

## 4. Generar la versión de producción

Para compilar la aplicación optimizada para producción, ejecuta:

```bash
dart run build_runner build --release
```

Este comando genera los archivos finales listos para publicar.

La salida habitual queda en:

```text
build/web
```

## 5. Qué archivos hay que subir

Debes subir al servidor el contenido de la carpeta:

```text
build/web
```

Normalmente contendrá archivos como:

- index.html
- main.dart.js
- styles.css

Si en el futuro añades imágenes, iconos, fuentes u otros recursos estáticos, también deberán estar disponibles en el despliegue final.

## 6. Qué no se sube a producción

No hace falta subir los archivos fuente del proyecto, por ejemplo:

- web/main.dart
- pubspec.yaml
- pubspec.lock
- .dart_tool
- archivos de desarrollo o configuración interna

En producción solo interesa publicar la salida generada en build/web.

## 7. Cómo comprobar la versión compilada

Antes de subirla a internet, conviene probar la carpeta generada con un servidor estático.

Si tienes Python instalado, puedes hacerlo así:

```bash
cd build/web
python -m http.server 8080
```

Después abre:

```text
http://localhost:8080
```

Si la página carga correctamente, la compilación es válida para publicarla.

## 8. Dónde se puede publicar

Una web de Dart compilada puede desplegarse en cualquier hosting estático, por ejemplo:

- GitHub Pages
- Netlify
- Vercel
- Firebase Hosting
- Apache
- Nginx
- IIS

La idea siempre es la misma:

1. Compilar la aplicación.
2. Tomar el contenido de build/web.
3. Publicarlo como sitio estático.

## 9. Despliegue en servidor propio

Si usas un servidor web tradicional, copia el contenido de build/web a la carpeta pública del servidor.

Ejemplos típicos:

- Apache o Nginx en Linux: /var/www/html
- IIS en Windows: carpeta configurada como sitio web

El servidor debe servir index.html como página principal.

## 10. Consideraciones importantes

### Caché del navegador

Después de publicar una nueva versión, el navegador puede seguir mostrando archivos antiguos en caché. Si no ves los cambios:

- recarga con Ctrl + F5
- limpia la caché del navegador si hace falta

### Rutas y navegación

Si la aplicación usa navegación del lado cliente con varias rutas, puede ser necesario configurar el servidor para redirigir todas las rutas a index.html.

En una web sencilla de una sola página normalmente no hace falta configuración extra.

### Recursos externos

Si la aplicación depende de APIs, ficheros JSON o imágenes externas, conviene comprobar en producción:

- que las URLs siguen siendo válidas
- que no haya problemas de CORS
- que los recursos cargan correctamente

## 11. Flujo recomendado

El flujo de trabajo más habitual es este:

```bash
cd Dart/mi_web
dart pub get
dart run build_runner build --release
```

Después:

1. Revisar la carpeta build/web.
2. Probarla en local con un servidor estático.
3. Subir su contenido al hosting.
4. Verificar la URL pública.

## 12. Resumen

Para exportar una web hecha con Dart a un entorno de producción:

1. Instala dependencias con dart pub get.
2. Comprueba la web en local.
3. Compila con dart run build_runner build --release.
4. Publica el contenido de build/web.
5. Verifica que la web funciona correctamente en el servidor final.

Con estos pasos tendrás una versión optimizada y lista para publicarse en producción.