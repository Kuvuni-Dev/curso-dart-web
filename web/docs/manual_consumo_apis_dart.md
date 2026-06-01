# Manual: Consumo de APIs con Dart

Autor: Julian 
Versión: 1.0  
Fecha: 12 de junio de 2025

## Índice

- [Prólogo](#prologo)
  - [Introducción](#introduccion)
  - [Objetivos de aprendizaje](#objetivos-de-aprendizaje)
  - [Prerequisitos](#prerequisitos)
- [Parte I: Fundamentos de APIs](#parte-i-fundamentos-de-apis)
  - [Qué es una API](#que-es-una-api)
  - [HTTP en contexto](#http-en-contexto)
  - [Formato JSON](#formato-json)
- [Parte II: Primer consumo en Dart](#parte-ii-primer-consumo-en-dart)
  - [Dependencias necesarias](#dependencias-necesarias)
  - [GET basico con package:http](#get-basico-con-packagehttp)
  - [Parseo de respuesta JSON](#parseo-de-respuesta-json)
- [Parte III: Modelado y arquitectura](#parte-iii-modelado-y-arquitectura)
  - [Crear modelos de datos](#crear-modelos-de-datos)
  - [Repositorio de datos](#repositorio-de-datos)
  - [Manejo de errores y excepciones](#manejo-de-errores-y-excepciones)
- [Parte IV: API con autenticación](#parte-iv-api-con-autenticacion)
  - [Headers y token Bearer](#headers-y-token-bearer)
  - [POST con body JSON](#post-con-body-json)
  - [Timeout y reintentos](#timeout-y-reintentos)
- [Parte V: Práctica guiada](#parte-v-practica-guiada)
  - [Mini proyecto: catalogo de productos](#mini-proyecto-catalogo-de-productos)
  - [Checklist de calidad](#checklist-de-calidad)
  - [Ejercicios propuestos](#ejercicios-propuestos)
- [Cierre](#cierre)
  - [Recursos recomendados](#recursos-recomendados)
  - [Licencia y uso](#licencia-y-uso)

<a id="prologo"></a>
## Prólogo

Este manual te guía paso a paso para consumir APIs REST con Dart de forma clara y profesional.

El objetivo no es solo hacer una peticion HTTP, sino aprender una estructura reutilizable para proyectos reales.

<a id="introduccion"></a>
### Introducción

Hoy en dia casi cualquier aplicación necesita comunicarse con servicios remotos: usuarios, productos, pagos, clima, noticias, etc.

Para ello usamos APIs, y Dart ofrece una forma sencilla y robusta de trabajar con ellas.

<a id="objetivos-de-aprendizaje"></a>
### Objetivos de aprendizaje

1. Entender como funciona una API REST y el protocolo HTTP.
2. Consumir endpoints GET y POST desde Dart.
3. Convertir respuestas JSON en objetos tipados.
4. Manejar errores de red y respuestas no exitosas.
5. Organizar el código con una arquitectura simple y mantenible.

<a id="prerequisitos"></a>
### Prerequisitos

- Conocimientos básicos de Dart (variables, funciones y clases).
- Tener instalado Dart SDK.
- Editor como VS Code.
- Conexion a internet para probar APIs publicas.

<a id="parte-i-fundamentos-de-apis"></a>
## Parte I: Fundamentos de APIs

<a id="que-es-una-api"></a>
### Qué es una API

Una API (Application Programming Interface) es una interfaz que permite que dos sistemas se comuniquen.

En una API REST normalmente enviamos solicitudes HTTP a endpoints y recibimos respuestas en JSON.

<a id="http-en-contexto"></a>
### HTTP en contexto

Metodos más usados:

- GET: obtener datos.
- POST: crear datos.
- PUT/PATCH: actualizar datos.
- DELETE: eliminar datos.

Codigos de estado frecuentes:

- 200: OK.
- 201: Creado.
- 400: Peticion invalida.
- 401: No autorizado.
- 404: No encontrado.
- 500: Error interno del servidor.

<a id="formato-json"></a>
### Formato JSON

JSON representa datos en pares clave/valor y listas.

Ejemplo:

```json
{
  "id": 1,
  "nombre": "Teclado",
  "precio": 39.95,
  "disponible": true
}
```

<a id="parte-ii-primer-consumo-en-dart"></a>
## Parte II: Primer consumo en Dart

<a id="dependencias-necesarias"></a>
### Dependencias necesarias

En el archivo pubspec.yaml agrega:

```yaml
dependencies:
  http: ^1.2.2
```

Luego ejecuta:

```bash
dart pub get
```

<a id="get-basico-con-packagehttp"></a>
### GET básico con package:http

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> obtenerPosts() async {
  final uri = Uri.parse('https://jsonplaceholder.typicode.com/posts');
  final response = await http.get(uri);

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    print('Total posts: ${data.length}');
  } else {
    print('Error HTTP: ${response.statusCode}');
  }
}

void main() async {
  await obtenerPosts();
}
```

<a id="parseo-de-respuesta-json"></a>
### Parseo de respuesta JSON

Convertir JSON a objetos mejora legibilidad y seguridad de tipos.

```dart
class Post {
  final int id;
  final String title;

  Post({required this.id, required this.title});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      title: json['title'] as String,
    );
  }
}
```

<a id="parte-iii-modelado-y-arquitectura"></a>
## Parte III: Modelado y arquitectura

<a id="crear-modelos-de-datos"></a>
### Crear modelos de datos

Separa los modelos por entidad (Post, User, Product) y centraliza la conversion `fromJson`/`toJson`.

<a id="repositorio-de-datos"></a>
### Repositorio de datos

Un repositorio encapsula la lógica de red y permite cambiar la fuente de datos sin tocar la capa de presentacion.

```dart
class PostRepository {
  final http.Client client;

  PostRepository(this.client);

  Future<List<Post>> getPosts() async {
    final uri = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    final response = await client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('No se pudo obtener posts');
    }

    final List<dynamic> jsonList = jsonDecode(response.body);
    return jsonList
        .map((item) => Post.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
```

<a id="manejo-de-errores-y-excepciones"></a>
### Manejo de errores y excepciones

Recomendaciones:

1. Validar statusCode antes de parsear.
2. Capturar excepciones de red con try/catch.
3. Mostrar mensajes amigables al usuario.
4. Registrar logs tecnicos para diagnostico.

Ejemplo:

```dart
try {
  final posts = await repository.getPosts();
  print(posts.first.title);
} catch (e) {
  print('Ocurrio un error al consultar la API: $e');
}
```

<a id="parte-iv-api-con-autenticacion"></a>
## Parte IV: API con autenticación

<a id="headers-y-token-bearer"></a>
### Headers y token Bearer

Muchas APIs requieren autenticación por token.

```dart
final response = await http.get(
  uri,
  headers: {
    'Authorization': 'Bearer TU_TOKEN',
    'Accept': 'application/json',
  },
);
```

<a id="post-con-body-json"></a>
### POST con body JSON

```dart
final response = await http.post(
  Uri.parse('https://api.ejemplo.com/productos'),
  headers: {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer TU_TOKEN',
  },
  body: jsonEncode({
    'nombre': 'Raton inalambrico',
    'precio': 24.99,
  }),
);

if (response.statusCode == 201) {
  print('Producto creado correctamente');
}
```

<a id="timeout-y-reintentos"></a>
### Timeout y reintentos

Evita que la app quede esperando indefinidamente.

```dart
final response = await http
    .get(Uri.parse('https://api.ejemplo.com/salud'))
    .timeout(const Duration(seconds: 8));
```

Para reintentos, aplica politicas controladas (por ejemplo, maximo 2 o 3) y solo en errores temporales.

<a id="parte-v-practica-guiada"></a>
## Parte V: Práctica guiada

<a id="mini-proyecto-catalogo-de-productos"></a>
### Mini proyecto: catalogo de productos

Objetivo:

Construir un modulo que:

1. Consulte productos desde una API publica o mock.
2. Muestre una lista de resultados.
3. Permita crear un producto via POST.
4. Gestione estados de carga, exito y error.

Estructura sugerida:

- models/product.dart
- data/product_repository.dart
- main.dart

<a id="checklist-de-calidad"></a>
### Checklist de calidad

- Se validan status codes.
- Existe manejo de errores por excepcion.
- El parseo JSON esta tipado.
- El código de red esta separado de la UI/lógica de presentacion.
- Se usan mensajes de error comprensibles.

<a id="ejercicios-propuestos"></a>
### Ejercicios propuestos

1. Consume un endpoint GET de usuarios y muestra nombre y email.
2. Crea un modelo User con fromJson.
3. Implementa un POST para enviar datos de contacto.
4. Agrega timeout y muestra mensaje especifico si expira.
5. Simula un error 404 y otro 500 con manejo diferenciado.

<a id="cierre"></a>
## Cierre

Consumir APIs es una habilidad esencial para cualquier desarrollador moderno.

Dominar estos fundamentos en Dart te permite crear aplicaciones conectadas, escalables y preparadas para escenarios reales.

<a id="recursos-recomendados"></a>
### Recursos recomendados

- Dart HTTP package: https://pub.dev/packages/http
- Documentación Dart: https://dart.dev/guides
- JSONPlaceholder (API de pruebas): https://jsonplaceholder.typicode.com
- HTTP status codes: https://developer.mozilla.org/es/docs/Web/HTTP/Status

<a id="licencia-y-uso"></a>
### Licencia y uso

Este material se puede utilizar en contextos formativos y de autoaprendizaje, citando la fuente y conservando su fin educativo.
