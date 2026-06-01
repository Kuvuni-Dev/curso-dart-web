# Manual de programación en Dart

Autor: Julián / Kuvuni 
Versión: 1.4
Fecha: Enero 2026

### Prefacio

Este manual ha sido diseñado para proporcionar una guía completa sobre el lenguaje de programación Dart, desde sus conceptos más básicos hasta las características más avanzadas. A lo largo de estas páginas, encontrarás explicaciones detalladas, ejemplos prácticos y ejercicios que te ayudarán a dominar este versátil lenguaje.

Dart se ha convertido en uno de los lenguajes de programación más relevantes en los últimos años, especialmente gracias a su integración con Flutter, el framework de Google para el desarrollo de aplicaciones multiplataforma. Este manual te guiará a través de todos los aspectos importantes de Dart, permitiéndote construir una base sólida para tus proyectos de desarrollo.

Ya seas un programador experimentado que busca añadir un nuevo lenguaje a tu repertorio o un principiante que da sus primeros pasos en el mundo de la programación, este manual te proporcionará los conocimientos necesarios para utilizar Dart de manera efectiva y eficiente.

¡Bienvenido al fascinante mundo de Dart!

### Índice
- [Parte 1: Fundamentos de Dart](#parte-1-fundamentos-de-dart)
- [Capítulo 1: Introducción a Dart](#capitulo-1-introduccion-a-dart)
- [Capítulo 2: Sintaxis básica](#capitulo-2-sintaxis-basica)
- [Capítulo 3: Tipos de datos](#capitulo-3-tipos-de-datos)
- [Capítulo 4: Funciones](#capitulo-4-funciones)
- [Parte 2: Programación orientada a objetos (POO) en Dart](#parte-2-programacion-orientada-a-objetos-en-dart)
- [Capítulo 5: Clases y objetos](#capitulo-5-clases-y-objetos)
- [Capítulo 6: Colecciones avanzadas](#capitulo-6-colecciones-avanzadas)
- [Capítulo 7: Manejo de excepciones](#capitulo-7-manejo-de-excepciones)
- [Capítulo 8: Programación asíncrona](#capitulo-8-programacion-asincrona)
- [Parte 3: Temas avanzados en Dart](#parte-3-temas-avanzados-en-dart)
- [Capítulo 9: Bibliotecas y paquetes](#capitulo-9-bibliotecas-y-paquetes)
- [Capítulo 10: Integración con Flutter](#capitulo-10-integracion-con-flutter)
- [Conclusión](#conclusion)
- [Apéndice A: Recursos adicionales](#apendice-a-recursos-adicionales)
- [Apéndice B: Glosario de términos](#apendice-b-glosario-de-terminos)
<a id="parte-1-fundamentos-de-dart"></a>
# Parte 1: fundamentos de Dart

<a id="capítulo-1-introducción-a-dart"></a>
### Capítulo 1: Introducción a Dart

#### 1.1 Historia y evolución de Dart

Dart es un lenguaje de programación de código abierto desarrollado por Google. Su primera aparición pública fue el 10 de octubre de 2011, cuando fue presentado en la conferencia GOTO en Aarhus, Dinamarca, por Lars Bak y Kasper Lund, dos ingenieros de Google que lideraron su desarrollo inicial.

#### 1.1.1 Origen y desarrollo por Google

El desarrollo de Dart surgió de la necesidad de Google de contar con un lenguaje que pudiera superar las limitaciones de JavaScript para el desarrollo web. El equipo de

Google buscaba crear un lenguaje que combinara la productividad de los lenguajes dinámicos con la robustez y rendimiento de los lenguajes compilados. Así nació Dart, con el objetivo de proporcionar una alternativa más estructurada y eficiente para el desarrollo de aplicaciones web complejas.

Desde su concepción, Dart fue diseñado con varios principios fundamentales:

Ser familiar y fácil de aprender para programadores con experiencia en lenguajes como Java, C#, o JavaScript Ofrecer un rendimiento predecible y consistente Soportar programación orientada a objetos de forma robusta Facilitar el desarrollo de aplicaciones a gran escala Proporcionar herramientas de desarrollo integradas y de alta calidad El nombre "Dart" fue elegido no solo por su brevedad y facilidad de pronunciación, sino también por la metáfora que evoca: un dardo que va directo al blanco, simbolizando la precisión y enfoque del lenguaje.

#### 1.1.2 Versiones principales y su evolución

A lo largo de los años, Dart ha experimentado una evolución significativa a través de varias versiones importantes:

Dart 1.0 (2013): La primera versión estable de Dart fue lanzada en noviembre de 2013.

Esta versión estableció las bases del lenguaje con características como clases, interfaces, tipado opcional y soporte para programación asíncrona. En esta etapa, Dart estaba principalmente enfocado en el desarrollo web como alternativa a JavaScript.

Dart 1.x (2014-2017): Durante estos años, Dart continuó evolucionando con mejoras incrementales, optimizaciones de rendimiento y expansión de su biblioteca estándar. Se introdujeron características como los mixins, mejoras en el sistema de tipos y herramientas de desarrollo más robustas.

Dart 2.0 (2018): Esta versión marcó un punto de inflexión crucial en la historia de Dart.

Con Dart 2.0, el lenguaje pasó de tener un sistema de tipos opcional a uno estático por defecto, lo que significó un cambio fundamental en la filosofía del lenguaje. Este cambio estaba alineado con el creciente uso de Dart en Flutter, el framework de UI de Google para desarrollo multiplataforma. Dart 2.0 también introdujo mejoras significativas en el rendimiento y la eficiencia del código generado.

Dart 2.x (2018-2021): Las versiones posteriores a Dart 2.0 trajeron consigo características importantes como: - Dart 2.1: Mejoras en el rendimiento y la usabilidad - Dart 2.2: Optimizaciones para el rendimiento de Flutter - Dart 2.3: Introducción de operadores de propagación y recolección - Dart 2.5: Soporte preliminar para extensiones

de métodos - Dart 2.7: Extensiones de métodos estables y null safety como característica de vista previa - Dart 2.12 (2021): Introducción de null safety estable, una característica que ayuda a prevenir errores relacionados con valores nulos Dart 3.0 (2023): Esta versión consolidó Dart como un lenguaje moderno y seguro, con características como: - Soporte completo para programación orientada a objetos - Mejoras en el sistema de tipos - Optimizaciones adicionales para Flutter - Mejoras en el rendimiento y la eficiencia de la compilación

#### 1.1.3 Dart 2.0 Y el cambio al tipado estático

El lanzamiento de Dart 2.0 en 2018 representó un cambio paradigmático para el lenguaje. La transición de un sistema de tipos opcional a uno estático por defecto fue una decisión estratégica que reflejaba la evolución del propósito principal de Dart.

Este cambio fue motivado por varios factores:

Mejora en la detección temprana de errores: El tipado estático permite identificar muchos errores durante la fase de compilación, antes de que el código se ejecute.

Mejor rendimiento: Al conocer los tipos de antemano, el compilador puede generar código más optimizado.

Mejor soporte para herramientas de desarrollo: El tipado estático facilita características como la finalización automática de código, refactorización y análisis estático más preciso.

Alineación con Flutter: A medida que Flutter ganaba popularidad, se hizo evidente que un sistema de tipos más estricto beneficiaría el desarrollo de aplicaciones móviles robustas.

El cambio al tipado estático no fue simplemente una modificación técnica; representó una redefinición de la identidad de Dart como lenguaje. Si bien inicialmente Dart se posicionaba como una alternativa más estructurada pero igualmente dinámica a JavaScript, con Dart 2.0 el lenguaje abrazó completamente las ventajas de la seguridad de tipos, colocándose en una posición única entre lenguajes como Java (estrictamente tipado) y JavaScript (dinámicamente tipado).

Este cambio no estuvo exento de desafíos, ya que requirió que los desarrolladores existentes adaptaran su código y su forma de pensar. Sin embargo, la transición fue facilitada por herramientas de migración y una amplia documentación. A largo plazo, esta decisión ha demostrado ser acertada, contribuyendo significativamente a la robustez y mantenibilidad del código Dart.


#### 1.2 Características principales del lenguaje

Dart se distingue por un conjunto de características que lo hacen especialmente adecuado para el desarrollo moderno de aplicaciones. Estas características han sido cuidadosamente diseñadas para proporcionar una experiencia de desarrollo productiva sin sacrificar el rendimiento o la robustez.

#### 1.2.1 Orientación a objetos

Dart es un lenguaje completamente orientado a objetos, lo que significa que todo en Dart es un objeto, incluyendo números, funciones y hasta el valor null . Esta consistencia hace que el lenguaje sea intuitivo y fácil de aprender para desarrolladores familiarizados con otros lenguajes orientados a objetos como Java o C#.

Las características de orientación a objetos en Dart incluyen:

Clases y objetos: Dart proporciona una sintaxis clara y concisa para definir clases y crear objetos.

```dart
class Persona {

String nombre;
int edad;

Persona(this.nombre, this.edad);

void saludar() {

print('Hola, mi nombre es $nombre y tengo $edad años.');
}
}

void main() {

var persona = Persona('Ana', 30);
persona.saludar();
}

```

Herencia: Dart soporta la herencia simple, permitiendo que una clase extienda otra para heredar sus propiedades y métodos.

```dart
class Empleado extends Persona {

String puesto;

```

Empleado(String nombre, int edad, this.puesto) :

```dart
super(nombre, edad);

@override
void saludar() {

```

```dart
print('Hola, soy $nombre, tengo $edad años y trabajo como
$puesto.');

}
}

```

Interfaces: Aunque Dart no tiene una palabra clave específica para interfaces, cualquier clase puede ser utilizada como una interfaz que otras clases pueden implementar.

Mixins: Dart ofrece mixins como una forma de reutilizar código en múltiples jerarquías de clases.

Constructores: Dart proporciona constructores flexibles, incluyendo constructores nombrados y factory constructors.

Encapsulamiento: Dart permite controlar la visibilidad de las propiedades y métodos mediante convenciones de nomenclatura.

#### 1.2.2 Tipado fuerte y seguro

Desde Dart 2.0, el lenguaje ha adoptado un sistema de tipos estático por defecto, lo que significa que los tipos de las variables se verifican en tiempo de compilación. Este enfoque ofrece varios beneficios:

Detección temprana de errores: Los errores relacionados con tipos incompatibles se detectan antes de ejecutar el código.

Mejor rendimiento: El conocimiento de los tipos permite optimizaciones en tiempo de compilación.

Código más mantenible: Los tipos explícitos sirven como documentación y facilitan la comprensión del código.

Mejor soporte de herramientas: Las IDE pueden proporcionar sugerencias más precisas y refactorizaciones más seguras.

Dart combina la seguridad del tipado estático con una sintaxis que evita la verbosidad excesiva mediante la inferencia de tipos:

```dart
// Tipo explícito
String nombre = 'Carlos';

// Inferencia de tipos
var edad = 25; // Dart infiere que edad es de tipo int

```

final altura = 1.75; // Dart infiere que altura es de tipo double Además, Dart 2.12 introdujo el "null safety" (seguridad contra nulos), una característica que ayuda a prevenir uno de los errores más comunes en programación: las referencias nulas. Con null safety, los desarrolladores deben declarar explícitamente si una variable puede contener un valor nulo:

```dart
// No puede ser null
String nombre = 'Ana';

// Puede ser null
String? apellido;

// Operador de aserción no nulo
void imprimirLongitud(String? texto) {

print(texto!.length); // Asegura que texto no es null
}

```

#### 1.2.3 Sintaxis clara y concisa

Dart fue diseñado para ser familiar para desarrolladores con experiencia en lenguajes como Java, C# o JavaScript, pero con una sintaxis más limpia y menos verbosa. Algunas características que contribuyen a la claridad y concisión de Dart incluyen:

Declaración de variables simplificada: La palabra clave var permite declarar variables sin especificar explícitamente su tipo.

Inicialización de propiedades: Los constructores en Dart pueden inicializar propiedades de forma concisa.

```dart
class Punto {

final double x;
final double y;

// Inicialización concisa de propiedades
Punto(this.x, this.y);
}

```

Interpolación de strings: Dart facilita la inserción de valores en strings mediante

```dart
la sintaxis $variable o ${expresión} .

```

```dart
var nombre = 'María';
var edad = 28;
print('Hola, mi nombre es $nombre y tengo $edad años.');

```

Operadores en cascada: Permiten realizar múltiples operaciones en el mismo objeto sin repetir la referencia.

querySelector('#button') ..text = 'Confirmar' ..classes.add('importante')

```dart
..onClick.listen((e) => window.alert('Confirmado'));

```

Operadores condicionales compactos: Dart ofrece operadores como ?? (si es nulo) y ?. (acceso seguro a miembros) que simplifican el código para manejar valores potencialmente nulos.

```dart
// Si nombre es null, usa 'Invitado'
var nombreMostrado = nombre ?? 'Invitado';

// Acceso seguro a miembros
var longitudNombre = usuario?.nombre?.length;

```

#### 1.3 Ventajas y casos de uso

Dart ofrece numerosas ventajas que lo hacen adecuado para una variedad de escenarios de desarrollo. Entender estas ventajas y los casos de uso más comunes ayuda a determinar cuándo Dart puede ser la elección óptima para un proyecto.

#### 1.3.1 Desarrollo web

Aunque Dart comenzó con un enfoque principal en el desarrollo web, su rol en este ámbito ha evolucionado con el tiempo:

Compilación a JavaScript: Dart puede ser transpilado a JavaScript mediante la herramienta dart2js, lo que permite que el código Dart se ejecute en cualquier navegador moderno. Esta compilación incluye optimizaciones avanzadas que pueden resultar en JavaScript más eficiente que el escrito manualmente.

AngularDart: Google desarrolló una versión de su popular framework Angular específicamente para Dart. AngularDart combina la productividad de Angular con las ventajas de Dart para crear aplicaciones web robustas y escalables.

Dart para la web moderna: Con herramientas como webdev y frameworks como Flutter para web, Dart ofrece un enfoque moderno para el desarrollo web, permitiendo compartir código entre plataformas.

Ventajas específicas para desarrollo web:

Rendimiento optimizado: El compilador dart2js produce código JavaScript eficiente.

Desarrollo más seguro: El sistema de tipos de Dart ayuda a prevenir errores comunes en JavaScript.

Herramientas robustas: El ecosistema de Dart incluye herramientas específicas para desarrollo web.

Reutilización de código: Posibilidad de compartir lógica entre aplicaciones web y móviles.

#### 1.3.2 Desarrollo móvil con Flutter

La integración de Dart con Flutter ha sido uno de los principales impulsores de su popularidad en los últimos años. Flutter es un framework de UI desarrollado por Google que permite crear aplicaciones nativas para iOS, Android y otros sistemas a partir de un único código base.

¿Por qué Dart para Flutter?

Dart fue elegido como el lenguaje para Flutter por varias razones:

Compilación AOT (Ahead of Time): Dart puede compilarse a código nativo, lo que resulta en un rendimiento superior en dispositivos móviles.

Compilación JIT (Just in Time): Durante el desarrollo, Dart utiliza compilación JIT, lo que permite características como Hot Reload (recarga en caliente), que actualiza la UI sin perder el estado de la aplicación.

Garbage collection: Dart incluye un recolector de basura optimizado para interfaces de usuario, con pausas cortas y predecibles que no afectan la fluidez de la animación.

Lenguaje orientado a objetos: El modelo de programación orientada a objetos de Dart se alinea bien con el sistema de widgets de Flutter.

Ventajas del desarrollo móvil con Flutter y Dart:

Desarrollo multiplataforma eficiente: Un solo código base para iOS y Android.

Hot Reload: Cambios instantáneos visibles sin reiniciar la aplicación.

Rendimiento nativo: Las aplicaciones Flutter se compilan a código nativo.

1. 2.
3. 4.
Widgets personalizables: Control total sobre cada píxel en la pantalla.

Comunidad creciente: Amplio soporte y recursos disponibles.

#### 1.3.3 Aplicaciones de escritorio

Dart también puede utilizarse para desarrollar aplicaciones de escritorio, principalmente a través de Flutter Desktop:

Flutter Desktop: Permite crear aplicaciones nativas para Windows, macOS y Linux utilizando el mismo código base que las aplicaciones móviles y web.

Dart nativo: Con la herramienta dart2native, es posible compilar código Dart a ejecutables nativos para diferentes sistemas operativos.

Ventajas para desarrollo de aplicaciones de escritorio:

Interfaz de usuario consistente: Misma experiencia visual en todas las plataformas.

Reutilización de código: Compartir código entre aplicaciones móviles, web y de escritorio.

Rendimiento nativo: Las aplicaciones se compilan a código nativo para cada plataforma.

Desarrollo rápido: Las mismas ventajas de productividad que ofrece Flutter para móviles.

#### 1.3.4 Desarrollo de servidor

Dart también puede utilizarse para desarrollo del lado del servidor:

Aqueduct: Un framework de servidor para Dart que proporciona ORM, enrutamiento, autenticación y más.

Shelf: Una biblioteca para crear aplicaciones web del lado del servidor de manera modular.

Angel: Un framework de servidor inspirado en Express.js pero con las ventajas de Dart.

Serverpod: Un framework moderno para crear backends con Dart, con generación automática de código cliente.

Ventajas para desarrollo de servidor:

Código compartido: Posibilidad de compartir modelos y lógica entre cliente y servidor.

Rendimiento: Dart ofrece buen rendimiento para operaciones del lado del servidor.

Tipado estático: Ayuda a prevenir errores en código crítico del servidor.

Asincronía nativa: El modelo de programación asíncrona de Dart es ideal para operaciones de servidor.

#### 1.4 Instalación y configuración del entorno de desarrollo

Para comenzar a programar en Dart, es necesario configurar un entorno de desarrollo adecuado. Esta sección te guiará a través del proceso de instalación del SDK de Dart y la configuración de un editor para trabajar eficientemente con el lenguaje.

#### 1.4.1 Instalación del SDK de Dart

El SDK (Software Development Kit) de Dart contiene todas las herramientas necesarias para desarrollar, probar y ejecutar aplicaciones Dart. A continuación, se detallan los pasos para instalar el SDK en diferentes sistemas operativos:

Windows Descarga el instalador de Dart SDK desde el sitio oficial: https://dart.dev/get-dart Ejecuta el instalador y sigue las instrucciones en pantalla Añade el directorio bin del SDK de Dart a tu variable de entorno PATH Verifica la instalación abriendo una terminal y ejecutando: dart --version macOS Utilizando Homebrew: 1. Si no tienes Homebrew instalado, instálalo con: /bin/bash - c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/ master/install.sh)" 2. Instala Dart SDK: brew tap dart-lang/dart brew install dart 3. Verifica la instalación: dart --version Linux (Ubuntu/Debian) Configura el repositorio de apt: sudo apt-get update sudo apt-get install apt-transport-https sudo sh -c 'wget -qO- https://dl- ssl.google.com/linux/linux_signing_key.pub | apt-key add -' sudo sh -c 'wget -qO- https://storage.googleapis.com/ download.dartlang.org/linux/debian/dart_stable.list > /etc/apt/ sources.list.d/dart_stable.list' Instala el SDK de Dart: sudo apt-get update sudo apt-get install dart Añade el directorio bin del SDK a tu PATH en ~/.profile : export PATH="$PATH:/usr/lib/dart/bin"

1. 2.
3. 4.
1. 2.
3.

Verifica la instalación: dart --versión Instalación de Flutter (incluye Dart) Si planeas desarrollar con Flutter, puedes instalar el SDK de Flutter, que incluye el SDK de Dart:

Descarga Flutter desde: https://flutter.dev/docs/get-started/install Sigue las instrucciones específicas para tu sistema operativo Verifica la instalación: flutter --version

#### 1.4.2 Configuración del editor (VS code, intellij, etc.)

Para una experiencia de desarrollo óptima, es recomendable utilizar un editor o IDE con buen soporte para Dart. Las opciones más populares son:

Visual Studio Code Instala VS Code desde: https://code.visualstudio.com/ Abre VS Code y ve a la sección de extensiones (Ctrl+Shift+X o Cmd+Shift+X) Busca e instala la extensión "Dart" Si planeas usar Flutter, instala también la extensión "Flutter" Configura la extensión:

Ve a Configuración > Extensiones > Dart Asegúrate de que la ruta al SDK de Dart esté correctamente configurada Características de la extensión Dart para VS Code: - Resaltado de sintaxis - Autocompletado inteligente - Análisis de código en tiempo real - Refactorización - Depuración integrada - Soporte para Hot Reload con Flutter IntelliJ IDEA / Android Studio Descarga e instala IntelliJ IDEA (la versión Community es gratuita) desde: https:// www.jetbrains.com/idea/download/ o Android Studio desde: https:// developer.android.com/studio Abre el IDE y ve a Configuración/Preferencias > Plugins Busca e instala el plugin "Dart" Si planeas usar Flutter, instala también el plugin "Flutter" Configura el plugin:

Ve a Configuración/Preferencias > Lenguajes y Frameworks > Dart Especifica la ubicación del SDK de Dart Características de los plugins para IntelliJ/Android Studio: - Soporte completo para el lenguaje Dart - Potentes herramientas de refactorización - Análisis de código avanzado -

4. 1.
2. 3.
1. 2.
3. 4.
5. 6.
7. 1.
2. 3.
4. 5.
6. 7.
Depuración robusta - Integración con herramientas de prueba - Soporte para Flutter con vista previa de widgets DartPad: Desarrollo sin instalación Si prefieres comenzar sin instalar nada, puedes utilizar DartPad, un editor en línea que permite escribir y ejecutar código Dart directamente en el navegador:

Accede a DartPad en: https://dartpad.dev/ Características de DartPad:

Editor de código con resaltado de sintaxis Ejecución de código Dart en el navegador Soporte básico para Flutter Ejemplos incorporados para aprender

#### 1.4.3 Dart Devtools

Dart DevTools es un conjunto de herramientas de desarrollo que ayudan a depurar y analizar aplicaciones Dart y Flutter. Estas herramientas son especialmente útiles para:

Inspeccionar la UI de Flutter Analizar el rendimiento Monitorear el uso de memoria Depurar problemas de diseño Examinar el árbol de widgets Instalación y uso de DevTools Si estás utilizando Flutter, DevTools ya está incluido. Puedes iniciarlo desde VS Code o IntelliJ/Android Studio.

Para aplicaciones Dart puras: dart pub global activate devtools dart pub global run devtools Conecta DevTools a tu aplicación siguiendo las instrucciones en la interfaz.

Características principales de DevTools Flutter Inspector: Examina y manipula el árbol de widgets en tiempo real.

Timeline: Visualiza el rendimiento de la UI y la CPU.

Memory: Analiza el uso de memoria y detecta fugas.

Debugger: Herramienta de depuración avanzada.

Network: Monitorea las solicitudes de red.

Logging: Visualiza y filtra los registros de la aplicación.

1. 2.
3.

#### 1.4.4 Estructura básica de un proyecto Dart

Un proyecto Dart típico sigue una estructura organizada que facilita el desarrollo y mantenimiento. A continuación, se presenta una estructura básica:

mi_proyecto/ ├── bin/ # Código ejecutable │ └── main.dart # Punto de entrada principal ├── lib/ # Código de biblioteca │ ├── src/ # Código interno de la biblioteca │ │ ├── models/ # Clases de modelo │ │ ├── services/ # Servicios │ │ └── utils/ # Utilidades │ └── mi_proyecto.dart # API pública de la biblioteca ├── test/ # Pruebas unitarias e integración │ ├── mi_proyecto_test.dart │ └── src/ # Pruebas para componentes internos ├── web/ # Código específico para web (si aplica) ├── pubspec.yaml # Configuración del proyecto y dependencias ├── analysis_options.yaml # Configuración del analizador de Dart └── README.md # Documentación del proyecto pubspec.yaml El archivo pubspec.yaml es fundamental en cualquier proyecto Dart. Define metadatos del proyecto, dependencias y configuraciones:

name: mi_proyecto description: Una descripción breve del proyecto. versión: 1.0.0 environment:

sdk: '>=2.12.0 <3.0.0' dependencies:

http: ^0.13.3 path: ^1.8.0 dev_dependencies:

test: ^1.17.0 lints: ^1.0.0

# Configuraciones adicionales

Creación de un nuevo proyecto

Para crear un nuevo proyecto Dart desde la línea de comandos:

dart create -t console mi_proyecto Esto generará una estructura básica de proyecto con un archivo main.dart en el directorio bin.

Para un proyecto Flutter:

flutter create mi_app_flutter Ejecución de un programa Dart Para ejecutar un programa Dart:

dart run bin/main.dart O simplemente:

dart bin/main.dart Con estos conocimientos básicos sobre la instalación y configuración del entorno de desarrollo, estás listo para comenzar a escribir código Dart. En los siguientes capítulos, profundizaremos en la sintaxis y características del lenguaje.

Ejercicios - Capítulo 1 Instalación y verificación Instala el SDK de Dart en tu sistema operativo Verifica la instalación ejecutando dart --versión en la terminal Configura tu editor preferido con soporte para Dart Primer programa Crea un nuevo proyecto Dart utilizando dart create Modifica el archivo main.dart para que muestre "¡Hola, Dart!" Ejecuta el programa y verifica que funcione correctamente Exploración de DartPad

1. 2.
3. 4.
5. 6.
7. 8.
9.

Accede a DartPad en https://dartpad.dev/ Experimenta con el editor escribiendo un programa simple Prueba las diferentes opciones y configuraciones disponibles Estructura de proyecto Crea manualmente la estructura de un proyecto Dart siguiendo las convenciones Añade un archivo pubspec.yaml con algunas dependencias básicas Organiza el código en directorios apropiados (bin, lib, test) Investigación Investiga y escribe un breve resumen sobre la evolución de Dart desde su versión 1.0 hasta la actual Identifica tres características que se hayan añadido en versiones recientes y explica su importancia

<a id="capítulo-2-sintaxis-básica"></a>
### Capítulo 2: Sintaxis básica

La sintaxis de un lenguaje de programación es el conjunto de reglas que definen cómo se deben combinar los símbolos y palabras clave para formar programas correctos.

Dominar la sintaxis básica de Dart es el primer paso para convertirse en un programador efectivo en este lenguaje. En este capítulo, exploraremos los elementos fundamentales de la sintaxis de Dart, desde la estructura básica de un programa hasta las construcciones de control de flujo.

#### 2.1 Estructura de un programa Dart

Todo programa Dart sigue una estructura básica que incluye elementos como el punto de entrada, comentarios, importaciones y declaraciones. Comprender esta estructura es esencial para escribir programas Dart correctos y bien organizados.

#### 2.1.1 Punto de entrada main()

En Dart, como en muchos otros lenguajes de programación, la ejecución de un programa comienza en una función especial llamada main() . Esta función sirve como punto de entrada y es obligatoria para cualquier programa Dart ejecutable.

La forma más simple de la función main() es:

void main() { // Código a ejecutar

10. 11.
12. 13.
14. 15.
16. 17.
18. 19.

```dart
print('Hola, mundo!');
}

```

La palabra clave void indica que la función no devuelve ningún valor. El cuerpo de la

```dart
función, encerrado entre llaves {} , contiene las instrucciones que se ejecutarán cuando

```

se inicie el programa.

La función main() también puede recibir argumentos de línea de comandos:

```dart
void main(List<String> arguments) {

print('Argumentos recibidos: $arguments');

if (arguments.isNotEmpty) {

print('Primer argumento: ${arguments[0]}');
}
}

```

En este caso, arguments es una lista de strings que contiene los argumentos pasados al programa cuando se ejecuta desde la línea de comandos:

dart run mi_programa.dart argumento1 argumento2

#### 2.1.2 Comentarios y documentación

Los comentarios son texto que el compilador ignora pero que resulta útil para los programadores. Dart admite tres tipos de comentarios:

Comentarios de una línea Se utilizan para comentarios breves y comienzan con // :

```dart
// Este es un comentario de una línea
int edad = 25; // También puede ir al final de una línea de

```

código Comentarios de múltiples líneas Se utilizan para comentarios más extensos y están delimitados por /* y */ :

/* Este es un comentario que abarca múltiples líneas de texto */

Comentarios de documentación Son especialmente útiles para generar documentación automática. Comienzan con /// para documentar lo que sigue o con /** y */ para bloques:

```dart
/// Esta función calcula el área de un círculo.
///
/// Recibe el [radio] del círculo y devuelve su área.
/// Lanza un [ArgumentError] si el radio es negativo.
double calcularAreaCirculo(double radio) {

if (radio < 0) {

throw ArgumentError('El radio no puede ser negativo');
}
return 3.14159 * radio * radio;
}

```

Dart incluye una herramienta llamada dartdoc que puede generar documentación HTML a partir de estos comentarios. Las convenciones para escribir buenos comentarios de documentación incluyen:

Comenzar con una descripción concisa Usar oraciones completas con puntuación adecuada Documentar todos los parámetros con [nombreParametro] Mencionar los valores de retorno y excepciones Proporcionar ejemplos de uso cuando sea apropiado

#### 2.1.3 Importación de bibliotecas

Dart organiza el código en bibliotecas (libraries) que pueden ser importadas para utilizar sus funcionalidades. Las importaciones se colocan al principio del archivo y utilizan la palabra clave import .

Importación de bibliotecas estándar

```dart
// Importa la biblioteca para operaciones de entrada/salida
import 'dart:io';

// Importa la biblioteca para trabajar con colecciones
import 'dart:collection';

// Importa la biblioteca para programación asíncrona
import 'dart:async';

```

Importación de paquetes externos

Para importar paquetes externos (definidos en el archivo pubspec.yaml ):

```dart
// Importa el paquete http para realizar solicitudes de red
import 'package:http/http.dart';

// Importa el paquete path para manipulación de rutas de

```

archivos

```dart
import 'package:path/path.dart';

```

Importación de archivos locales Para importar otros archivos Dart del mismo proyecto:

```dart
// Importa un archivo en el mismo directorio
import 'usuario.dart';

// Importa un archivo usando una ruta relativa
import '../modelos/producto.dart';

```

Importaciones con prefijos Para evitar conflictos de nombres, puedes usar prefijos:

```dart
// Importa dos bibliotecas que podrían tener clases con el mismo

```

nombre

```dart
import 'package:paquete1/biblioteca.dart' as p1;
import 'package:paquete2/biblioteca.dart' as p2;

void main() {

// Usa los prefijos para distinguir entre clases con el mismo

```

nombre

```dart
var objeto1 = p1.Clase();
var objeto2 = p2.Clase();
}

```

Importaciones parciales Puedes importar solo partes específicas de una biblioteca:

```dart
// Importa solo la clase File de dart:io
import 'dart:io' show File;

// Importa todo excepto la clase Socket
import 'dart:io' hide Socket;

```

#### 2.1.4 Declaraciones y ámbito

En Dart, las declaraciones definen elementos como variables, funciones y clases. El ámbito (scope) determina dónde son visibles y accesibles estos elementos.

Ámbito de nivel superior Las declaraciones en el nivel superior de un archivo Dart (fuera de cualquier clase o función) son accesibles en todo el archivo y, si se exportan, también en otros archivos que importen ese archivo:

```dart
// Variable de nivel superior
int contador = 0;

// Función de nivel superior
void incrementarContador() {

contador++;
}

// Clase de nivel superior
class Contador {

int valor = 0;

void incrementar() {

valor++;
}
}

```

Ámbito local Las variables declaradas dentro de funciones o bloques tienen un ámbito limitado a ese bloque:

```dart
void ejemploAmbito() {

// Variable con ámbito de función
var x = 10;

if (x > 5) {

// Variable con ámbito de bloque
var y = 20;
print(x + y); // Válido: x e y son accesibles aquí
}

// print(y); // Error: y no es accesible fuera del bloque if
}

```

Ámbito de clase

Las variables y métodos declarados en una clase tienen un ámbito que depende de sus modificadores de acceso:

```dart
class Ejemplo {

// Variable de instancia (accesible en toda la clase)
int valorPublico = 1;

// Variable privada (solo accesible dentro de la biblioteca)
int _valorPrivado = 2;

void metodoPublico() {

print(valorPublico);
print(_valorPrivado);
_metodoPrivado();
}

void _metodoPrivado() {

print('Este es un método privado');
}
}

```

En Dart, la privacidad se define a nivel de biblioteca, no de clase. Un identificador que comienza con guion bajo ( _ ) es privado para su biblioteca, no solo para su clase.

#### 2.2 Variables y constantes

Las variables son fundamentales en cualquier lenguaje de programación, ya que permiten almacenar y manipular datos. Dart ofrece varias formas de declarar variables, cada una con sus propias características y casos de uso.

#### 2.2.1 Declaración de variables

En Dart, existen múltiples formas de declarar variables, dependiendo de las necesidades específicas:

Usando var La palabra clave var permite que Dart infiera el tipo de la variable a partir del valor asignado:

```dart
var nombre = 'Carlos'; // Dart infiere que nombre es String
var edad = 30;
// Dart infiere que edad es int
var altura = 1.75;
// Dart infiere que altura es double

```

Una vez que el tipo se infiere, no puede cambiar:

```dart
var nombre = 'Carlos';
// nombre = 42; // Error: Un int no puede ser asignado a una

```

variable de tipo String Usando tipos específicos También puedes declarar variables especificando explícitamente su tipo:

```dart
String nombre = 'Carlos';
int edad = 30;
double altura = 1.75;
bool esEstudiante = true;

```

Usando dynamic Si necesitas una variable que pueda cambiar de tipo, puedes usar dynamic :

```dart
dynamic valor = 'Hola';
print(valor); // Hola

valor = 42;
print(valor); // 42

valor = true;
print(valor); // true

```

Sin embargo, el uso excesivo de dynamic reduce los beneficios del sistema de tipos estático de Dart y puede llevar a errores en tiempo de ejecución.

Inicialización tardía A veces, necesitas declarar una variable no nullable que se inicializará después de su declaración. Para estos casos, Dart proporciona la palabra clave late :

```dart
late String nombre;
// Código que eventualmente inicializará la variable
nombre = obtenerNombre();
print(nombre); // No hay error, aunque nombre se inicializó

```

después de su declaración late también tiene un efecto de inicialización perezosa (lazy initialization):

```dart
late String nombre = costosaOperacionParaObtenerNombre();
// La función no se ejecuta aquí, sino solo cuando nombre se usa

```

por primera vez print('Haciendo otras cosas...'); print(nombre); // Aquí es cuando se ejecuta costosaOperacionParaObtenerNombre()

#### 2.2.2 Constantes (const, final)

Dart ofrece dos formas de declarar variables inmutables: final y const .

final Una variable final solo puede ser asignada una vez y su valor no puede cambiar después:

```dart
final String nombre = 'Ana';
final apellido = 'García'; // El tipo se infiere como String

// nombre = 'María'; // Error: Una variable final no puede ser

```

reasignada Las variables final pueden ser inicializadas con valores que se conocen en tiempo de ejecución:

final ahora = DateTime.now(); // Valor determinado en tiempo de ejecución const Una variable const es una constante en tiempo de compilación. Su valor debe ser conocido en el momento de la compilación:

```dart
const pi = 3.14159;
const radio = 5;
const area = pi * radio * radio;

// const ahora = DateTime.now(); // Error: El valor de

```

DateTime.now() no se conoce en tiempo de compilación Las constantes son útiles para valores que nunca cambiarán, como configuraciones, valores matemáticos o cadenas de texto fijas.

Diferencias entre final y const

La principal diferencia es que const requiere un valor conocido en tiempo de compilación, mientras que final permite valores determinados en tiempo de ejecución:

```dart
// Válido para final y const
final a = 1;
const b = 1;

// Válido solo para final
final c = obtenerValor();
final d = DateTime.now();

// Válido para const (todos los valores son constantes en tiempo

```

de compilación)

```dart
const lista = [1, 2, 3];
const mapa = {'clave': 'valor'};

// Para crear objetos constantes más complejos
class Punto {

final int x;
final int y;

// Constructor constante
const Punto(this.x, this.y);
}

// Uso del constructor constante
const origen = Punto(0, 0);

```

#### 2.2.3 Inferencia de tipos

Dart tiene un potente sistema de inferencia de tipos que puede determinar el tipo de una variable basándose en el contexto y el valor asignado. Esto permite escribir código más conciso sin sacrificar la seguridad de tipos.

Inferencia básica

```dart
var nombre = 'Ana';
// Infiere String
var edad = 30;
// Infiere int
var altura = 1.75;
// Infiere double
var activo = true;
// Infiere bool
var colores = ['rojo', 'verde', 'azul']; // Infiere List<String>

```

Inferencia en funciones Dart también puede inferir tipos de retorno de funciones:

```dart
// El tipo de retorno (int) se infiere automáticamente
sumar(int a, int b) {

return a + b;
}

```

Sin embargo, es una buena práctica especificar explícitamente los tipos de retorno para mejorar la legibilidad y evitar confusiones:

```dart
int sumar(int a, int b) {

return a + b;
}

```

Inferencia en genéricos La inferencia de tipos también funciona con genéricos:

```dart
// Dart infiere que items es List<String>
var items = <String>[];

// Dart infiere que mapa es Map<String, int>
var mapa = {'uno': 1, 'dos': 2, 'tres': 3};

```

Cuándo evitar la inferencia Aunque la inferencia de tipos es conveniente, hay situaciones donde es mejor especificar los tipos explícitamente:

Cuando el tipo inferido no es el que deseas: ```dart // Sin tipo explícito, Dart

```dart
infiere int var numero = 42;

// Con tipo explícito, especificamos double double numero = 42; ```

```

En interfaces públicas (APIs) para mejorar la documentación: dart // Mejor con tipo explícito para documentación List<String>

```dart
obtenerNombres() { return ['Ana', 'Carlos', 'Elena']; }

```

Cuando el tipo no es obvio por el contexto: ```dart // El tipo no es obvio sin contexto var resultado = procesarDatos(); // Más claro con tipo explícito ProcessResult resultado = procesarDatos(); ```

1. 1.
2.

#### 2.3 Operadores

Los operadores son símbolos especiales que realizan operaciones específicas sobre uno, dos o tres operandos y devuelven un resultado. Dart proporciona una amplia variedad de operadores para diferentes propósitos.

#### 2.3.1 Operadores aritméticos

Los operadores aritméticos realizan operaciones matemáticas básicas:

Operador Descripción Ejemplo

+ Suma 5 + 3 → 8
- Resta 5 - 3 → 2
-expr Negación unaria -5 → -5

* Multiplicación 5 * 3 → 15
/ División (resultado double) 5 / 3 → 1.6666...

~/ División entera 5 ~/ 3 → 1 % Módulo (resto) 5 % 3 → 2 Ejemplos de uso:

```dart
int a = 10;
int b = 3;

print(a + b);
// 13
print(a - b);
// 7
print(a * b);
// 30
print(a / b);
// 3.3333...
print(a ~/ b); // 3
print(a % b);
// 1

// Incremento y decremento
int c = 5;
c++;
// c = c + 1
print(c);
// 6
c--;
// c = c - 1
print(c);
// 5

// Prefijo vs. postfijo
int d = 5;

```

```dart
print(++d);
// Incrementa primero, luego devuelve: 6
print(d+
+);
// Devuelve primero, luego incrementa: 6 (d ahora es 7)

```

#### 2.3.2 Operadores relacionales

Los operadores relacionales comparan dos expresiones y devuelven un valor booleano:

Operador Descripción Ejemplo == Igual a 5 == 3 → false != No igual a 5 != 3 → true > Mayor que 5 > 3 → true < Menor que 5 < 3 → false >= Mayor o igual que 5 >= 5 → true <= Menor o igual que 5 <= 3 → false Ejemplos de uso:

```dart
int a = 10;
int b = 5;

print(a == b); // false
print(a != b); // true
print(a > b);
// true
print(a < b);
// false
print(a >= b); // true
print(a <= b); // false

// Comparación de strings
String s1 = 'hola';
String s2 = 'hola';
String s3 = 'adios';

print(s1 == s2); // true
print(s1 == s3); // false

```

#### 2.3.3 Operadores lógicos

Los operadores lógicos trabajan con valores booleanos:

Operador Descripción Ejemplo && AND lógico true && false → false \|\| OR lógico true \|\| false → true ! NOT lógico !true → false Ejemplos de uso:

```dart
bool a = true;
bool b = false;

print(a && b); // false (ambos deben ser true)
print(a || b); // true (al menos uno debe ser true)
print(!a);
// false (negación de true)

// Evaluación de cortocircuito
bool c = a &&
funcionQueDevuelveBooleano(); // Si a es false, la función no se

```

ejecuta

```dart
// Uso práctico
int edad = 20;
bool tieneLicencia = true;

bool puedeConducir = edad >= 18 && tieneLicencia;
print(puedeConducir); // true

```

#### 2.3.4 Operadores de asignación

Los operadores de asignación asignan valores a variables:

Operador Descripción Ejemplo = Asignación básica a = 5 += Asignación con suma a += 3 equivale a a = a + 3 -= Asignación con resta a -= 3 equivale a a = a - 3 *= Asignación con multiplicación a *= 3 equivale a a = a * 3 /= Asignación con división a /= 3 equivale a a = a / 3

Operador Descripción Ejemplo ~/= Asignación con división entera a ~/= 3 equivale a a = a ~/ 3 %= Asignación con módulo a %= 3 equivale a a = a % 3 ??= Asignación si es nulo a ??= 5 (asigna 5 a a solo si a es nulo) Ejemplos de uso:

```dart
int a = 10;
a += 5;
// a = a + 5
print(a);
// 15

a -= 3;
// a = a - 3
print(a);
// 12

a *= 2;
// a = a * 2
print(a);
// 24

a ~/= 5;
// a = a ~/ 5
print(a);
// 4

// Asignación si es nulo
String? nombre;
nombre ??= 'Invitado';
print(nombre);
// Invitado

nombre ??= 'Otro nombre';
print(nombre);
// Sigue siendo Invitado, porque ya no era nulo

```

#### 2.3.5 Operadores de cascada

Los operadores de cascada ( .. ) permiten realizar múltiples operaciones en el mismo objeto sin repetir la referencia al objeto:

```dart
class Persona {

String nombre = '';
int edad = 0;

void presentarse() {

print('Hola, soy $nombre y tengo $edad años.');
}
}

```

```dart
void main() {

// Sin cascada
var persona = Persona();
persona.nombre = 'Ana';
persona.edad = 30;
persona.presentarse();

// Con cascada
var otraPersona = Persona()

```

..nombre = 'Carlos' ..edad = 25

```dart
..presentarse();

// Cascadas con métodos que devuelven valores
var resultado = obtenerObjeto()

```

..campo1 = 'valor' ..metodo1() ..campo2 = 42; } Las cascadas son especialmente útiles cuando se trabaja con interfaces fluidas (fluent interfaces) o cuando se necesita configurar un objeto con múltiples propiedades.

#### 2.3.6 Otros operadores importantes

Operador condicional (ternario) El operador ? : evalúa una condición y devuelve uno de dos valores:

condición ? expresión1 : expresión2

```dart
Si la condición es verdadera, se evalúa y devuelve expresión1 ; de lo contrario, se

```

evalúa y devuelve expresión2 .

```dart
int edad = 20;
String mensaje = edad >= 18 ? 'Es mayor de edad' : 'Es menor de
edad';
print(mensaje); // Es mayor de edad

```

Operador de acceso seguro El operador ?. proporciona acceso seguro a propiedades y métodos de objetos que podrían ser nulos:

```dart
class Usuario {

String? nombre;

```

```dart
void saludar() {

print('Hola, $nombre');
}
}

void main() {

Usuario? usuario;

// Sin operador de acceso seguro
// usuario.saludar(); // Error: usuario es nulo

// Con operador de acceso seguro
usuario?.saludar(); // No hace nada si usuario es nulo

```

String? nombreUsuario =

```dart
usuario?.nombre; // nombreUsuario será nulo
}

```

Operador si es nulo

```dart
El operador ?? devuelve el valor de la expresión de la izquierda si no es nulo; de lo

```

contrario, devuelve el valor de la derecha:

```dart
String? nombre;
String nombreMostrado = nombre ?? 'Invitado';
print(nombreMostrado); // Invitado

nombre = 'Ana';
nombreMostrado = nombre ?? 'Invitado';
print(nombreMostrado); // Ana

```

Operadores de tipo Dart proporciona operadores para trabajar con tipos:

is : Comprueba si un objeto es de un tipo específico is! : Comprueba si un objeto no es de un tipo específico as : Conversión de tipo (cast)

```dart
Object valor = 'Hola';

if (valor is String) {

// Dentro de este bloque, Dart sabe que valor es un String
print(valor.toUpperCase()); // HOLA
}

// Conversión explícita

```

```dart
String texto = valor as String;
print(texto.length); // 4

// Comprobación negativa
if (valor is! int) {

print('El valor no es un entero');
}

```

#### 2.4 Estructuras de control

Las estructuras de control determinan el flujo de ejecución de un programa. Dart proporciona las estructuras de control estándar que se encuentran en la mayoría de los lenguajes de programación, con algunas características adicionales que mejoran la legibilidad y expresividad del código.

#### 2.4.1 Condicionales (if-else, switch-case)

if-else La estructura if-else permite ejecutar diferentes bloques de código según una condición:

```dart
if (condición) {

// Código que se ejecuta si la condición es verdadera
} else {

// Código que se ejecuta si la condición es falsa
}

```

También puedes encadenar múltiples condiciones con else if :

```dart
int puntuacion = 85;

if (puntuacion >= 90) {

print('Sobresaliente');
} else if (puntuacion >= 80) {

print('Notable');
} else if (puntuacion >= 70) {

print('Bien');
} else if (puntuacion >= 60) {

print('Suficiente');
} else {

print('Insuficiente');
}

```

En Dart, la condición debe ser explícitamente un valor booleano. No se realiza conversión implícita de otros tipos a booleano:

```dart
var nombre = 'Ana';

// Esto NO funciona en Dart
// if (nombre) { ... }

// Forma correcta
if (nombre.isNotEmpty) {

print('El nombre está presente');
}

```

switch-case La estructura switch-case es útil cuando necesitas comparar una expresión con múltiples valores constantes:

```dart
String diaSemana = 'lunes';

switch (diaSemana) {

case 'lunes':

print('Inicio de semana');
break;
case 'martes':
case 'miércoles':
case 'jueves':

print('Mitad de semana');
break;
case 'viernes':

print('Fin de semana laboral');
break;
case 'sábado':
case 'domingo':

print('Fin de semana');
break;
default:

print('Día no válido');
}

```

En Dart, el break es obligatorio al final de cada caso, a menos que uses continue ,

```dart
throw o return . Esto evita el "fall-through" accidental que puede ocurrir en otros

```

lenguajes.

Dart 2.14 introdujo la palabra clave continue con etiquetas para casos de switch:

```dart
switch (diaSemana) {

case 'lunes':

print('Inicio de semana');
continue finDeSemana; // Salta al caso etiquetado

```

finDeSemana:

```dart
case 'viernes':

print('¡Casi fin de semana!');
break;
case 'sábado':
case 'domingo':

print('Fin de semana');
break;
default:

print('Mitad de semana');
}

```

#### 2.4.2 Bucles (for, while, do-while)

for El bucle for se utiliza cuando conoces de antemano el número de iteraciones:

```dart
// Bucle for tradicional
for (int i = 0; i < 5; i++) {

print(i); // Imprime 0, 1, 2, 3, 4
}

```

Dart también proporciona una variante for-in para iterar sobre colecciones:

```dart
// Bucle for-in para listas
List<String> frutas = ['manzana', 'banana', 'cereza'];
for (String fruta in frutas) {

print(fruta);
}

```

Y una variante forEach que utiliza una función de callback:

```dart
// forEach con función anónima
frutas.forEach((fruta) {

print(fruta);
});

// forEach con función de flecha
frutas.forEach((fruta) => print(fruta));

```

while El bucle while ejecuta un bloque de código mientras una condición sea verdadera:

```dart
int contador = 0;
while (contador < 5) {

print(contador);
contador++;
}

```

Es importante asegurarse de que la condición eventualmente se vuelva falsa para evitar bucles infinitos.

do-while Similar a while , pero garantiza que el bloque de código se ejecute al menos una vez:

```dart
int contador = 0;
do {

print(contador);
contador++;
} while (contador < 5);

```

La diferencia clave es que en un bucle do-while , la condición se evalúa después de ejecutar el bloque de código, no antes.

#### 2.4.3 Control de flujo (break, continue)

break La instrucción break termina el bucle más interno en el que se encuentra:

```dart
for (int i = 0; i < 10; i++) {

if (i == 5) {

break; // Sale del bucle cuando i es 5
}
print(i); // Imprime 0, 1, 2, 3, 4
}

```

continue La instrucción continue salta a la siguiente iteración del bucle más interno:

```dart
for (int i = 0; i < 5; i++) {

if (i == 2) {

```

```dart
continue; // Salta esta iteración cuando i es 2
}
print(i); // Imprime 0, 1, 3, 4
}

```

Etiquetas Dart permite etiquetar bucles y usar break o continue con estas etiquetas para controlar bucles anidados:

exteriorLoop:

```dart
for (int i = 0; i < 3; i++) {

for (int j = 0; j < 3; j++) {

if (i == 1 && j == 1) {

break exteriorLoop; // Sale del bucle exterior
}
print('$i, $j');
}
}

```

#### 2.4.4 Expresiones condicionales

Dart ofrece formas concisas de escribir expresiones condicionales:

Operador ternario condición ? expresión1 : expresión2 Ejemplo:

```dart
int edad = 20;
String estado = edad >= 18 ? 'adulto' : 'menor';

```

Operador si es nulo expresión1 ?? expresión2 Devuelve expresión1 si no es nula, de lo contrario devuelve expresión2 :

String? nombre; String nombreMostrado = nombre ?? 'Invitado'; Asignación si es nulo

variable ??= valor Asigna valor a variable solo si variable es nula:

```dart
String? nombre;
nombre ??= 'Invitado'; // nombre ahora es 'Invitado'

```

Acceso condicional a miembros objeto?.miembro Accede a miembro solo si objeto no es nulo:

Usuario? usuario; String? nombre = usuario?.nombre; // nombre será null si usuario es null Ejercicios - Capítulo 2 Variables y tipos Declara variables de diferentes tipos (int, double, String, bool) Utiliza inferencia de tipos con var Crea constantes con final y const Experimenta con conversiones entre tipos Operadores Escribe expresiones que utilicen operadores aritméticos, relacionales y lógicos Utiliza operadores de asignación compuesta Implementa un ejemplo que use el operador de cascada Crea expresiones con operadores condicionales Estructuras de control Escribe un programa que use if-else para clasificar un número (positivo, negativo, cero) Implementa un switch-case para los días de la semana Crea un bucle for que imprima los primeros 10 números pares Utiliza while para sumar números hasta que se alcance un valor específico

1. 2.
3. 4.
5. 6.
7. 8.
9. 10.
11. 12.
13. 14.
15.

Programa completo Escribe un programa que solicite al usuario un número y determine si es primo Utiliza comentarios de documentación apropiados Implementa manejo de errores básico Organiza el código en funciones Desafío Crea un programa que genere un patrón de asteriscos en forma de triángulo Permite que el usuario especifique la altura del triángulo Implementa al menos dos versiones: una con bucles anidados y otra con manipulación de strings

<a id="capítulo-3-tipos-de-datos"></a>
### Capítulo 3: Tipos de datos

Los tipos de datos son fundamentales en cualquier lenguaje de programación, ya que definen qué tipo de información puede almacenarse en una variable y qué operaciones pueden realizarse con ella. Dart, como lenguaje de tipado estático, proporciona un sistema de tipos robusto que ayuda a detectar errores en tiempo de compilación y mejora el rendimiento del código.

En este capítulo, exploraremos en detalle los diferentes tipos de datos disponibles en Dart, desde los tipos básicos hasta las estructuras de datos más complejas.

#### 3.1 Tipos básicos

Dart incluye varios tipos de datos básicos que sirven como bloques de construcción para estructuras más complejas. Estos tipos básicos son inmutables, lo que significa que sus valores no pueden cambiar una vez creados.

#### 3.1.1 Números (int, double)

Dart proporciona dos tipos para representar números:

int El tipo int representa números enteros sin parte decimal. En Dart, los enteros son de precisión arbitraria, lo que significa que pueden ser tan grandes como lo permita la memoria disponible.

int edad = 30; int poblacionMundial = 7900000000;

16. 17.
18. 19.
20. 21.
22. 23.
24.

```dart
int negativo = -42;

// Literales enteros
int decimal = 42;
// Base 10
int hexadecimal = 0x1A; // Base 16 (equivale a 26 en decimal)
int octal = 0o52;
// Base 8 (equivale a 42 en decimal)
int binario = 0b101010; // Base 2 (equivale a 42 en decimal)

```

double El tipo double representa números de punto flotante, es decir, números que pueden tener parte decimal. Dart implementa el estándar IEEE 754 para números de punto flotante de doble precisión.

```dart
double altura = 1.75;
double temperatura = -10.5;
double pequeño = 1.2e-10; // Notación científica: 1.2 × 10^-10

// Literales de punto flotante
double pi = 3.14159;
double e = 2.71828;

```

Operaciones con números Dart proporciona operadores estándar para trabajar con números:

```dart
int a = 10;
int b = 3;

print(a + b);
// 13 (suma)
print(a - b);
// 7 (resta)
print(a * b);
// 30 (multiplicación)
print(a / b);
// 3.3333... (división, devuelve double)
print(a ~/ b); // 3 (división entera, devuelve int)
print(a % b);
// 1 (módulo, resto de la división)

```

Conversión entre tipos numéricos Para convertir entre int y double :

```dart
// De int a double
int entero = 42;
double decimal = entero.toDouble();

// De double a int
double pi = 3.14159;

```

```dart
int piRedondeado = pi.round(); // 3 (redondeo al entero más

```

cercano)

```dart
int piTruncado = pi.truncate(); // 3 (truncamiento, elimina la

```

parte decimal)

```dart
int piHaciaArriba = pi.ceil(); // 4 (redondeo hacia arriba)
int piHaciaAbajo = pi.floor(); // 3 (redondeo hacia abajo)

```

Biblioteca dart:math Para operaciones matemáticas más avanzadas, Dart proporciona la biblioteca dart:math :

```dart
import 'dart:math';

void main() {

// Constantes matemáticas
print(pi);
// 3.141592653589793
print(e);
// 2.718281828459045

// Funciones matemáticas
print(sqrt(25));
// 5.0 (raíz cuadrada)
print(pow(2, 3));
// 8.0 (potencia)
print(max(5, 10)); // 10 (máximo)
print(min(5, 10)); // 5 (mínimo)

// Funciones trigonométricas
print(sin(pi / 2)); // 1.0
print(cos(pi));
// -1.0

// Números aleatorios
Random random = Random();
print(random.nextInt(100)); // Entero aleatorio entre 0 y 99
print(random.nextDouble()); // Double aleatorio entre 0.0 y

```

1.0

```dart
print(random.nextBool());
// Boolean aleatorio (true o

```

false) }

#### 3.1.2 Strings

En Dart, el tipo String representa una secuencia de caracteres Unicode. Las cadenas son inmutables, lo que significa que una vez creadas, no pueden ser modificadas.

Creación de strings Dart permite crear strings utilizando comillas simples o dobles:

```dart
String nombre = 'Ana';
String apellido = "García";

```

Para strings multilínea, se utilizan triples comillas:

```dart
String poema = '''

```

Caminante, son tus huellas

```dart
el camino y nada más;

```

Caminante, no hay camino, se hace camino al andar.

```dart
''';

String codigo = """
void main() {
print('Hola, mundo!');
}
""";

```

Interpolación de strings Dart facilita la inserción de valores en strings mediante la interpolación:

```dart
String nombre = 'Ana';
int edad = 30;

// Interpolación simple
String mensaje = 'Hola, $nombre. Tienes $edad años.';

// Interpolación con expresiones
String mensaje2 = 'El año que viene tendrás ${edad + 1} años.';

// Interpolación con objetos
class Persona {

String nombre;
Persona(this.nombre);

@override
String toString() => 'Persona: $nombre';
}

Persona persona = Persona('Carlos');
print('Información: $persona'); // Información: Persona: Carlos

```

Concatenación de strings Hay varias formas de concatenar strings en Dart:

```dart
String nombre = 'Ana';
String apellido = 'García';

// Usando el operador +
String nombreCompleto = nombre + ' ' + apellido;

// Usando interpolación (más eficiente)
String nombreCompleto2 = '$nombre $apellido';

// Usando StringBuffer (más eficiente para múltiples

```

concatenaciones)

```dart
StringBuffer buffer = StringBuffer();
buffer.write(nombre);
buffer.write(' ');
buffer.write(apellido);
String nombreCompleto3 = buffer.toString();

```

Operaciones comunes con strings Dart proporciona numerosos métodos para trabajar con strings:

```dart
String texto = 'Dart es un lenguaje de programación moderno';

// Longitud
print(texto.length); // 45

// Acceso a caracteres individuales
print(texto[0]); // 'D'

// Subcadenas
print(texto.substring(0, 4)); // 'Dart'

// Búsqueda
print(texto.contains('lenguaje')); // true
print(texto.indexOf('un')); // 8
print(texto.lastIndexOf('a')); // 41

// Reemplazo
print(texto.replaceAll('Dart', 'Flutter')); // 'Flutter es un

```

lenguaje de programación moderno'

```dart
// División
List<String> palabras = texto.split(' ');
print(palabras); // [Dart, es, un, lenguaje, de, programación,

```

moderno]

```dart
// Transformación
print(texto.toUpperCase()); // 'DART ES UN LENGUAJE DE

```

PROGRAMACIÓN MODERNO'

```dart
print(texto.toLowerCase()); // 'dart es un lenguaje de

```

programación moderno'

```dart
// Eliminación de espacios
String textoConEspacios = ' Hola ';
print(textoConEspacios.trim()); // 'Hola'
print(textoConEspacios.trimLeft()); // 'Hola '
print(textoConEspacios.trimRight()); // ' Hola'

// Verificación
print(texto.startsWith('Dart')); // true
print(texto.endsWith('moderno')); // true
print(texto.isEmpty); // false
print(''.isEmpty); // true
print(texto.isNotEmpty); // true

```

Strings sin formato (raw strings) Para evitar la interpretación de secuencias de escape, puedes usar strings sin formato (raw strings) añadiendo r antes de las comillas:

String ruta = 'C:\\Documentos\\archivo.txt'; // Con escape: \\ se interpreta como \ String rutaSinFormato = r'C:\Documentos\archivo.txt'; // Sin escape: \ se mantiene como \

#### 3.1.3 Booleanos

El tipo bool en Dart representa valores booleanos, que pueden ser true (verdadero) o false (falso). Los booleanos son fundamentales para expresiones condicionales y lógica de control.

Declaración de booleanos

```dart
bool esActivo = true;
bool esMayorDeEdad = false;

```

Operadores lógicos Dart proporciona los operadores lógicos estándar para trabajar con booleanos:

```dart
bool a = true;
bool b = false;

print(a && b); // false (AND lógico)

```

```dart
print(a || b); // true (OR lógico)
print(!a);
// false (NOT lógico)

```

Operadores de comparación Los operadores de comparación devuelven valores booleanos:

```dart
int x = 5;
int y = 10;

print(x == y); // false (igualdad)
print(x != y); // true (desigualdad)
print(x < y);
// true (menor que)
print(x > y);
// false (mayor que)
print(x <= y); // true (menor o igual que)
print(x >= y); // false (mayor o igual que)

```

Expresiones condicionales Los valores booleanos son esenciales en expresiones condicionales:

```dart
int edad = 20;
bool esMayorDeEdad = edad >= 18;

if (esMayorDeEdad) {

print('Es mayor de edad');
} else {

print('Es menor de edad');
}

// Operador ternario
String mensaje = esMayorDeEdad ? 'Mayor de edad' : 'Menor de
edad';

```

Evaluación estricta A diferencia de algunos lenguajes como JavaScript, Dart no realiza conversiones implícitas a booleanos. Las condiciones deben ser explícitamente booleanas:

```dart
// Esto NO funciona en Dart
// if (1) { ... }
// if ('texto') { ... }

// Forma correcta
if (1 != 0) { ... }
if ('texto'.isNotEmpty) { ... }

```

#### 3.1.4 Runes y symbols

Runes Las runes en Dart son enteros que representan puntos de código Unicode. Permiten trabajar con caracteres que no están en el conjunto básico de caracteres ASCII, como emojis y caracteres de otros idiomas.

```dart
String emoji = '😀'

;
print(emoji.runes); // (128512)

// Acceso a runes individuales
for (var rune in emoji.runes) {

print(rune); // 128512
}

// Conversión de rune a string
print(String.fromCharCode(128512)); // 😀

// Trabajando con múltiples runes
Runes runes = Runes('\u2665 \u{1f605} \u{1f60e}');
print(String.fromCharCodes(runes)); // ♥ 😅 😎

```

Symbols Los symbols en Dart son identificadores que se utilizan principalmente en la reflexión y metaprogramación. Representan nombres de operadores, identificadores o métodos.

```dart
// Creación de un symbol
Symbol s = #nombre;

// Uso común en reflexión (ejemplo simplificado)
class Persona {

String nombre = 'Ana';

void saludar() {

print('Hola, soy $nombre');
}
}

void main() {

Symbol metodo = #saludar;
// En un contexto real de reflexión, se usaría para invocar

```

dinámicamente el método }

Los symbols son útiles en escenarios avanzados como la generación de código, la serialización y la reflexión, pero su uso en código cotidiano es limitado.

#### 3.2 Tipos de colección

Dart proporciona varias clases de colección integradas para almacenar y manipular grupos de objetos. Las colecciones más comunes son listas, sets y mapas.

#### 3.2.1 Listas

Una lista en Dart es una colección ordenada de objetos. Es similar a los arrays o vectores en otros lenguajes. Las listas pueden contener elementos de cualquier tipo, aunque es una buena práctica usar listas de un solo tipo.

Creación de listas

```dart
// Lista con tipo explícito
List<String> frutas = ['manzana', 'banana', 'cereza'];

// Lista con inferencia de tipo
var numeros = [1, 2, 3, 4, 5];

// Lista vacía
List<int> listaVacia = [];
var otraListaVacia = <String>[];

// Lista con tamaño fijo
List<int> listaFija = List.filled(5, 0); // [0, 0, 0, 0, 0]

// Lista generada
List<int> cuadrados = List.generate(5, (index) => index *
index); // [0, 1, 4, 9, 16]

```

Acceso a elementos

```dart
List<String> frutas = ['manzana', 'banana', 'cereza'];

// Acceso por índice
print(frutas[0]); // manzana
print(frutas[1]); // banana

// Modificación de elementos
frutas[1] = 'pera';
print(frutas); // [manzana, pera, cereza]

// Propiedades útiles
print(frutas.length); // 3

```

```dart
print(frutas.first);
// manzana
print(frutas.last);
// cereza
print(frutas.isEmpty); // false
print(frutas.isNotEmpty); // true

```

Métodos comunes

```dart
List<String> frutas = ['manzana', 'banana'];

// Añadir elementos
frutas.add('cereza');
print(frutas); // [manzana, banana, cereza]

frutas.addAll(['uva', 'naranja']);
print(frutas); // [manzana, banana, cereza, uva, naranja]

// Insertar elementos
frutas.insert(1, 'kiwi');
print(frutas); // [manzana, kiwi, banana, cereza, uva, naranja]

// Eliminar elementos
frutas.remove('kiwi');
print(frutas); // [manzana, banana, cereza, uva, naranja]

frutas.removeAt(2);
print(frutas); // [manzana, banana, uva, naranja]

// Encontrar elementos
print(frutas.indexOf('uva')); // 2
print(frutas.contains('manzana')); // true

// Ordenar
frutas.sort();
print(frutas); // [banana, manzana, naranja, uva]

// Filtrar
var frutasConA = frutas.where((fruta) =>
fruta.contains('a')).toList();
print(frutasConA); // [banana, manzana, naranja, uva]

// Transformar
var frutasMayusculas = frutas.map((fruta) =>
fruta.toUpperCase()).toList();
print(frutasMayusculas); // [BANANA, MANZANA, NARANJA, UVA]

```

Listas inmutables Para crear una lista inmutable (que no puede ser modificada):

```dart
List<String> frutasInmutables = const ['manzana', 'banana',
'cereza'];
// frutasInmutables.add('uva'); // Error: No se puede modificar

```

una lista constante Operador spread El operador spread ( ... ) permite insertar todos los elementos de una lista en otra:

```dart
List<int> lista1 = [1, 2, 3];
List<int> lista2 = [0, ...lista1, 4];
print(lista2); // [0, 1, 2, 3, 4]

// Operador spread nulo
List<int>? listaNula;
List<int> lista3 = [0, ...?listaNula, 4];
print(lista3); // [0, 4]

```

Collection if y collection for Dart permite usar condicionales y bucles dentro de literales de colección:

```dart
bool incluirManzanas = true;
List<String> frutas = [

```

'banana', 'naranja',

```dart
if (incluirManzanas) 'manzana',
];
print(frutas); // [banana, naranja, manzana]

List<int> cuadrados = [

for (var i = 1; i <= 5; i++) i * i
];
print(cuadrados); // [1, 4, 9, 16, 25]

```

#### 3.2.2 Sets

Un set en Dart es una colección no ordenada de elementos únicos. Es útil cuando necesitas almacenar elementos sin duplicados y no te importa el orden.

Creación de sets

```dart
// Set con tipo explícito
Set<String> colores = {'rojo', 'verde', 'azul'};

// Set con inferencia de tipo

```

```dart
var numeros = {1, 2, 3, 4, 5};

// Set vacío
Set<int> setVacio = {};
var otroSetVacio = <String>{};

// Nota: {} sin tipo crea un Map vacío, no un Set
var estoEsUnMap = {}; // Map<dynamic, dynamic>, no un Set

```

Operaciones comunes

```dart
Set<String> colores = {'rojo', 'verde', 'azul'};

// Añadir elementos
colores.add('amarillo');
print(colores); // {rojo, verde, azul, amarillo}

// Los duplicados son ignorados
colores.add('rojo');
print(colores); // {rojo, verde, azul, amarillo}

// Eliminar elementos
colores.remove('verde');
print(colores); // {rojo, azul, amarillo}

// Verificar elementos
print(colores.contains('azul')); // true
print(colores.length); // 3

// Operaciones de conjunto
Set<String> coloresPrimarios = {'rojo', 'azul', 'amarillo'};
Set<String> coloresSecundarios = {'verde', 'naranja', 'morado'};

// Unión
var todosLosColores =
coloresPrimarios.union(coloresSecundarios);
print(todosLosColores); // {rojo, azul, amarillo, verde,
naranja, morado}

// Intersección
var coloresComunes = coloresPrimarios.intersection(colores);
print(coloresComunes); // {rojo, azul, amarillo}

// Diferencia
var coloresDiferentes = coloresPrimarios.difference(colores);
print(coloresDiferentes); // {}

```

Sets inmutables

Para crear un set inmutable:

Set<String> coloresInmutables = const {'rojo', 'verde', 'azul'}; // coloresInmutables.add('amarillo'); // Error: No se puede modificar un set constante

#### 3.2.3 Mapas

Un mapa en Dart es una colección de pares clave-valor, donde cada clave es única. Es similar a los diccionarios, objetos JSON o tablas hash en otros lenguajes.

Creación de mapas

```dart
// Mapa con tipos explícitos
Map<String, int> edades = {

```

'Ana': 30, 'Carlos': 25, 'Elena': 28,

```dart
};

// Mapa con inferencia de tipo
var calificaciones = {

```

'Matemáticas': 90, 'Historia': 85, 'Ciencias': 95,

```dart
};

// Mapa vacío
Map<String, double> mapaVacio = {};
var otroMapaVacio = <String, bool>{};

// Creación con constructor
var frutas = Map<String, String>();
frutas['a'] = 'manzana';
frutas['b'] = 'banana';

```

Acceso y modificación

```dart
Map<String, int> edades = {'Ana': 30, 'Carlos': 25, 'Elena':
28};

// Acceso por clave
print(edades['Ana']); // 30

// Si la clave no existe, devuelve null
print(edades['Juan']); // null

```

```dart
// Acceso seguro con valor por defecto
print(edades['Juan'] ?? 0); // 0

// Modificación de valores
edades['Carlos'] = 26;
print(edades); // {Ana: 30, Carlos: 26, Elena: 28}

// Añadir nuevos pares
edades['Juan'] = 22;
print(edades); // {Ana: 30, Carlos: 26, Elena: 28, Juan: 22}

// Eliminar pares
edades.remove('Elena');
print(edades); // {Ana: 30, Carlos: 26, Juan: 22}

```

Propiedades y métodos útiles

```dart
Map<String, int> edades = {'Ana': 30, 'Carlos': 25, 'Elena':
28};

// Propiedades
print(edades.length); // 3
print(edades.isEmpty); // false
print(edades.isNotEmpty); // true

// Obtener todas las claves
print(edades.keys); // (Ana, Carlos, Elena)
print(edades.keys.toList()); // [Ana, Carlos, Elena]

// Obtener todos los valores
print(edades.values); // (30, 25, 28)
print(edades.values.toList()); // [30, 25, 28]

// Verificar si una clave existe
print(edades.containsKey('Ana')); // true
print(edades.containsKey('Juan')); // false

// Verificar si un valor existe
print(edades.containsValue(25)); // true
print(edades.containsValue(40)); // false

// Iterar sobre el mapa
edades.forEach((nombre, edad) {

print('$nombre tiene $edad años');
});

// Transformar el mapa
var nombresConEdad = edades.map((nombre, edad) {

return MapEntry(nombre, '$nombre ($edad años)');
});

```

```dart
print(nombresConEdad); // {Ana: Ana (30 años), Carlos: Carlos
(25 años), Elena: Elena (28 años)}

```

Mapas inmutables Para crear un mapa inmutable:

```dart
Map<String, int> edadesInmutables = const {

```

'Ana': 30, 'Carlos': 25, 'Elena': 28, }; // edadesInmutables['Juan'] = 22; // Error: No se puede modificar un mapa constante

#### 3.3 Tipos especiales

Además de los tipos básicos y las colecciones, Dart incluye algunos tipos especiales que son importantes para comprender completamente el sistema de tipos del lenguaje.

3.3.1 dynamic El tipo dynamic indica que una variable puede contener cualquier tipo de valor y que este tipo puede cambiar en tiempo de ejecución. Es similar a la tipificación dinámica en lenguajes como JavaScript o Python.

```dart
dynamic valor = 'Hola';
print(valor.length); // 4 (String tiene la propiedad length)

valor = 42;
// print(valor.length); // Error en tiempo de ejecución: int no

```

tiene la propiedad length valor = [1, 2, 3]; print(valor.length); // 3 (List tiene la propiedad length) Cuándo usar dynamic El tipo dynamic debe usarse con precaución, ya que reduce los beneficios del sistema de tipos estático de Dart. Sin embargo, hay situaciones donde puede ser útil:

Cuando se trabaja con datos JSON o formatos similares donde la estructura no se conoce de antemano.

Cuando se interactúa con código JavaScript a través de interoperabilidad.

1. 2.
Cuando se implementan ciertos patrones de diseño que requieren tipado dinámico.

```dart
// Ejemplo con JSON
import 'dart:convert';

void main() {

String jsonString = '{"nombre": "Ana", "edad": 30, "activo":
true}';

dynamic datos = jsonDecode(jsonString);

print(datos['nombre']); // Ana
print(datos['edad']);
// 30
print(datos['activo']); // true
}

```

#### 3.3.2 Object

El tipo Object es la superclase de todas las clases en Dart (excepto Null en modo null safety). A diferencia de dynamic , una variable de tipo Object puede contener cualquier valor, pero el tipo de la variable sigue siendo Object .

```dart
Object valor = 'Hola';
// print(valor.length); // Error en tiempo de compilación:

```

Object no tiene la propiedad length

```dart
// Es necesario hacer un cast explícito
print((valor as String).length); // 4

valor = 42;
print(valor); // 42

```

Diferencia entre Object y dynamic La principal diferencia entre Object y dynamic es que con Object , el compilador verifica que solo se utilicen métodos y propiedades disponibles en la clase Object , mientras que con dynamic , el compilador no realiza estas verificaciones.

```dart
dynamic d = 'string';
d.nonExistentMethod(); // No hay error en tiempo de compilación,

```

pero fallará en tiempo de ejecución Object o = 'string'; // o.nonExistentMethod(); // Error en tiempo de compilación 3.

#### 3.3.3 Null y null safety

Dart 2.12 introdujo "null safety" (seguridad contra nulos), una característica que ayuda a prevenir errores relacionados con valores nulos. Con null safety, las variables no pueden contener el valor null a menos que se declaren explícitamente como anulables.

Tipos no anulables y anulables Por defecto, los tipos en Dart son no anulables:

```dart
String nombre = 'Ana'; // No puede ser null
int edad = 30;
// No puede ser null
bool activo = true;
// No puede ser null

// nombre = null; // Error: No se puede asignar null a una

```

variable no anulable Para permitir valores nulos, se añade ? al tipo:

```dart
String? nombre = 'Ana'; // Puede ser null
nombre = null;
// Válido

int? edad;
// Inicializado como null
print(edad);
// null

```

Operador de aserción no nulo El operador ! (aserción no nula) le dice al compilador que una expresión no es nula, incluso si el tipo es anulable:

```dart
String? nombre = obtenerNombre();
// String longitud = nombre.length; // Error: nombre podría ser

```

null // Usando el operador de aserción no nulo String longitud = nombre!.length; // Si nombre es null, lanzará una excepción

Operador de acceso seguro El operador ?. (acceso seguro) permite acceder a propiedades o métodos solo si el objeto no es nulo:

String? nombre = obtenerNombre(); int? longitud = nombre?.length; // Si nombre es null, longitud será null

Operador si es nulo El operador ?? (si es nulo) proporciona un valor alternativo cuando una expresión es nula:

```dart
String? nombre = obtenerNombre();
String nombreMostrado = nombre ?? 'Invitado';

```

Inicialización tardía La palabra clave late permite declarar variables no anulables que se inicializarán después de su declaración:

```dart
class Usuario {

late String nombre; // No es anulable, pero se inicializará

```

más tarde

```dart
void establecerNombre(String valor) {

nombre = valor;
}

void saludar() {

print('Hola, $nombre'); // Error si nombre no ha sido

```

inicializado } } Beneficios de Null Safety Menos errores: Previene los errores de referencia nula en tiempo de compilación.

Código más claro: Hace explícito qué valores pueden ser nulos.

Mejor rendimiento: Permite optimizaciones del compilador al saber qué valores nunca serán nulos.

Mejor interoperabilidad: Facilita la integración con otros lenguajes y sistemas.

#### 3.4 Conversión entre tipos

La conversión entre tipos es una operación común en la programación. Dart proporciona varias formas de convertir valores de un tipo a otro.

1. 2.
3. 4.

#### 3.4.1 Conversiones explícitas e implícitas

Conversiones implícitas Dart tiene reglas estrictas sobre las conversiones implícitas. A diferencia de algunos lenguajes, Dart no realiza muchas conversiones automáticas:

```dart
int entero = 42;
// double decimal = entero; // Error: Un int no puede ser

```

asignado a un double

```dart
// Esto funciona porque Object es un supertipo de int
Object objeto = entero;

```

Conversiones explícitas Para convertir entre tipos, generalmente se utilizan métodos específicos o constructores:

```dart
// De int a double
int entero = 42;
double decimal = entero.toDouble();

// De double a int
double pi = 3.14159;
int piEntero = pi.toInt(); // 3 (trunca la parte decimal)

// De string a número
String numeroTexto = '42';
int numero = int.parse(numeroTexto);
double decimal = double.parse('3.14');

// De número a string
String textoEntero = 42.toString();
String textoDecimal = 3.14.toString();
String textoFormateado = 3.14159.toStringAsFixed(2); // '3.14'

```

Manejo de errores en conversiones Cuando una conversión puede fallar, es importante manejar los posibles errores:

```dart
String textoNoNumerico = 'abc';

// Usando try-catch
try {

int numero = int.parse(textoNoNumerico);
print(numero);
} catch (e) {

```

```dart
print('Error de conversión: $e');
}

// Usando tryParse (devuelve null si falla)
int? numero = int.tryParse(textoNoNumerico);
print(numero ?? 'No es un número válido');

```

#### 3.4.2 Operadores de tipo (is, as)

Dart proporciona operadores para trabajar con tipos en tiempo de ejecución.

Operador is El operador is verifica si un objeto es de un tipo específico:

```dart
Object valor = 'Hola';

if (valor is String) {

print('Es un String de longitud ${valor.length}');
} else if (valor is int) {

print('Es un entero con valor $valor');
} else {

print('Es otro tipo');
}

```

Dart realiza una promoción de tipo automática dentro del bloque if cuando se usa el operador is . Esto significa que dentro del bloque, la variable se trata como si fuera del tipo verificado.

Operador is!

El operador is! verifica si un objeto NO es de un tipo específico:

```dart
Object valor = 42;

if (valor is! String) {

print('No es un String');
}

```

Operador as El operador as realiza una conversión de tipo (cast) y lanza una excepción si la conversión no es válida:

```dart
Object valor = 'Hola';

```

```dart
// Cast seguro (sabemos que valor es un String)
String texto = valor as String;
print(texto.toUpperCase()); // HOLA

// Cast inseguro
// int numero = valor as int; // Error: String no puede ser

```

convertido a int Cast condicional Para realizar un cast de forma segura, se puede combinar con el operador is :

```dart
Object valor = obtenerValor();

if (valor is String) {

String texto = valor; // Promoción automática de tipo
print(texto.toUpperCase());
}

```

Ejercicios - Capítulo 3 Tipos básicos Crea variables de cada tipo básico (int, double, String, bool) Realiza operaciones aritméticas con números Experimenta con la interpolación de strings Utiliza operadores lógicos con booleanos Listas y colecciones Crea una lista de strings y realiza operaciones como añadir, eliminar y buscar elementos Implementa un programa que elimine duplicados de una lista utilizando un Set Crea un mapa que asocie nombres de países con sus capitales Utiliza los métodos map, where y reduce con una lista de números Null Safety Declara variables anulables y no anulables Utiliza los operadores ?. , ! y ?? en diferentes escenarios Implementa una función que maneje valores potencialmente nulos de forma segura Experimenta con la palabra clave late

1. 2.
3. 4.
5. 6.
7. 8.
9. 10.
11. 12.
13. 14.
15.

Conversión entre tipos Convierte entre diferentes tipos numéricos Parsea strings a números y maneja posibles errores Utiliza los operadores is y as para trabajar con tipos dinámicos Implementa una función que acepte cualquier tipo y devuelva una representación en string Desafío Crea un programa que lea una lista de datos mixtos (números, strings, booleanos) Clasifica los elementos por tipo y realiza operaciones específicas para cada tipo Implementa un sistema de manejo de errores robusto Presenta los resultados de forma clara y organizada

<a id="capítulo-4-funciones"></a>
### Capítulo 4: Funciones

Las funciones son bloques de código reutilizables que realizan una tarea específica. En Dart, las funciones son ciudadanos de primera clase, lo que significa que pueden ser asignadas a variables, pasadas como argumentos a otras funciones y devueltas como resultados de otras funciones. Este capítulo explora en detalle cómo declarar y utilizar funciones en Dart, desde los conceptos básicos hasta técnicas más avanzadas.

#### 4.1 Declaración y uso de funciones

Las funciones en Dart siguen una sintaxis clara y consistente que facilita su declaración y uso.

#### 4.1.1 Sintaxis básica

La estructura básica de una función en Dart es la siguiente:

tipoDeRetorno nombreDeFuncion(tipoParametro1 parametro1,

```dart
tipoParametro2 parametro2) {

// Cuerpo de la función
return valorDeRetorno;
}

```

Ejemplos de funciones simples:

```dart
// Función que suma dos números y devuelve el resultado
int sumar(int a, int b) {

return a + b;

```

16. 17.
18. 19.
20. 21.
22. 23.
24. 25.

```dart
}

// Función que verifica si un número es par
bool esPar(int numero) {

return numero % 2 == 0;
}

// Función que no devuelve valor (void)
void saludar(String nombre) {

print('¡Hola, $nombre!');
}

```

Llamada a funciones Para invocar una función, se utiliza su nombre seguido de paréntesis que contienen los argumentos:

```dart
void main() {

int resultado = sumar(5, 3);
print(resultado); // 8

bool esNumeroPar = esPar(6);
print(esNumeroPar); // true

saludar('Ana'); // ¡Hola, Ana!
}

```

Funciones con tipo de retorno inferido Dart puede inferir el tipo de retorno de una función, aunque es una buena práctica especificarlo explícitamente:

```dart
// El tipo de retorno (int) se infiere automáticamente
sumar(int a, int b) {

return a + b;
}

// Mejor práctica: especificar el tipo de retorno
int sumar(int a, int b) {

return a + b;
}

```

Funciones de una sola expresión Para funciones que consisten en una sola expresión, Dart ofrece una sintaxis abreviada usando la notación de flecha ( => ):

```dart
// Función tradicional
int cuadrado(int n) {

return n * n;
}

// Función de flecha equivalente
int cuadrado(int n) => n * n;

// Otro ejemplo
bool esMayorDeEdad(int edad) => edad >= 18;

```

#### 4.1.2 Parámetros posicionales y nombrados

Dart ofrece dos tipos principales de parámetros: posicionales y nombrados.

Parámetros posicionales Los parámetros posicionales se especifican por su posición en la lista de argumentos:

```dart
// Parámetros posicionales obligatorios
String obtenerNombreCompleto(String nombre, String apellido) {

return '$nombre $apellido';
}

void main() {

print(obtenerNombreCompleto('Ana', 'García')); // Ana García
}

```

Parámetros posicionales opcionales Los parámetros posicionales pueden ser opcionales si se encierran entre corchetes [] :

```dart
// El tercer parámetro es opcional

```

String obtenerNombreCompleto(String nombre, String apellido,

```dart
[String? titulo]) {

if (titulo != null) {

return '$titulo $nombre $apellido';
}
return '$nombre $apellido';
}

void main() {

print(obtenerNombreCompleto('Ana', 'García')); // Ana García
print(obtenerNombreCompleto('Ana', 'García',
'Dra.')); // Dra. Ana García
}

```

Parámetros nombrados

```dart
Los parámetros nombrados se especifican entre llaves {} y se identifican por su

```

nombre al llamar a la función:

```dart
// Parámetros nombrados
void mostrarInformacion({String? nombre, int? edad, String?
ciudad}) {

print('Nombre: ${nombre ?? "No especificado"}');
print('Edad: ${edad ?? "No especificada"}');
print('Ciudad: ${ciudad ?? "No especificada"}');
}

void main() {

mostrarInformacion(nombre: 'Carlos', ciudad: 'Madrid');
// Nombre: Carlos
// Edad: No especificada
// Ciudad: Madrid

mostrarInformacion(edad: 30);
// Nombre: No especificado
// Edad: 30
// Ciudad: No especificada
}

```

Parámetros nombrados requeridos Por defecto, los parámetros nombrados son opcionales. Para hacerlos obligatorios, se utiliza la palabra clave required :

```dart
// El parámetro nombre es obligatorio
void saludar({required String nombre, String? titulo}) {

if (titulo != null) {

print('¡Hola, $titulo $nombre!');
} else {

print('¡Hola, $nombre!');
}
}

void main() {

saludar(nombre: 'Ana'); // ¡Hola, Ana!
saludar(nombre: 'Carlos', titulo: 'Dr.'); // ¡Hola, Dr.

```

Carlos!

// saludar(); // Error: El parámetro requerido 'nombre' debe ser especificado }

#### 4.1.3 Parámetros opcionales y por defecto

Dart permite especificar valores por defecto para parámetros opcionales, tanto posicionales como nombrados.

Valores por defecto para parámetros posicionales opcionales String obtenerNombreCompleto(String nombre, String apellido,

```dart
[String titulo = '']) {

if (titulo.isNotEmpty) {

return '$titulo $nombre $apellido';
}
return '$nombre $apellido';
}

void main() {

print(obtenerNombreCompleto('Ana', 'García')); // Ana García
print(obtenerNombreCompleto('Ana', 'García',
'Dra.')); // Dra. Ana García
}

```

Valores por defecto para parámetros nombrados

```dart
void configurarAplicacion({

String idioma = 'es',
String tema = 'claro',
bool notificaciones = true
}) {

print('Configuración: idioma=$idioma, tema=$tema,
notificaciones=$notificaciones');
}

void main() {

configurarAplicacion();
// Configuración: idioma=es, tema=claro, notificaciones=true

configurarAplicacion(idioma: 'en', tema: 'oscuro');
// Configuración: idioma=en, tema=oscuro, notificaciones=true

configurarAplicacion(notificaciones: false);
// Configuración: idioma=es, tema=claro, notificaciones=false
}

```

Combinación de parámetros posicionales y nombrados Es posible combinar parámetros posicionales obligatorios con parámetros nombrados:

```dart
void enviarMensaje(

```

String destinatario, String mensaje,

```dart
{bool urgente = false, String? remitente}
) {

String origen = remitente ?? 'Sistema';
String prioridad = urgente ? 'URGENTE' : 'Normal';
print('[$prioridad] De: $origen | Para: $destinatario |
Mensaje: $mensaje');
}

void main() {

enviarMensaje('Ana', 'Hola, ¿cómo estás?');
// [Normal] De: Sistema | Para: Ana | Mensaje: Hola, ¿cómo

```

estás?

enviarMensaje('Carlos', 'Reunión mañana', urgente: true,

```dart
remitente: 'Jefe');

// [URGENTE] De: Jefe | Para: Carlos | Mensaje: Reunión mañana
}

```

#### 4.2 Funciones anónimas y closures

Las funciones anónimas, también conocidas como lambdas o funciones literales, son funciones sin nombre que pueden ser asignadas a variables o pasadas como argumentos a otras funciones.

#### 4.2.1 Sintaxis de funciones anónimas

La sintaxis básica de una función anónima es:

```dart
(parametros) {

// Cuerpo de la función
return valor;
}

```

O usando la sintaxis de flecha para funciones de una sola expresión:

(parametros) => expresion Ejemplos de funciones anónimas:

```dart
// Función anónima asignada a una variable
var multiplicar = (int a, int b) {

return a * b;

```

```dart
};

// Función anónima con sintaxis de flecha
var dividir = (int a, int b) => a / b;

void main() {

print(multiplicar(5, 3)); // 15
print(dividir(10, 2));
// 5.0
}

```

Funciones anónimas como argumentos Las funciones anónimas son especialmente útiles cuando se pasan como argumentos a otras funciones, como en los métodos de orden superior de las colecciones:

```dart
void main() {

var numeros = [1, 2, 3, 4, 5];

// Usando función anónima con forEach
numeros.forEach((numero) {

print(numero * 2);
});

// Versión más concisa con sintaxis de flecha
numeros.forEach((numero) => print(numero * 2));

// Filtrar números pares
var pares = numeros.where((numero) => numero % 2 ==
0).toList();

print(pares); // [2, 4]

// Transformar cada número a su cuadrado
var cuadrados = numeros.map((numero) => numero *
numero).toList();

print(cuadrados); // [1, 4, 9, 16, 25]
}

```

#### 4.2.2 Closures y ámbito de variables

Un closure (cierre) es una función que tiene acceso a variables en su ámbito léxico, incluso cuando la función se ejecuta fuera de ese ámbito. En otras palabras, una función "recuerda" el entorno en el que fue creada.

```dart
Function crearContador() {

int contador = 0;

// Esta función anónima es un closure porque "captura" la

```

variable contador

```dart
return () {

contador++;
return contador;
};
}

void main() {

var contar = crearContador();
print(contar()); // 1
print(contar()); // 2
print(contar()); // 3

// Cada llamada a crearContador() crea un nuevo ámbito con su

```

propia variable contador

```dart
var otroContador = crearContador();
print(otroContador()); // 1
print(contar()); // 4 (el contador original sigue

```

incrementándose)

```dart
}

```

Captura de variables Las funciones anónimas capturan variables por referencia, no por valor:

```dart
void main() {

var funciones = <Function>[];

// Incorrecto: todas las funciones capturarán el valor final

```

de i (3)

```dart
for (var i = 0; i < 3; i++) {

funciones.add(() => print(i));
}

for (var funcion in funciones) {

funcion(); // Imprime 3, 3, 3
}

// Correcto: cada iteración crea una nueva variable j con su

```

propio ámbito

```dart
var otroConjunto = <Function>[];
for (var i = 0; i < 3; i++) {

var j = i; // Crear una nueva variable para cada iteración
otroConjunto.add(() => print(j));
}

for (var funcion in otroConjunto) {

funcion(); // Imprime 0, 1, 2
}
}

```

Aplicaciones prácticas de closures Los closures son útiles en muchos escenarios:

Encapsulación de estado:

```dart
Function crearCalculadora() {

int memoria = 0;

return (String operacion, int valor) {

switch (operacion) {

case 'sumar':

memoria += valor;
break;
case 'restar':

memoria -= valor;
break;
case 'multiplicar':

memoria *= valor;
break;
case 'dividir':

memoria ~/= valor;
break;
case 'limpiar':

memoria = 0;
break;
}
return memoria;
};
}

void main() {

var calc = crearCalculadora();
print(calc('sumar', 5));
// 5
print(calc('multiplicar', 3)); // 15
print(calc('restar', 2));
// 13
print(calc('limpiar', 0));
// 0
}

```

Creación de funciones configurables:

```dart
Function crearSaludador(String idioma) {

switch (idioma) {

case 'es':

return (String nombre) => 'Hola, $nombre';
case 'en':

return (String nombre) => 'Hello, $nombre';
case 'fr':

return (String nombre) => 'Bonjour, $nombre';

```

1. 1.

```dart
default:

return (String nombre) => 'Hola, $nombre';
}
}

void main() {

var saludarEspanol = crearSaludador('es');
var saludarIngles = crearSaludador('en');
var saludarFrances = crearSaludador('fr');

print(saludarEspanol('Ana')); // Hola, Ana
print(saludarIngles('John')); // Hello, John
print(saludarFrances('Marie')); // Bonjour, Marie
}

```

#### 4.3 Funciones de orden superior

Las funciones de orden superior son funciones que toman otras funciones como parámetros o devuelven funciones como resultado. Este concepto es fundamental en la programación funcional y permite crear código más modular y reutilizable.

#### 4.3.1 Funciones como parámetros

Una función puede recibir otra función como parámetro:

```dart
// Función que aplica una operación a dos números

```

int operacion(int a, int b, int Function(int, int)

```dart
funcionOperacion) {

return funcionOperacion(a, b);
}

// Funciones que realizan operaciones específicas
int sumar(int a, int b) => a + b;
int restar(int a, int b) => a - b;
int multiplicar(int a, int b) => a * b;

void main() {

print(operacion(10, 5, sumar));
// 15
print(operacion(10, 5, restar));
// 5
print(operacion(10, 5, multiplicar)); // 50

// También se puede pasar una función anónima
print(operacion(10, 5, (a, b) => a ~/ b)); // 2 (división

```

entera) } Callbacks

Los callbacks son funciones que se pasan como argumentos a otras funciones y se ejecutan después de que ocurra algún evento o se complete alguna operación:

```dart
void descargarArchivo(String url, void Function(String)
alCompletar) {

// Simulación de descarga
print('Descargando desde $url...');

// En una aplicación real, aquí habría código asíncrono
String contenido = 'Contenido del archivo descargado';

// Llamada al callback cuando se completa la descarga
alCompletar(contenido);
}

void main() {

```

descargarArchivo('https://ejemplo.com/archivo.txt',

```dart
(contenido) {

print('Descarga completada. Contenido: $contenido');
});
}

```

Funciones de transformación Las funciones de orden superior son especialmente útiles para transformar datos:

List<R> transformarLista<T, R>(List<T> lista, R Function(T)

```dart
transformador) {

List<R> resultado = [];
for (var elemento in lista) {

resultado.add(transformador(elemento));
}
return resultado;
}

void main() {

var numeros = [1, 2, 3, 4, 5];

// Transformar a cuadrados
var cuadrados = transformarLista<int, int>(numeros, (n) => n
* n);
print(cuadrados); // [1, 4, 9, 16, 25]

// Transformar a strings
var textos = transformarLista<int, String>(numeros, (n) =>
'Número: $n');

print(textos); // [Número: 1, Número: 2, Número: 3, Número: 4,

```

Número: 5]

```dart
}

```

#### 4.3.2 Funciones como valores de retorno

Una función también puede devolver otra función como resultado:

```dart
// Función que devuelve una función de filtro
bool Function(int) crearFiltro(int umbral) {

return (int valor) => valor > umbral;
}

void main() {

var numeros = [1, 5, 10, 15, 20];

// Crear diferentes filtros
var filtroMayorQue5 = crearFiltro(5);
var filtroMayorQue10 = crearFiltro(10);

// Aplicar los filtros
var mayoresQue5 = numeros.where(filtroMayorQue5).toList();
var mayoresQue10 = numeros.where(filtroMayorQue10).toList();

print(mayoresQue5);
// [10, 15, 20]
print(mayoresQue10); // [15, 20]
}

```

Composición de funciones La composición de funciones es una técnica donde se combinan dos o más funciones para crear una nueva función:

```dart
// Función que compone dos funciones
Function componer(Function f, Function g) {

return (x) => f(g(x));
}

void main() {

// Funciones simples
int doble(int x) => x * 2;
int cuadrado(int x) => x * x;

// Componer funciones
var dobleDelCuadrado = componer(doble, cuadrado);
var cuadradoDelDoble = componer(cuadrado, doble);

print(dobleDelCuadrado(3)); // doble(cuadrado(3)) = doble(9) =

```

18 print(cuadradoDelDoble(3)); // cuadrado(doble(3)) = cuadrado(6) = 36

```dart
}

```

Currying El currying es una técnica que transforma una función con múltiples argumentos en una secuencia de funciones, cada una con un solo argumento:

```dart
// Versión normal de una función con tres parámetros
int sumar3(int a, int b, int c) => a + b + c;

// Versión "curried" de la misma función
Function(int) Function(int) Function(int) sumar3Curried() {

return (int a) {

return (int b) {

return (int c) {

return a + b + c;
};
};
};
}

void main() {

// Uso de la función normal
print(sumar3(1, 2, 3)); // 6

// Uso de la función curried
var paso1 = sumar3Curried();
var paso2 = paso1(1);
var paso3 = paso2(2);
var resultado = paso3(3);
print(resultado); // 6

// O de forma más concisa
print(sumar3Curried()(1)(2)(3)); // 6

// Aplicación parcial
var sumar1Y2 = sumar3Curried()(1)(2);
print(sumar1Y2(3)); // 6
print(sumar1Y2(4)); // 7
}

```

#### 4.4 Recursividad

La recursividad es una técnica de programación donde una función se llama a sí misma para resolver un problema. Es especialmente útil para problemas que pueden descomponerse en subproblemas más pequeños del mismo tipo.

#### 4.4.1 Conceptos básicos

Una función recursiva tiene dos componentes principales:

Caso base: La condición que detiene la recursión Caso recursivo: La llamada a la misma función con un problema más pequeño

```dart
// Función recursiva para calcular el factorial
int factorial(int n) {

// Caso base
if (n <= 1) {

return 1;
}

// Caso recursivo
return n * factorial(n - 1);
}

void main() {

print(factorial(5)); // 5 * 4 * 3 * 2 * 1 = 120
}

```

Traza de ejecución Para entender cómo funciona la recursividad, es útil seguir la traza de ejecución:

factorial(5) = 5 * factorial(4) = 5 * (4 * factorial(3)) = 5 * (4 * (3 * factorial(2))) = 5 * (4 * (3 * (2 * factorial(1)))) = 5 * (4 * (3 * (2 * 1))) = 5 * (4 * (3 * 2)) = 5 * (4 * 6) = 5 * 24 = 120

#### 4.4.2 Ejemplos prácticos

Secuencia de Fibonacci

1. 2.
La secuencia de Fibonacci es una serie donde cada número es la suma de los dos anteriores (1, 1, 2, 3, 5, 8, 13, ...).

```dart
int fibonacci(int n) {

// Casos base
if (n <= 0) return 0;
if (n == 1 || n == 2) return 1;

// Caso recursivo
return fibonacci(n - 1) + fibonacci(n - 2);
}

void main() {

for (int i = 1; i <= 10; i++) {

print('Fibonacci($i) = ${fibonacci(i)}');
}
}

```

Nota: Esta implementación recursiva de Fibonacci es ineficiente para valores grandes de n debido a cálculos redundantes. Una implementación iterativa o con memoización sería más eficiente.

Recorrido de estructuras anidadas La recursividad es útil para recorrer estructuras de datos anidadas, como árboles o directorios:

```dart
// Definición de un nodo en un árbol
class Nodo {

String nombre;
List<Nodo> hijos;

Nodo(this.nombre, [this.hijos = const []]);
}

// Función recursiva para imprimir la estructura del árbol
void imprimirArbol(Nodo nodo, [String prefijo = '']) {

print('$prefijo${nodo.nombre}');

for (var hijo in nodo.hijos) {

imprimirArbol(hijo, '$prefijo ');
}
}

void main() {

var arbol = Nodo('Raíz', [

```

Nodo('Hijo 1', [ Nodo('Nieto 1.1'),

Nodo('Nieto 1.2'), ]), Nodo('Hijo 2'), Nodo('Hijo 3', [ Nodo('Nieto 3.1', [ Nodo('Bisnieto 3.1.1'), ]), ]),

```dart
]);

imprimirArbol(arbol);
}

```

Algoritmo de búsqueda binaria La búsqueda binaria es un algoritmo eficiente para encontrar un elemento en una lista ordenada:

int busquedaBinaria(List<int> lista, int elemento, [int?

```dart
inicio, int? fin]) {

inicio = inicio ?? 0;
fin = fin ?? lista.length - 1;

// Caso base: elemento no encontrado
if (inicio > fin) {

return -1;
}

// Calcular el punto medio
int medio = inicio + ((fin - inicio) ~/ 2);

// Caso base: elemento encontrado
if (lista[medio] == elemento) {

return medio;
}

// Casos recursivos
if (lista[medio] > elemento) {

// Buscar en la mitad izquierda
return busquedaBinaria(lista, elemento, inicio, medio - 1);
} else {

// Buscar en la mitad derecha
return busquedaBinaria(lista, elemento, medio + 1, fin);
}
}

void main() {

var numeros = [1, 3, 5, 7, 9, 11, 13, 15];

print(busquedaBinaria(numeros, 7));
// 3 (índice donde se

```

encuentra el 7)

```dart
print(busquedaBinaria(numeros, 6));
// -1 (no encontrado)
print(busquedaBinaria(numeros, 15)); // 7 (índice donde se

```

encuentra el 15) }

#### 4.4.3 Consideraciones y limitaciones

Desbordamiento de pila Una limitación importante de la recursividad es el riesgo de desbordamiento de pila (stack overflow) cuando la profundidad de las llamadas recursivas es demasiado grande:

```dart
// Esta función causará un desbordamiento de pila para valores

```

grandes de n

```dart
void funcionPeligrosa(int n) {

if (n <= 0) return;
print(n);
funcionPeligrosa(n - 1);
}

void main() {

funcionPeligrosa(10000); // Probablemente causará un error de

```

desbordamiento de pila } Recursividad de cola La recursividad de cola es una técnica donde la llamada recursiva es la última operación en la función. Algunos compiladores pueden optimizar este tipo de recursividad para evitar el desbordamiento de pila:

```dart
// Versión con recursividad de cola del factorial
int factorialCola(int n, [int acumulador = 1]) {

if (n <= 1) {

return acumulador;
}

return factorialCola(n - 1, n * acumulador);
}

void main() {

print(factorialCola(5)); // 120
}

```

Alternativas iterativas

En muchos casos, es posible reemplazar la recursividad con soluciones iterativas que son más eficientes en términos de memoria:

```dart
// Versión iterativa del factorial
int factorialIterativo(int n) {

int resultado = 1;
for (int i = 2; i <= n; i++) {

resultado *= i;
}
return resultado;
}

// Versión iterativa de Fibonacci
int fibonacciIterativo(int n) {

if (n <= 0) return 0;
if (n == 1 || n == 2) return 1;

int a = 1, b = 1, c;
for (int i = 3; i <= n; i++) {

c = a + b;
a = b;
b = c;
}
return b;
}

void main() {

print(factorialIterativo(5)); // 120
print(fibonacciIterativo(10)); // 55
}

```

Ejercicios - Capítulo 4 Funciones básicas Escribe una función que calcule el área de un círculo dado su radio Crea una función que determine si un año es bisiesto Implementa una función que convierta grados Celsius a Fahrenheit Escribe una función que cuente el número de vocales en una cadena Parámetros y argumentos Crea una función con parámetros posicionales obligatorios y opcionales Implementa una función con parámetros nombrados, algunos requeridos y otros con valores por defecto Escribe una función que combine parámetros posicionales y nombrados

1. 2.
3. 4.
5. 6.
7. 8.
9.

Crea una función que acepte un número variable de argumentos Funciones anónimas y closures Escribe un programa que use funciones anónimas con los métodos map, where y reduce Crea un closure que mantenga un contador persistente Implementa una función que devuelva diferentes funciones según un parámetro Escribe un programa que use closures para crear funciones personalizadas de formato de texto Funciones de orden superior Implementa una función que aplique una operación a cada elemento de una lista Crea una función que componga dos funciones Escribe una función que implemente el concepto de currying Implementa una función que filtre elementos de una lista según un predicado personalizable Recursividad Implementa una función recursiva para calcular la potencia de un número Escribe una función recursiva que invierta una cadena Crea una función recursiva para calcular el máximo común divisor de dos números Implementa el algoritmo de ordenamiento QuickSort usando recursividad

<a id="parte-2-programación-orientada-a-objetos-en-dart"></a>
# Parte 2: programación orientada a objetos en Dart

<a id="capítulo-5-clases-y-objetos"></a>
### Capítulo 5: Clases y objetos

La programación orientada a objetos (POO) es un paradigma de programación que utiliza "objetos" para modelar entidades del mundo real. Dart es un lenguaje completamente orientado a objetos, lo que significa que casi todo en Dart es un objeto, incluyendo números, funciones y hasta el valor null . Este capítulo explora los conceptos fundamentales de la POO en Dart, desde la definición de clases hasta conceptos más avanzados como la herencia y las interfaces.

10. 11.
12. 13.
14. 15.
16. 17.
18. 19.
20. 21.
22. 23.
24. 25.

#### 5.1 Definición de clases

Una clase en Dart es una plantilla para crear objetos. Define las propiedades (atributos) y comportamientos (métodos) que tendrán los objetos creados a partir de ella.

#### 5.1.1 Sintaxis básica

La sintaxis para definir una clase en Dart es la siguiente:

```dart
class NombreDeClase {

// Propiedades (variables de instancia)
TipoDeDato propiedad1;
TipoDeDato propiedad2;

// Constructor
NombreDeClase(this.propiedad1, this.propiedad2);

// Métodos
TipoDeRetorno metodo1() {

// Implementación del método
return valor;
}

void metodo2() {

// Implementación del método
}
}

```

Ejemplo de una clase simple:

```dart
class Persona {

// Propiedades
String nombre;
int edad;

// Constructor
Persona(this.nombre, this.edad);

// Método
void presentarse() {

print('Hola, mi nombre es $nombre y tengo $edad años.');
}
}

void main() {

// Crear una instancia (objeto) de la clase Persona
var persona = Persona('Ana', 30);

// Acceder a propiedades

```

```dart
print(persona.nombre); // Ana
print(persona.edad);
// 30

// Llamar a un método
persona.presentarse(); // Hola, mi nombre es Ana y tengo 30

```

años. }

#### 5.1.2 Atributos y métodos

Atributos (propiedades) Los atributos son variables que pertenecen a una clase y representan el estado de los objetos:

```dart
class Rectangulo {

// Atributos
double ancho;
double alto;

Rectangulo(this.ancho, this.alto);
}

```

En Dart, los atributos pueden tener diferentes niveles de acceso:

Públicos: Accesibles desde cualquier parte del código (por defecto) Privados: Accesibles solo dentro de la biblioteca donde se define la clase (prefijo _ )

```dart
class Cuenta {

// Atributo público
String titular;

// Atributo privado
double _saldo;

Cuenta(this.titular, this._saldo);
}

```

Métodos Los métodos son funciones que pertenecen a una clase y definen el comportamiento de los objetos:

```dart
class Calculadora {

// Métodos

```

```dart
int sumar(int a, int b) {

return a + b;
}

int restar(int a, int b) {

return a - b;
}

// Método privado
double _dividir(double a, double b) {

if (b == 0) {

throw Exception('No se puede dividir por cero');
}
return a / b;
}
}

```

Métodos especiales Dart proporciona algunos métodos especiales que pueden ser sobrescritos para personalizar el comportamiento de las clases:

```dart
class Punto {

final int x;
final int y;

Punto(this.x, this.y);

// Sobrescribir el método toString
@override
String toString() {

return 'Punto($x, $y)';
}

// Sobrescribir el método de igualdad
@override
bool operator ==(Object otro) {

if (identical(this, otro)) return true;
return otro is Punto && otro.x == x && otro.y == y;
}

// Sobrescribir hashCode (siempre debe hacerse cuando se

```

sobrescribe ==)

```dart
@override
int get hashCode => x.hashCode ^ y.hashCode;
}

```

#### 5.1.3 Constructores

Los constructores son métodos especiales que se utilizan para crear e inicializar objetos de una clase. Dart ofrece varios tipos de constructores.

Constructor por defecto Si no se define ningún constructor, Dart proporciona un constructor por defecto sin argumentos:

```dart
class Persona {

String? nombre;
int? edad;
}

void main() {

var persona = Persona(); // Usa el constructor por defecto
persona.nombre = 'Ana';
persona.edad = 30;
}

```

Constructor con parámetros Los constructores pueden recibir parámetros para inicializar las propiedades de la clase:

```dart
class Persona {

String nombre;
int edad;

// Constructor con parámetros
Persona(String nombre, int edad) {

this.nombre = nombre;
this.edad = edad;
}
}

```

Sintaxis abreviada para inicialización Dart ofrece una sintaxis abreviada para inicializar propiedades a través del constructor:

```dart
class Persona {

String nombre;
int edad;

// Sintaxis abreviada

```

```dart
Persona(this.nombre, this.edad);
}

```

Constructores nombrados Los constructores nombrados permiten tener múltiples constructores en una clase:

```dart
class Punto {

final double x;
final double y;

// Constructor principal
Punto(this.x, this.y);

// Constructor nombrado para crear un punto en el origen

```

Punto.origen() : x = 0,

```dart
y = 0;

// Constructor nombrado para crear un punto en el eje X

```

Punto.soloX(double x) : x = x,

```dart
y = 0;

// Constructor nombrado para crear un punto en el eje Y

```

Punto.soloY(double y) : x = 0,

```dart
y = y;
}

void main() {

var p1 = Punto(2, 3);
// Punto(2, 3)
var p2 = Punto.origen();
// Punto(0, 0)
var p3 = Punto.soloX(5);
// Punto(5, 0)
var p4 = Punto.soloY(7);
// Punto(0, 7)
}

```

Inicializadores Los inicializadores permiten configurar variables finales antes de que se ejecute el cuerpo del constructor:

```dart
class Rectangulo {

final double ancho;
final double alto;
final double area;

// Uso de inicializador para calcular el área

```

Rectangulo(this.ancho, this.alto)

```dart
: area = ancho * alto {
print('Creando un rectángulo de $ancho x $alto');
}
}

```

Constructores factory Los constructores factory son constructores que no siempre crean una nueva instancia de la clase. Son útiles para implementar patrones como Singleton o para devolver instancias de subclases:

```dart
class Forma {

// Propiedades y métodos comunes

// Constructor factory
factory Forma.crear(String tipo) {

if (tipo == 'circulo') {

return Circulo();
} else if (tipo == 'rectangulo') {

return Rectangulo();
} else {

throw Exception('Tipo de forma no soportado');
}
}
}

class Circulo extends Forma {

// Implementación específica para círculos
}

class Rectangulo extends Forma {

// Implementación específica para rectángulos
}

void main() {

var forma1 = Forma.crear('circulo');
// Devuelve una

```

instancia de Circulo

```dart
var forma2 = Forma.crear('rectangulo');
// Devuelve una

```

instancia de Rectangulo } Constructores constantes Los constructores constantes permiten crear objetos inmutables que se compilan en tiempo de compilación:

```dart
class Punto {

final int x;
final int y;

// Constructor constante
const Punto(this.x, this.y);
}

void main() {

// Estos dos puntos son idénticos (mismo objeto en memoria)
var p1 = const Punto(1, 2);
var p2 = const Punto(1, 2);

print(identical(p1, p2)); // true

// Este punto es diferente (nuevo objeto)
var p3 = Punto(1, 2);

print(identical(p1, p3)); // false
}

```

#### 5.2 Encapsulamiento

El encapsulamiento es uno de los principios fundamentales de la POO. Consiste en ocultar los detalles internos de una clase y exponer solo lo necesario. En Dart, el encapsulamiento se logra principalmente a través de convenciones de nomenclatura.

#### 5.2.1 Modificadores de acceso

A diferencia de otros lenguajes como Java o C#, Dart no tiene palabras clave como public , private o protected . En su lugar, utiliza convenciones:

Los identificadores que comienzan con un guion bajo ( _ ) son privados a nivel de biblioteca.

Los identificadores sin guion bajo son públicos.

```dart
// Archivo: cuenta.dart
class Cuenta {

String titular;
// Público
double _saldo;
// Privado

Cuenta(this.titular, this._saldo);

void depositar(double cantidad) {

if (cantidad > 0) {

_saldo += cantidad;
}

```

```dart
}

bool retirar(double cantidad) {

if (cantidad > 0 && _saldo >= cantidad) {

_saldo -= cantidad;
return true;
}
return false;
}

double consultarSaldo() {

return _saldo;
}
}

```

En este ejemplo: - titular es público y puede ser accedido desde cualquier parte. - _saldo es privado y solo puede ser accedido dentro de la biblioteca cuenta.dart . - Los métodos depositar , retirar y consultarSaldo proporcionan una interfaz controlada para manipular el saldo.

#### 5.2.2 Getters y setters

Los getters y setters son métodos especiales que permiten leer y escribir propiedades de forma controlada:

```dart
class Rectangulo {

double _ancho;
double _alto;

Rectangulo(this._ancho, this._alto);

// Getter para ancho
double get ancho => _ancho;

// Setter para ancho
set ancho(double valor) {

if (valor > 0) {

_ancho = valor;
} else {

throw ArgumentError('El ancho debe ser positivo');
}
}

// Getter para alto
double get alto => _alto;

// Setter para alto
set alto(double valor) {

if (valor > 0) {

```

```dart
_alto = valor;
} else {

throw ArgumentError('El alto debe ser positivo');
}
}

// Getter calculado
double get area => _ancho * _alto;

// Getter calculado
double get perimetro => 2 * (_ancho + _alto);
}

void main() {

var rectangulo = Rectangulo(5, 3);

print(rectangulo.ancho);
// 5
print(rectangulo.alto);
// 3
print(rectangulo.area);
// 15
print(rectangulo.perimetro); // 16

rectangulo.ancho = 7;
rectangulo.alto = 4;

print(rectangulo.area);
// 28

// rectangulo.ancho = -2; // Error: El ancho debe ser

```

positivo } Los getters y setters tienen varias ventajas:

Validación: Permiten validar los valores antes de asignarlos.

Cálculos: Permiten calcular valores dinámicamente.

Encapsulamiento: Ocultan la implementación interna.

Compatibilidad: Permiten cambiar la implementación sin afectar la interfaz.

#### 5.2.3 Propiedades de solo lectura

Para crear propiedades de solo lectura, se puede:

Usar final para propiedades que no cambiarán después de la inicialización.

Proporcionar un getter sin un setter correspondiente.

```dart
class Circulo {

// Propiedad final (solo lectura)
final double radio;

Circulo(this.radio);

```

1. 2.
3. 4.
1. 2.

```dart
// Propiedad calculada de solo lectura
double get area => 3.14159 * radio * radio;
double get circunferencia => 2 * 3.14159 * radio;
}

void main() {

var circulo = Circulo(5);

print(circulo.radio);
// 5
print(circulo.area);
// 78.53975
print(circulo.circunferencia); // 31.4159

// circulo.radio = 7; // Error: radio es final
// circulo.area = 100; // Error: area no tiene setter
}

```

#### 5.3 Herencia

La herencia es un mecanismo que permite a una clase (subclase) heredar propiedades y métodos de otra clase (superclase). Dart soporta la herencia simple, lo que significa que una clase puede heredar directamente de una sola superclase.

#### 5.3.1 Extensión de clases

Para crear una subclase en Dart, se utiliza la palabra clave extends :

```dart
// Superclase
class Animal {

String nombre;

Animal(this.nombre);

void hacerSonido() {

print('El animal hace un sonido');
}

void moverse() {

print('El animal se mueve');
}
}

// Subclase
class Perro extends Animal {

String raza;

// Constructor que llama al constructor de la superclase
Perro(String nombre, this.raza) : super(nombre);

```

```dart
// Sobrescribir un método de la superclase
@override
void hacerSonido() {

print('$nombre ladra');
}
}

void main() {

var animal = Animal('Genérico');
animal.hacerSonido(); // El animal hace un sonido

var perro = Perro('Rex', 'Pastor Alemán');
perro.hacerSonido(); // Rex ladra
perro.moverse();
// El animal se mueve (heredado sin

```

cambios)

```dart
print(perro.nombre); // Rex (heredado)
print(perro.raza);
// Pastor Alemán
}

```

En este ejemplo: - Perro hereda nombre y moverse() de Animal . - Perro sobrescribe hacerSonido() para proporcionar una implementación específica. - Perro añade una nueva propiedad raza .

#### 5.3.2 Método super

La palabra clave super se utiliza para acceder a miembros de la superclase:

```dart
class Vehiculo {

int velocidad = 0;

void acelerar(int incremento) {

velocidad += incremento;
print('Velocidad actual: $velocidad km/h');
}
}

class Coche extends Vehiculo {

int velocidadMaxima;

Coche(this.velocidadMaxima);

@override
void acelerar(int incremento) {

if (velocidad + incremento <= velocidadMaxima) {

super.acelerar(incremento); // Llama al método de la

```

superclase

```dart
} else {

super.acelerar(velocidadMaxima - velocidad);

```

```dart
print('¡Alcanzada velocidad máxima!');
}
}
}

void main() {

var coche = Coche(120);

coche.acelerar(50);
// Velocidad actual: 50 km/h
coche.acelerar(50);
// Velocidad actual: 100 km/h
coche.acelerar(50);
// Velocidad actual: 120 km/h
// ¡Alcanzada velocidad máxima!
}

```

#### 5.3.3 Clases abstractas

Una clase abstracta es una clase que no puede ser instanciada directamente y que puede contener métodos abstractos (métodos sin implementación). Las clases abstractas sirven como plantillas para otras clases.

```dart
// Clase abstracta
abstract class Forma {

// Propiedad normal
String color;

// Constructor
Forma(this.color);

// Método abstracto (sin implementación)
double calcularArea();

// Método normal
void describir() {

print('Soy una forma de color $color con área $
{calcularArea()}');

}
}

// Implementación concreta
class Circulo extends Forma {

double radio;

Circulo(String color, this.radio) : super(color);

// Implementación del método abstracto
@override
double calcularArea() {

return 3.14159 * radio * radio;
}
}

```

```dart
// Otra implementación concreta
class Rectangulo extends Forma {

double ancho;
double alto;

```

Rectangulo(String color, this.ancho, this.alto) :

```dart
super(color);

@override
double calcularArea() {

return ancho * alto;
}
}

void main() {

// var forma = Forma('rojo'); // Error: No se puede instanciar

```

una clase abstracta

```dart
var circulo = Circulo('azul', 5);
circulo.describir(); // Soy una forma de color azul con área

```

78.53975

```dart
var rectangulo = Rectangulo('verde', 4, 6);
rectangulo.describir(); // Soy una forma de color verde con

```

área 24 } Las clases abstractas son útiles para: - Definir una interfaz común para un grupo de clases relacionadas. - Proporcionar implementaciones por defecto para algunos métodos. - Forzar a las subclases a implementar ciertos métodos.

#### 5.4 Interfaces e implementación

En Dart, no existe una palabra clave específica para interfaces. En su lugar, cualquier clase puede ser utilizada como una interfaz que otras clases pueden implementar.

#### 5.4.1 Definición de interfaces

Para definir una interfaz en Dart, simplemente se crea una clase normal o abstracta:

```dart
// Esta clase puede ser usada como una interfaz
abstract class Reproducible {

void reproducir();
void pausar();
void detener();
}

```

#### 5.4.2 Implementación múltiple

A diferencia de la herencia, que es simple en Dart, una clase puede implementar múltiples interfaces utilizando la palabra clave implements :

```dart
// Interfaces
abstract class Reproducible {

void reproducir();
void pausar();
void detener();
}

abstract class Grabable {

void iniciarGrabacion();
void detenerGrabacion();
}

// Clase que implementa múltiples interfaces
class ReproductorDeVideo implements Reproducible, Grabable {

@override
void reproducir() {

print('Reproduciendo video');
}

@override
void pausar() {

print('Video en pausa');
}

@override
void detener() {

print('Video detenido');
}

@override
void iniciarGrabacion() {

print('Iniciando grabación');
}

@override
void detenerGrabacion() {

print('Grabación finalizada');
}
}

void main() {

var reproductor = ReproductorDeVideo();

reproductor.reproducir();
// Reproduciendo video

```

reproductor.iniciarGrabacion(); // Iniciando grabación } Al implementar una interfaz, la clase debe proporcionar implementaciones para todos los métodos definidos en la interfaz.

Diferencia entre extends e implements extends : La subclase hereda la implementación de la superclase.

implements : La clase debe proporcionar su propia implementación de todos los métodos.

```dart
abstract class A {

void metodo1() {

print('Implementación por defecto de metodo1');
}

void metodo2(); // Método abstracto
}

class B extends A {

@override
void metodo2() {

print('B implementa metodo2');
}
// No necesita implementar metodo1 porque hereda la

```

implementación

```dart
}

class C implements A {

@override
void metodo1() {

print('C implementa metodo1');
}

@override
void metodo2() {

print('C implementa metodo2');
}
// Debe implementar todos los métodos, incluso los que tienen

```

implementación en A }

#### 5.4.3 Interfaces implícitas

En Dart, cada clase define implícitamente una interfaz que contiene todos sus métodos y propiedades públicos:

```dart
// Clase normal
class Persona {

String nombre;

Persona(this.nombre);

void saludar() {

print('Hola, soy $nombre');
}
}

// Clase que implementa la interfaz implícita de Persona
class Robot implements Persona {

@override
String nombre;

Robot(this.nombre);

@override
void saludar() {

print('Saludos, humano. Mi designación es $nombre');
}
}

void main() {

var persona = Persona('Ana');
var robot = Robot('R2-D2');

persona.saludar(); // Hola, soy Ana
robot.saludar();
// Saludos, humano. Mi designación es R2-D2
}

```

En este ejemplo, Robot implementa la interfaz implícita definida por Persona , lo que significa que debe proporcionar implementaciones para todas las propiedades y métodos públicos de Persona .

Ejercicios - Capítulo 5 Clases y objetos básicos Crea una clase Libro con propiedades como título, autor y año de publicación Añade métodos para mostrar información del libro y verificar si es antiguo (más de 50 años) Crea varios objetos de la clase Libro y prueba sus métodos Implementa un constructor nombrado para crear un libro a partir de una cadena con formato específico

1. 2.
3. 4.
5.

Encapsulamiento Modifica la clase Libro para hacer privadas algunas propiedades Implementa getters y setters apropiados con validación Añade propiedades calculadas como antiguedad (años desde su publicación) Crea una propiedad de solo lectura isbn que se establezca en el constructor Herencia Crea una jerarquía de clases para un sistema de figuras geométricas Implementa una clase base abstracta Figura con métodos para calcular área y perímetro Crea subclases como Circulo , Rectangulo y Triangulo Sobrescribe métodos apropiadamente y utiliza super cuando sea necesario Interfaces e implementación Define una interfaz Dibujable con métodos como dibujar() y borrar() Define otra interfaz Transformable con métodos como escalar() y rotar() Implementa estas interfaces en tus clases de figuras geométricas Crea una función que acepte objetos Dibujable y los procese independientemente de su tipo concreto Proyecto integrador Diseña un sistema de gestión de biblioteca con clases como Biblioteca , Libro , Usuario y Prestamo Implementa herencia para diferentes tipos de materiales (libros, revistas, DVDs) Utiliza encapsulamiento para proteger la integridad de los datos Implementa interfaces para funcionalidades como Prestable o Reservable Crea un programa principal que demuestre todas las funcionalidades

<a id="capítulo-6-colecciones-avanzadas"></a>
### Capítulo 6: Colecciones avanzadas

Las colecciones son estructuras de datos que permiten almacenar y manipular grupos de objetos. En el Capítulo 3, exploramos los tipos básicos de colecciones en Dart: listas, sets y mapas. En este capítulo, profundizaremos en características más avanzadas de las colecciones, incluyendo operaciones funcionales, colecciones inmutables, colecciones personalizadas y el uso de genéricos.

6. 7.
8. 9.
10. 11.
12. 13.
14. 15.
16. 17.
18. 19.
20. 21.
22. 23.
24. 25.
26.

#### 6.1 Operaciones funcionales en colecciones

Dart proporciona un conjunto rico de métodos para realizar operaciones funcionales en colecciones, lo que permite escribir código más conciso y expresivo.

#### 6.1.1 Map, where y reduce

Map El método map transforma cada elemento de una colección aplicando una función y devuelve una nueva colección con los resultados:

```dart
void main() {

var numeros = [1, 2, 3, 4, 5];

// Transformar cada número a su cuadrado
var cuadrados = numeros.map((numero) => numero *
numero).toList();

print(cuadrados); // [1, 4, 9, 16, 25]

// Transformar números a strings
var textos = numeros.map((numero) => 'Número:
$numero').toList();

print(textos); // [Número: 1, Número: 2, Número: 3, Número: 4,

```

Número: 5]

```dart
// Map en un Map
var personas = {

'p1': {'nombre': 'Ana', 'edad': 30},
'p2': {'nombre': 'Carlos', 'edad': 25},
};

var nombres = personas.map(

```

(key, value) => MapEntry(key, value['nombre'])

```dart
);
print(nombres); // {p1: Ana, p2: Carlos}
}

```

Where El método where filtra los elementos de una colección según una condición y devuelve una nueva colección con los elementos que cumplen la condición:

```dart
void main() {

var numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

// Filtrar números pares

```

```dart
var pares = numeros.where((numero) => numero % 2 ==
0).toList();

print(pares); // [2, 4, 6, 8, 10]

// Filtrar números mayores que 5
var mayoresQue5 = numeros.where((numero) => numero >
5).toList();

print(mayoresQue5); // [6, 7, 8, 9, 10]

// Combinación de where y map
var cuadradosDePares = numeros

```

.where((numero) => numero % 2 == 0) .map((numero) => numero * numero)

```dart
.toList();
print(cuadradosDePares); // [4, 16, 36, 64, 100]

// Filtrar en un Set
var colores = {'rojo', 'verde', 'azul', 'amarillo',
'naranja'};

var coloresConA = colores.where((color) =>
color.contains('a')).toSet();

print(coloresConA); // {naranja, amarillo}
}

```

Reduce El método reduce combina todos los elementos de una colección en un solo valor aplicando una función acumuladora:

```dart
void main() {

var numeros = [1, 2, 3, 4, 5];

// Sumar todos los números
var suma = numeros.reduce((valor, elemento) => valor +
elemento);

print(suma); // 15 (1 + 2 + 3 + 4 + 5)

// Encontrar el máximo
var maximo = numeros.reduce((max, elemento) => max >
elemento ? max : elemento);

print(maximo); // 5

// Concatenar strings
var palabras = ['Hola', 'mundo', 'de', 'Dart'];
var frase = palabras.reduce((str, palabra) => '$str
$palabra');

print(frase); // Hola mundo de Dart
}

```

#### 6.1.2 Fold, any, every y foreach

Fold El método fold es similar a reduce , pero permite especificar un valor inicial para el acumulador y puede devolver un tipo diferente al de la colección:

```dart
void main() {

var numeros = [1, 2, 3, 4, 5];

// Sumar todos los números con un valor inicial
var suma = numeros.fold(10, (total, elemento) => total +
elemento);

print(suma); // 25 (10 + 1 + 2 + 3 + 4 + 5)

// Convertir números a string
var texto = numeros.fold('Números:', (str, numero) => '$str
$numero');

print(texto); // Números: 1 2 3 4 5

// Calcular estadísticas
var estadisticas = numeros.fold(

{'suma': 0, 'producto': 1, 'max': 0},
(map, numero) => {

```

'suma': map['suma']! + numero, 'producto': map['producto']! * numero, 'max': map['max']! < numero ? numero : map['max'],

```dart
}
);
print(estadisticas); // {suma: 15, producto: 120, max: 5}
}

```

Any El método any verifica si al menos un elemento de la colección cumple una condición:

```dart
void main() {

var numeros = [1, 2, 3, 4, 5];

// ¿Hay algún número par?
bool hayPares = numeros.any((numero) => numero % 2 == 0);
print(hayPares); // true

// ¿Hay algún número mayor que 10?
bool hayMayoresQue10 = numeros.any((numero) => numero > 10);
print(hayMayoresQue10); // false

// Verificar en un Map
var personas = {

```

'Ana': 30, 'Carlos': 25, 'Elena': 17,

```dart
};

bool hayMenores = personas.values.any((edad) => edad < 18);
print(hayMenores); // true
}

```

Every El método every verifica si todos los elementos de la colección cumplen una condición:

```dart
void main() {

var numeros = [1, 2, 3, 4, 5];

// ¿Son todos positivos?
bool todosPositivos = numeros.every((numero) => numero > 0);
print(todosPositivos); // true

// ¿Son todos pares?
bool todosPares = numeros.every((numero) => numero % 2 == 0);
print(todosPares); // false

// Verificar en un Set
var edades = {18, 20, 25, 30};
bool todosMayores = edades.every((edad) => edad >= 18);
print(todosMayores); // true
}

```

ForEach El método forEach ejecuta una función para cada elemento de la colección sin devolver un valor:

```dart
void main() {

var numeros = [1, 2, 3, 4, 5];

// Imprimir cada número
numeros.forEach((numero) => print('Número: $numero'));

// Acumular en una variable externa
int suma = 0;
numeros.forEach((numero) => suma += numero);
print('Suma: $suma'); // Suma: 15

// ForEach en un Map

```

```dart
var personas = {

```

'Ana': 30, 'Carlos': 25, 'Elena': 17,

```dart
};

personas.forEach((nombre, edad) {

print('$nombre tiene $edad años');
});
}

```

#### 6.1.3 Encadenamiento de operaciones

Una de las ventajas de las operaciones funcionales es que pueden encadenarse para realizar transformaciones complejas de forma concisa:

```dart
void main() {

var numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

// Filtrar números pares, calcular sus cuadrados y sumarlos
var sumaDeCuadradosDePares = numeros

```

.where((n) => n % 2 == 0)

```dart
// [2, 4, 6, 8, 10]

```

.map((n) => n * n)

```dart
// [4, 16, 36, 64, 100]
.fold(0, (sum, n) => sum + n);
// 220

print(sumaDeCuadradosDePares); // 220

// Encontrar el nombre más largo de una lista
var nombres = ['Ana', 'Carlos', 'Elena', 'Juan', 'Sofía'];

var nombreMasLargo = nombres

.map((nombre) => {'nombre': nombre, 'longitud':
nombre.length})

```

.reduce((a, b) => a['longitud']! > b['longitud']! ? a : b)

```dart
['nombre'];

print(nombreMasLargo); // Carlos
}

```

#### 6.2 Colecciones inmutables

Las colecciones inmutables son aquellas que no pueden ser modificadas después de su creación. Dart proporciona varias formas de crear colecciones inmutables.

#### 6.2.1 Creación de colecciones inmutables

Usando const

La forma más directa de crear una colección inmutable es usando el modificador

```dart
const :

void main() {

// Lista inmutable
var numerosFijos = const [1, 2, 3, 4, 5];
// numerosFijos.add(6); // Error: Cannot add to an

```

unmodifiable list

```dart
// Set inmutable
var coloresFijos = const {'rojo', 'verde', 'azul'};
// coloresFijos.add('amarillo'); // Error

// Map inmutable
var configFija = const {

```

'servidor': 'localhost', 'puerto': 8080, 'ssl': true,

```dart
};
// configFija['timeout'] = 30; // Error
}

```

Usando métodos unmodifiable La biblioteca dart:collection proporciona funciones para crear vistas inmutables de colecciones existentes:

```dart
import 'dart:collection';

void main() {

var numeros = [1, 2, 3, 4, 5];
var colores = {'rojo', 'verde', 'azul'};
var config = {'servidor': 'localhost', 'puerto': 8080};

// Crear vistas inmutables
var numerosInmutables = List.unmodifiable(numeros);
var coloresInmutables = Set.unmodifiable(colores);
var configInmutable = Map.unmodifiable(config);

// Las siguientes operaciones causarían errores:
- // numerosInmutables.add(6);
- // coloresInmutables.add('amarillo');
- // configInmutable['timeout'] = 30;
// Las colecciones originales siguen siendo modificables
numeros.add(6);
print(numeros); // [1, 2, 3, 4, 5, 6]

// La vista inmutable refleja los cambios en la colección

```

original print(numerosInmutables); // [1, 2, 3, 4, 5, 6] }

#### 6.2.2 Ventajas de las colecciones inmutables

Las colecciones inmutables ofrecen varias ventajas:

Seguridad: Previenen modificaciones accidentales de datos.

Concurrencia: Son seguras para usar en entornos multihilo.

Rendimiento: En algunos casos, pueden ser más eficientes que las colecciones mutables.

Claridad: Expresan la intención de que los datos no deben cambiar.

```dart
class ConfiguracionApp {

// Colección inmutable para configuraciones críticas
final Map<String, dynamic> _configSegura;

// Constructor que crea una copia inmutable

```

ConfiguracionApp(Map<String, dynamic> config)

```dart
: _configSegura = Map.unmodifiable(config);

// Getter que expone la configuración de forma segura
Map<String, dynamic> get configuracion => _configSegura;

// Método para obtener un valor específico
dynamic obtenerValor(String clave) => _configSegura[clave];
}

void main() {

var config = ConfiguracionApp({

```

'nombre': 'MiApp', 'versión': '1.0.0', 'depuración': false,

```dart
});

print(config.obtenerValor('nombre')); // MiApp

// No se puede modificar la configuración
// config.configuracion['depuracion'] = true; // Error
}

```

#### 6.2.3 Patrones de uso con colecciones inmutables

Copia defensiva

1. 2.
3. 4.
Al recibir o devolver colecciones, es una buena práctica crear copias inmutables para prevenir modificaciones no deseadas:

```dart
class Biblioteca {

final List<String> _libros = [];

// Añadir un libro a la colección
void agregarLibro(String titulo) {

_libros.add(titulo);
}

// Devolver una vista inmutable de la colección
List<String> get libros => List.unmodifiable(_libros);
}

void main() {

var biblioteca = Biblioteca();
biblioteca.agregarLibro('El Quijote');
biblioteca.agregarLibro('Cien años de soledad');

var libros = biblioteca.libros;
print(libros); // [El Quijote, Cien años de soledad]

// libros.add('Harry Potter'); // Error: Cannot add to an

```

unmodifiable list } Actualización funcional Para "modificar" colecciones inmutables, se crean nuevas colecciones con los cambios deseados:

```dart
void main() {

const List<int> numeros = [1, 2, 3, 4, 5];

// Crear una nueva lista con un elemento adicional
var numerosNuevos = [...numeros, 6];
print(numerosNuevos); // [1, 2, 3, 4, 5, 6]

// Crear una nueva lista sin un elemento
var sinElTres = numeros.where((n) => n != 3).toList();
print(sinElTres); // [1, 2, 4, 5]

// Crear un nuevo mapa con valores actualizados
const Map<String, int> puntuaciones = {'Ana': 85, 'Carlos':
90};

var puntuacionesActualizadas = {

```

...puntuaciones, 'Ana': 95, // Actualizar valor existente

'Elena': 88, // Añadir nuevo valor

```dart
};
print(puntuacionesActualizadas); // {Ana: 95, Carlos: 90,
Elena: 88}
}

```

#### 6.3 Colecciones personalizadas

Dart permite crear colecciones personalizadas extendiendo o implementando las clases de colección existentes.

#### 6.3.1 Extensión de colecciones estándar

Podemos extender las clases de colección estándar para añadir funcionalidades específicas:

```dart
class ListaOrdenada<E extends Comparable<E>> extends List<E> {

// Constructor que delega al constructor de List
ListaOrdenada() : super.empty() {

// No se puede crear una lista directamente, así que usamos

```

una vacía

```dart
}

// Constructor factory que crea una lista ordenada a partir de

```

elementos

```dart
factory ListaOrdenada.from(Iterable<E> elementos) {

var lista = ListaOrdenada<E>();
lista.addAll(elementos);
lista.sort();
return lista;
}

// Sobrescribir add para mantener la lista ordenada
@override
void add(E elemento) {

super.add(elemento);
sort();
}

// Sobrescribir addAll para mantener la lista ordenada
@override
void addAll(Iterable<E> elementos) {

super.addAll(elementos);
sort();
}
}

void main() {

var numeros = ListaOrdenada<int>.from([5, 2, 8, 1, 3]);

```

```dart
print(numeros); // [1, 2, 3, 5, 8]

numeros.add(4);
print(numeros); // [1, 2, 3, 4, 5, 8]

numeros.addAll([0, 9, 6]);
print(numeros); // [0, 1, 2, 3, 4, 5, 6, 8, 9]
}

```

Nota: Este ejemplo es simplificado. En la práctica, extender directamente List no es recomendado debido a su implementación interna. Es mejor usar composición o implementar ListBase .

#### 6.3.2 Implementación de interfaces de colección

Una forma más robusta de crear colecciones personalizadas es implementar las interfaces de colección:

```dart
import 'dart:collection';

class ConjuntoLimitado<E> implements Set<E> {

final Set<E> _conjunto = {};
final int _capacidadMaxima;

ConjuntoLimitado(this._capacidadMaxima);

@override
bool add(E elemento) {

if (_conjunto.length >= _capacidadMaxima) {

return false; // No se puede añadir más elementos
}
return _conjunto.add(elemento);
}

// Implementación de los demás métodos de Set
@override

```

bool contains(Object? elemento) =>

```dart
_conjunto.contains(elemento);

@override
Iterator<E> get iterator => _conjunto.iterator;

@override
int get length => _conjunto.length;

// ... implementar todos los demás métodos de Set

// Método personalizado
bool estaLleno() => _conjunto.length >= _capacidadMaxima;

```

```dart
// Para simplificar, delegamos los métodos restantes
@override

```

dynamic noSuchMethod(Invocation invocation) =>

```dart
super.noSuchMethod(invocation);
}

void main() {

var conjuntoLimitado = ConjuntoLimitado<String>(3);

print(conjuntoLimitado.add('uno')); // true
print(conjuntoLimitado.add('dos')); // true
print(conjuntoLimitado.add('tres')); // true
print(conjuntoLimitado.add('cuatro')); // false (límite

```

alcanzado)

```dart
print(conjuntoLimitado.length); // 3
print(conjuntoLimitado.contains('dos')); // true
print(conjuntoLimitado.estaLleno()); // true
}

```

Nota: Este ejemplo es simplificado. En una implementación real, deberías implementar todos los métodos de la interfaz Set .

#### 6.3.3 Uso de mixins para colecciones

Los mixins son una forma de reutilizar código en múltiples clases. Dart proporciona varios mixins para implementar colecciones:

```dart
import 'dart:collection';

// Clase que implementa un mapa con claves insensibles a

```

mayúsculas/minúsculas

```dart
class MapaInsensibleAMayusculas extends MapBase<String,
dynamic> {

final Map<String, dynamic> _mapa = {};

@override
dynamic operator [](Object? key) {

if (key is String) {

return _mapa[key.toLowerCase()];
}
return null;
}

@override
void operator []=(String key, dynamic value) {

_mapa[key.toLowerCase()] = value;
}

```

```dart
@override
void clear() {

_mapa.clear();
}

@override
Iterable<String> get keys => _mapa.keys;

@override
dynamic remove(Object? key) {

if (key is String) {

return _mapa.remove(key.toLowerCase());
}
return null;
}
}

void main() {

var config = MapaInsensibleAMayusculas();

config['Servidor'] = 'localhost';
config['PUERTO'] = 8080;

print(config['servidor']); // localhost
print(config['puerto']);
// 8080
print(config['SERVIDOR']); // localhost
}

```

#### 6.4 Genéricos

Los genéricos permiten crear código que funciona con diferentes tipos de datos, manteniendo la seguridad de tipos. En Dart, los genéricos se utilizan ampliamente en colecciones y clases personalizadas.

#### 6.4.1 Conceptos básicos de genéricos

Declaración de genéricos Los genéricos se declaran usando corchetes angulares ( <> ) con uno o más parámetros de tipo:

```dart
// Clase genérica con un parámetro de tipo T
class Caja<T> {

T contenido;

Caja(this.contenido);

```

```dart
T obtenerContenido() {

return contenido;
}

void establecerContenido(T nuevoContenido) {

contenido = nuevoContenido;
}
}

void main() {

// Caja que contiene un entero
var cajaDeEntero = Caja<int>(42);
print(cajaDeEntero.obtenerContenido()); // 42

// Caja que contiene una cadena
var cajaDeString = Caja<String>('Hola');
print(cajaDeString.obtenerContenido()); // Hola

// El tipo puede ser inferido
var cajaDeBoolean = Caja(true);
print(cajaDeBoolean.obtenerContenido()); // true
}

```

Múltiples parámetros de tipo Una clase o función puede tener múltiples parámetros de tipo:

```dart
class Par<K, V> {

K clave;
V valor;

Par(this.clave, this.valor);

@override
String toString() => 'Par($clave, $valor)';
}

void main() {

var par1 = Par<String, int>('edad', 30);
var par2 = Par<int, List<String>>(1, ['a', 'b', 'c']);

print(par1); // Par(edad, 30)
print(par2); // Par(1, [a, b, c])
}

```

#### 6.4.2 Restricciones de tipo

Podemos restringir los tipos que pueden usarse como parámetros de tipo utilizando la palabra clave extends :

```dart
// Clase que solo acepta tipos numéricos
class Calculadora<T extends num> {

T valor;

Calculadora(this.valor);

T sumar(T otro) {

if (otro is int && valor is int) {

return (valor + otro) as T;
} else {

return (valor + otro) as T;
}
}

T multiplicar(T otro) {

return (valor * otro) as T;
}
}

void main() {

var calcInt = Calculadora<int>(5);
print(calcInt.sumar(3)); // 8

var calcDouble = Calculadora<double>(2.5);
print(calcDouble.multiplicar(3)); // 7.5

// var calcString = Calculadora<String>('error'); // Error:

```

String no extiende num

```dart
}

```

#### 6.4.3 Métodos genéricos

Además de clases genéricas, Dart permite definir métodos genéricos:

```dart
T primero<T>(List<T> lista) {

if (lista.isEmpty) {

throw Exception('Lista vacía');
}
return lista.first;
}

List<T> filtrar<T>(List<T> lista, bool Function(T) predicado) {

return lista.where(predicado).toList();
}

void main() {

var numeros = [1, 2, 3, 4, 5];
var palabras = ['uno', 'dos', 'tres', 'cuatro', 'cinco'];

```

```dart
print(primero(numeros)); // 1
print(primero(palabras)); // uno

var numerosPares = filtrar(numeros, (n) => n % 2 == 0);
print(numerosPares); // [2, 4]

var palabrasCortas = filtrar(palabras, (p) => p.length <= 3);
print(palabrasCortas); // [uno, dos]
}

```

#### 6.4.4 Genéricos en colecciones

Las colecciones en Dart hacen un uso extensivo de genéricos para garantizar la seguridad de tipos:

```dart
void main() {

// Lista tipada
List<String> nombres = ['Ana', 'Carlos', 'Elena'];
// nombres.add(42); // Error: El argumento de tipo 'int' no

```

puede ser asignado al parámetro de tipo 'String'

```dart
// Set tipado
Set<int> numeros = {1, 2, 3, 4, 5};

// Map tipado
Map<String, int> edades = {

```

'Ana': 30, 'Carlos': 25, 'Elena': 28,

```dart
};

// Colecciones anidadas con genéricos
List<Map<String, List<int>>> compleja = [

{

```

'pares': [2, 4, 6], 'impares': [1, 3, 5],

```dart
},
{

```

'primos': [2, 3, 5, 7], 'compuestos': [4, 6, 8, 9],

```dart
},
];

print(compleja[0]['pares']![1]); // 4
}

```

Comodines en genéricos

Dart no tiene comodines como ? o extends en la forma que los tienen lenguajes como Java, pero ofrece flexibilidad a través de parámetros de tipo acotados:

```dart
// Función que acepta listas de cualquier tipo que extienda

```

Animal

```dart
void alimentarAnimales<T extends Animal>(List<T> animales) {

for (var animal in animales) {

animal.comer();
}
}

class Animal {

String nombre;

Animal(this.nombre);

void comer() {

print('$nombre está comiendo');
}
}

class Perro extends Animal {

Perro(String nombre) : super(nombre);

void ladrar() {

print('$nombre está ladrando');
}
}

class Gato extends Animal {

Gato(String nombre) : super(nombre);

void maullar() {

print('$nombre está maullando');
}
}

void main() {

var perros = [Perro('Rex'), Perro('Max')];
var gatos = [Gato('Luna'), Gato('Felix')];

alimentarAnimales(perros); // Rex está comiendo, Max está

```

comiendo

```dart
alimentarAnimales(gatos); // Luna está comiendo, Felix está

```

comiendo

```dart
// También funciona con la clase base
var animales = [Animal('Genérico'), Perro('Buddy'),
Gato('Whiskers')];

```

alimentarAnimales(animales); // Todos comen } Ejercicios - Capítulo 6 Operaciones funcionales Crea una lista de objetos Producto con propiedades como nombre, precio y categoría Utiliza map para crear una lista de nombres de productos Usa where para filtrar productos por categoría y precio Implementa reduce para calcular el precio total de los productos Combina varias operaciones para encontrar el producto más caro de una categoría específica Colecciones inmutables Crea una clase Configuracion que almacene opciones en un mapa inmutable Implementa un método para crear una nueva configuración con opciones actualizadas Crea una clase HistorialAcciones que mantenga un registro inmutable de acciones Implementa un método para añadir una acción que devuelva un nuevo historial Colecciones personalizadas Implementa una clase ListaCircular<T> que funcione como una lista pero al llegar al final vuelva al principio Crea una clase MapaConHistorial<K, V> que mantenga un registro de los valores anteriores para cada clave Implementa un ConjuntoOrdenado<T extends Comparable<T>> que mantenga sus elementos ordenados Genéricos Crea una clase genérica Pila<T> con métodos push , pop y peek Implementa una clase Par<A, B> que contenga dos valores de tipos potencialmente diferentes Crea una función genérica intercambiar<T>(Par<T, T> par) que intercambie los valores

1. 2.
3. 4.
5. 6.
7. 8.
9. 10.
11. 12.
13. 14.
15. 16.
17. 18.
19.

Implementa una clase Resultado<T, E> que represente un resultado exitoso de tipo T o un error de tipo E Proyecto integrador Diseña un sistema de gestión de inventario con clases genéricas Implementa colecciones personalizadas para manejar diferentes tipos de productos Utiliza operaciones funcionales para filtrar, transformar y analizar el inventario Asegura la inmutabilidad de los datos críticos Crea un programa principal que demuestre todas las funcionalidades

<a id="capítulo-7-manejo-de-excepciones"></a>
### Capítulo 7: Manejo de excepciones

El manejo de excepciones es una parte fundamental de cualquier lenguaje de programación moderno, ya que permite gestionar situaciones inesperadas o errores que pueden ocurrir durante la ejecución de un programa. Dart proporciona un sistema robusto para detectar, lanzar y manejar excepciones, lo que ayuda a crear aplicaciones más estables y resistentes a fallos.

#### 7.1 Conceptos básicos de excepciones

Una excepción es un evento que ocurre durante la ejecución de un programa y que interrumpe el flujo normal de instrucciones. Las excepciones pueden ser causadas por errores de programación, condiciones externas (como problemas de red) o situaciones excepcionales que el programa debe manejar.

#### 7.1.1 Tipos de excepciones en Dart

En Dart, todas las excepciones son instancias de la clase Exception o de la clase Error (o de sus subclases).

Exception La clase Exception representa condiciones que un programa podría querer atrapar y manejar. Estas son algunas excepciones comunes:

FormatException : Ocurre cuando un formato de datos es incorrecto.

HttpException : Ocurre durante operaciones HTTP.

IOException : Ocurre durante operaciones de entrada/salida.

TimeoutException : Ocurre cuando una operación tarda demasiado tiempo.

20. 21.
22. 23.
24. 25.
26.

```dart
void main() {

// FormatException
try {

int.parse('no es un número');
} catch (e) {

print('Error de formato: $e');
}

// Ejemplo de TimeoutException
try {

var futuro = Future.delayed(Duration(seconds: 2), () =>
'Resultado');

var resultado = futuro.timeout(Duration(seconds: 1));
print(resultado);
} catch (e) {

print('Error de timeout: $e');
}
}

```

Error La clase Error representa condiciones graves que generalmente no deberían ser atrapadas, ya que indican problemas en el programa que probablemente no se puedan recuperar. Algunos errores comunes son:

AssertionError : Ocurre cuando una aserción falla.

TypeError : Ocurre cuando una operación no puede completarse debido a un tipo incompatible.

RangeError : Ocurre cuando un valor está fuera del rango válido.

StackOverflowError : Ocurre cuando la pila de llamadas es demasiado profunda.

```dart
void main() {

// RangeError
try {

var lista = [1, 2, 3];
print(lista[10]); // Índice fuera de rango
} catch (e) {

print('Error de rango: $e');
}

// TypeError
try {

dynamic valor = 'no es un número';
int resultado = valor * 2; // Error de tipo
print(resultado);
} catch (e) {

```

```dart
print('Error de tipo: $e');
}
}

```

#### 7.1.2 Diferencia entre exception y error

La principal diferencia entre Exception y Error es conceptual:

Exception : Representa condiciones excepcionales pero recuperables. El programa puede continuar después de manejar una excepción.

Error : Representa condiciones graves que generalmente indican un problema en el código. Normalmente, no se espera que el programa se recupere de un Error .

Sin embargo, en Dart, técnicamente puedes atrapar tanto Exception como Error con bloques try-catch . La decisión de qué hacer con cada uno depende de la lógica de tu aplicación.

```dart
void main() {

// Atrapando Exception
try {

throw Exception('Esto es una excepción');
} catch (e) {

print('Excepción atrapada: $e');
// El programa puede continuar normalmente
}

// Atrapando Error
try {

throw Error();
} catch (e) {

print('Error atrapado: $e');
// Aquí podrías decidir terminar el programa o tomar otra

```

acción

```dart
}

print('El programa continúa');
}

```

#### 7.2 Try-catch-finally

El mecanismo principal para manejar excepciones en Dart es el bloque try-catch- finally , que permite ejecutar código que podría lanzar excepciones y proporcionar un manejo adecuado cuando ocurren.

#### 7.2.1 Estructura básica

La estructura básica de un bloque try-catch-finally es:

```dart
try {

// Código que podría lanzar una excepción
} catch (excepcion) {

// Código que se ejecuta si ocurre una excepción
} finally {

// Código que se ejecuta siempre, haya o no excepción
}

```

Ejemplo:

```dart
void main() {

try {

print('Intentando dividir por cero...');
int resultado = 10 ~/ 0; // Esto lanzará una excepción
print('Este código no se ejecutará');
} catch (e) {

print('Se produjo una excepción: $e');
} finally {

print('Este bloque siempre se ejecuta');
}

print('El programa continúa');
}

```

Salida:

Intentando dividir por cero... Se produjo una excepción: IntegerDivisionByZeroException Este bloque siempre se ejecuta El programa continúa

#### 7.2.2 Captura de excepciones específicas

Puedes capturar tipos específicos de excepciones para manejarlas de manera diferente:

```dart
void main() {

try {

// Código que podría lanzar diferentes tipos de excepciones

```

dynamic valor =

```dart
obtenerValor(); // Podría devolver cualquier cosa

if (valor == null) {

```

```dart
throw ArgumentError('El valor no puede ser nulo');
} else if (valor is! int) {

throw FormatException('El valor debe ser un entero');
}

print(10 ~/ valor); // Podría causar división por cero

} on IntegerDivisionByZeroException {

print('Error: División por cero');
} on FormatException catch (e) {

print('Error de formato: ${e.message}');
} on ArgumentError catch (e) {

print('Error de argumento: ${e.message}');
} catch (e) {

print('Error desconocido: $e');
} finally {

print('Operación finalizada');
}
}

dynamic obtenerValor() {

// Simulación: devuelve diferentes valores para probar

```

diferentes excepciones

```dart
List<dynamic> valores = [0, null, 'no es un número', 5];
return valores[DateTime.now().second % valores.length];
}

```

En este ejemplo: - on IntegerDivisionByZeroException captura específicamente las excepciones de división por cero. - on FormatException catch (e) captura excepciones de formato y proporciona acceso al objeto de excepción. - on ArgumentError catch (e) captura errores de argumento. - El catch (e) final actúa como un comodín que captura cualquier otra excepción no manejada.

#### 7.2.3 Bloque finally

El bloque finally contiene código que se ejecuta siempre, independientemente de si se lanzó una excepción o no. Es útil para tareas de limpieza, como cerrar archivos o conexiones:

```dart
void procesarArchivo(String ruta) {

var archivo;

try {

archivo = File(ruta).openSync();
// Procesar el archivo...
print('Procesando archivo: $ruta');

if (algunaCondicionDeError()) {

```

```dart
throw IOException('Error al procesar el archivo');
}

} catch (e) {

print('Error durante el procesamiento: $e');
} finally {

// Cerrar el archivo incluso si hubo una excepción
if (archivo != null) {

try {

archivo.closeSync();
print('Archivo cerrado correctamente');
} catch (e) {

print('Error al cerrar el archivo: $e');
}
}
}
}

bool algunaCondicionDeError() {

// Simulación de una condición de error
return DateTime.now().second % 2 == 0;
}

```

Consideraciones importantes sobre finally:

El bloque finally se ejecuta incluso si hay un return en el bloque try o catch .

Si el bloque finally contiene un return , este anulará cualquier valor de retorno de los bloques try o catch .

Si se lanza una excepción en el bloque finally , esta reemplazará cualquier excepción lanzada previamente.

```dart
int ejemploReturn() {

try {

return 1; // Este valor será anulado por el finally
} catch (e) {

return -1;
} finally {

return 0; // Este es el valor que realmente se devuelve
}
}

void main() {

print(ejemploReturn()); // Imprime 0
}

```

1. 2.
3.

#### 7.3 Lanzamiento de excepciones

Además de manejar excepciones, a menudo necesitarás lanzar tus propias excepciones cuando se detecten condiciones de error en tu código.

#### 7.3.1 Throw y rethrow

La palabra clave throw se utiliza para lanzar una excepción:

```dart
void verificarEdad(int edad) {

if (edad < 0) {

throw ArgumentError('La edad no puede ser negativa');
}
if (edad < 18) {

throw Exception('Debe ser mayor de edad');
}
print('Edad verificada: $edad años');
}

void main() {

try {

verificarEdad(-5);
} catch (e) {

print('Error: $e');
}

try {

verificarEdad(16);
} catch (e) {

print('Error: $e');
}

try {

verificarEdad(25);
} catch (e) {

print('Error: $e');
}
}

```

La palabra clave rethrow se utiliza para volver a lanzar una excepción capturada, manteniendo la información original de la pila de llamadas:

```dart
void funcionIntermedia() {

try {

funcionQueLanzaExcepcion();
} catch (e) {

print('Registrando error en funcionIntermedia');
rethrow; // Vuelve a lanzar la excepción para que la maneje

```

el llamador

```dart
}
}

void funcionQueLanzaExcepcion() {

throw Exception('Error en la función original');
}

void main() {

try {

funcionIntermedia();
} catch (e) {

print('Excepción capturada en main: $e');
}
}

```

#### 7.3.2 Creación de excepciones personalizadas

Para casos específicos de tu aplicación, es útil crear tus propias clases de excepción:

```dart
// Excepción personalizada
class UsuarioNoEncontradoException implements Exception {

final String mensaje;
final String usuarioId;

```

UsuarioNoEncontradoException(this.usuarioId, [this.mensaje =

```dart
'Usuario no encontrado']);

@override

```

String toString() => 'UsuarioNoEncontradoException: $mensaje

```dart
(ID: $usuarioId)';
}

// Otra excepción personalizada
class PermisoDenegadoException implements Exception {

final String recurso;
final String usuario;

PermisoDenegadoException(this.usuario, this.recurso);

@override

```

String toString() => 'PermisoDenegadoException: El usuario

```dart
$usuario no tiene permiso para acceder a $recurso';
}

// Uso de las excepciones personalizadas
class SistemaUsuarios {

Map<String, Map<String, dynamic>> _usuarios = {

'u001': {'nombre': 'Ana', 'rol': 'admin'},
'u002': {'nombre': 'Carlos', 'rol': 'usuario'},

```

```dart
};

Map<String, dynamic> obtenerUsuario(String id) {

if (!_usuarios.containsKey(id)) {

throw UsuarioNoEncontradoException(id);
}
return _usuarios[id]!;
}

void accederRecursoProtegido(String usuarioId, String
recurso) {

var usuario = obtenerUsuario(usuarioId);
if (usuario['rol'] != 'admin') {

throw PermisoDenegadoException(usuario['nombre'],
recurso);

}
print('Acceso concedido a ${usuario['nombre']} para el
recurso $recurso');

}
}

void main() {

var sistema = SistemaUsuarios();

try {

sistema.obtenerUsuario('u999');
} catch (e) {

print(e); // UsuarioNoEncontradoException: Usuario no

```

encontrado (ID: u999)

```dart
}

try {

sistema.accederRecursoProtegido('u002', 'configuración');
} catch (e) {

print(e); // PermisoDenegadoException: El usuario Carlos no

```

tiene permiso para acceder a configuración

```dart
}

try {

sistema.accederRecursoProtegido('u001', 'configuración');
// Imprime: Acceso concedido a Ana para el recurso

```

configuración

```dart
} catch (e) {

print(e);
}
}

```

Al crear excepciones personalizadas:

Implementa la interfaz Exception (o extiende Error para errores graves).

Proporciona propiedades relevantes para el contexto del error.

1. 2.
Sobrescribe el método toString() para una representación clara del error.

Considera añadir métodos adicionales para extraer información detallada.

#### 7.3.3 Cuándo lanzar excepciones

Las excepciones deben lanzarse cuando se encuentra una condición que impide que el programa continúe normalmente. Algunas pautas sobre cuándo lanzar excepciones:

Errores de validación: Cuando los argumentos de una función no cumplen con los requisitos.

```dart
double calcularAreaRectangulo(double ancho, double alto) {

if (ancho <= 0 || alto <= 0) {

throw ArgumentError('Las dimensiones deben ser positivas');
}
return ancho * alto;
}

```

Estados imposibles: Cuando el programa llega a un estado que no debería ser posible.

```dart
enum Estado { inicial, procesando, completado, error }

void procesarTarea(Estado estadoActual) {

switch (estadoActual) {

case Estado.inicial:

// Iniciar procesamiento
break;
case Estado.procesando:

// Continuar procesamiento
break;
case Estado.completado:
case Estado.error:

// Tareas ya finalizadas
break;
default:

// Este caso no debería ocurrir nunca
throw StateError('Estado desconocido: $estadoActual');
}
}

```

Operaciones fallidas: Cuando una operación no puede completarse correctamente.

Future<String> cargarDatos(String url) async { try {

3. 4.
1. 1.
1.

```dart
// Simular carga de datos
if (!url.startsWith('https://')) {

throw FormatException('URL insegura');
}

// Simular error de red
if (url.contains('error')) {

throw IOException('Error de conexión');
}

return 'Datos cargados de $url';
} catch (e) {

throw Exception('Error al cargar datos: $e');
}
}

```

#### 7.4 Patrones y mejores prácticas

El manejo efectivo de excepciones es crucial para crear aplicaciones robustas. A continuación, se presentan algunos patrones y mejores prácticas para el manejo de excepciones en Dart.

#### 7.4.1 Captura y liberación de recursos

Un patrón común es utilizar bloques try-finally para asegurar que los recursos se liberen correctamente:

```dart
void procesarArchivo(String ruta) {

RandomAccessFile? archivo;

try {

archivo = File(ruta).openSync(mode: FileMode.read);
// Procesar el archivo...
} finally {

// Cerrar el archivo incluso si hubo una excepción
archivo?.closeSync();
}
}

```

En Dart, no existe un equivalente directo a la estructura try-with-resources de Java o using de C#. Sin embargo, puedes crear funciones auxiliares para lograr un comportamiento similar:

T usarRecurso<T, R extends Closeable>(R recurso, T Function(R)

```dart
funcion) {

try {

```

```dart
return funcion(recurso);
} finally {

recurso.close();
}
}

// Interfaz para recursos que pueden cerrarse
abstract class Closeable {

void close();
}

// Implementación de ejemplo
class MiRecurso implements Closeable {

MiRecurso() {

print('Recurso abierto');
}

String obtenerDatos() => 'Datos del recurso';

@override
void close() {

print('Recurso cerrado');
}
}

void main() {

final resultado = usarRecurso(MiRecurso(), (recurso) {

return recurso.obtenerDatos().toUpperCase();
});

print('Resultado: $resultado');
}

```

#### 7.4.2 Excepciones vs. valores de retorno para errores

Existen dos enfoques principales para manejar condiciones de error:

Lanzar excepciones: Útil para condiciones excepcionales que interrumpen el flujo normal.

Devolver valores especiales: Útil para condiciones esperadas que forman parte del flujo normal.

Cuándo usar excepciones:

```dart
int dividir(int a, int b) {

if (b == 0) {

throw IntegerDivisionByZeroException();
}
return a ~/ b;

```

1. 2.

```dart
}

void main() {

try {

print(dividir(10, 0));
} catch (e) {

print('Error: $e');
}
}

```

Cuándo usar valores de retorno:

```dart
class Resultado<T> {

final T? valor;
final String? error;

Resultado.exito(this.valor) : error = null;
Resultado.error(this.error) : valor = null;

bool get esExito => error == null;
}

```

Resultado<int> buscarIndice(List<String> lista, String

```dart
elemento) {

final indice = lista.indexOf(elemento);
if (indice >= 0) {

return Resultado.exito(indice);
} else {

return Resultado.error('Elemento no encontrado: $elemento');
}
}

void main() {

final lista = ['a', 'b', 'c'];

final resultado1 = buscarIndice(lista, 'b');
if (resultado1.esExito) {

print('Índice encontrado: ${resultado1.valor}');
} else {

print(resultado1.error);
}

final resultado2 = buscarIndice(lista, 'z');
if (resultado2.esExito) {

print('Índice encontrado: ${resultado2.valor}');
} else {

print(resultado2.error);
}
}

```

Pautas para decidir:

Usa excepciones para condiciones verdaderamente excepcionales que no deberían ocurrir en el flujo normal.

Usa valores de retorno para condiciones que son parte del comportamiento esperado (como "elemento no encontrado").

Considera el rendimiento: Las excepciones tienen un costo de rendimiento cuando se lanzan, pero no cuando no ocurren.

#### 7.4.3 Manejo de excepciones en código asíncrono

El manejo de excepciones en código asíncrono tiene algunas particularidades:

```dart
Future<void> ejemploAsincrono() async {

try {

print('Iniciando operación asíncrona');
await Future.delayed(Duration(seconds: 1));

// Simular un error
throw Exception('Error en operación asíncrona');

} catch (e) {

print('Error capturado en función asíncrona: $e');
}
}

void main() async {

await ejemploAsincrono();

// También puedes usar then/catchError

```

Future.delayed(Duration(seconds: 1)) .then((_) => throw Exception('Otro error')) .catchError((e) => print('Error capturado con catchError:

```dart
$e'));

// Esperar para ver el resultado del catchError
await Future.delayed(Duration(seconds: 2));
}

```

Zonas Las zonas ( Zone ) en Dart proporcionan un mecanismo para interceptar operaciones asíncronas, incluidas las excepciones no capturadas:

```dart
import 'dart:async';

void main() {

```

```dart
// Crear una zona que capture todas las excepciones no

```

capturadas

```dart
runZonedGuarded(() {

// Código que puede lanzar excepciones asíncronas
Future.delayed(Duration(milliseconds: 100)).then((_) {

throw Exception('Excepción asíncrona no capturada');
});

print('Operación iniciada');
}, (error, stackTrace) {

print('Excepción capturada por la zona: $error');
print('Stack trace: $stackTrace');
});

// Esperar para ver el resultado
Future.delayed(Duration(seconds: 1)).then((_) {

print('Programa finalizado');
});
}

```

#### 7.4.4 Documentación de excepciones

Es una buena práctica documentar las excepciones que puede lanzar una función:

```dart
/// Divide dos números enteros.
///
/// Devuelve el resultado de dividir [dividendo] entre

```

[divisor].

```dart
///
/// Throws:
- /// * [IntegerDivisionByZeroException] si [divisor] es cero.
- /// * [ArgumentError] si alguno de los argumentos es negativo.
- int dividirPositivos(int dividendo, int divisor) {
if (dividendo < 0 || divisor < 0) {

throw ArgumentError('Los argumentos deben ser positivos');
}
if (divisor == 0) {

throw IntegerDivisionByZeroException();
}
return dividendo ~/ divisor;
}

```

Esta documentación ayuda a los usuarios de tu API a entender qué excepciones deben manejar.

Ejercicios - Capítulo 7 Manejo básico de excepciones 1.

Escribe una función que convierta una cadena a un número entero y maneje adecuadamente los errores de formato Implementa una función que divida dos números y maneje la división por cero Crea un programa que lea un archivo y maneje las excepciones relacionadas con archivos Utiliza bloques finally para asegurar la liberación de recursos Excepciones personalizadas Crea una jerarquía de excepciones personalizadas para un sistema de autenticación Implementa excepciones específicas para errores como "usuario no encontrado", "contraseña incorrecta" y "cuenta bloqueada" Añade propiedades relevantes a cada tipo de excepción Escribe un programa que lance y maneje estas excepciones Patrones de manejo de errores Implementa la clase Resultado<T> para manejar operaciones que pueden fallar Crea funciones que utilicen tanto excepciones como valores de retorno para manejar errores Compara ambos enfoques y documenta las ventajas y desventajas de cada uno Implementa un sistema de registro (logging) para excepciones Excepciones en código asíncrono Escribe funciones asíncronas que lancen excepciones Maneja excepciones usando try-catch con async-await Implementa el manejo de errores con then y catchError Utiliza runZonedGuarded para capturar excepciones no manejadas Proyecto integrador Diseña un sistema de gestión de errores para una aplicación de comercio electrónico Implementa excepciones personalizadas para diferentes tipos de errores (inventario, pagos, envíos) Crea un mecanismo para registrar y notificar errores críticos Implementa estrategias de recuperación para diferentes tipos de fallos

2. 3.
4. 5.
6. 7.
8. 9.
10. 11.
12. 13.
14. 15.
16. 17.
18. 19.
20. 21.
22. 23.
24. 25.

<a id="capítulo-8-programación-asíncrona"></a>
### Capítulo 8: Programación asíncrona

La programación asíncrona es fundamental en el desarrollo de aplicaciones modernas, especialmente para operaciones que pueden tomar tiempo, como solicitudes de red, acceso a bases de datos o lectura de archivos. Dart proporciona un conjunto robusto de herramientas para trabajar con código asíncrono, lo que permite crear aplicaciones responsivas y eficientes.

#### 8.1 Fundamentos de la programación asíncrona

La programación asíncrona permite que un programa inicie una operación potencialmente de larga duración y continúe ejecutando otras tareas mientras espera que esa operación se complete, en lugar de bloquearse hasta que termine.

#### 8.1.1 Operaciones síncronas vs. asíncronas

Operaciones síncronas En la programación síncrona, las operaciones se ejecutan secuencialmente, una tras otra. Cada operación debe completarse antes de que comience la siguiente:

```dart
void operacionesSincronas() {

print('Inicio');

// Operación que toma tiempo (simulada)
for (var i = 0; i < 3; i++) {

print('Procesando... ${i + 1}');
}

print('Fin');
}

void main() {

operacionesSincronas();
print('Después de operaciones síncronas');
}

```

Salida:

Inicio Procesando... 1 Procesando... 2 Procesando... 3 Fin Después de operaciones síncronas

Operaciones asíncronas En la programación asíncrona, las operaciones pueden iniciarse y permitir que el programa continúe ejecutándose mientras se completan en segundo plano:

```dart
Future<void> operacionesAsincronas() async {

print('Inicio asíncrono');

// Operación asíncrona (simulada)
await Future.delayed(Duration(seconds: 1), () {

print('Operación asíncrona completada');
});

print('Fin asíncrono');
}

void main() async {

await operacionesAsincronas();
print('Después de operaciones asíncronas');
}

```

Salida:

Inicio asíncrono (espera de 1 segundo) Operación asíncrona completada Fin asíncrono Después de operaciones asíncronas

#### 8.1.2 El event loop de Dart

Dart utiliza un modelo de concurrencia basado en un "event loop" (bucle de eventos) y una única thread de ejecución. Este modelo es similar al utilizado por JavaScript.

¿Cómo funciona el Event Loop?

Dart ejecuta el código síncrono en orden secuencial.

Cuando encuentra una operación asíncrona, la programa para ejecutarse más tarde y continúa con el código siguiente.

Una vez que el código síncrono se ha completado, Dart revisa la cola de eventos (event queue) y ejecuta las tareas pendientes.

```dart
void demostrarEventLoop() {

print('1. Código síncrono inicia');

// Programar una tarea para ejecutarse después (microtask)

```

1. 2.
3.

```dart
scheduleMicrotask(() {

print('4. Esta es una microtarea');
});

// Programar una tarea para el event loop
Future(() {

print('5. Esta es una tarea del event loop');
});

// Otra tarea para el event loop con retraso
Future.delayed(Duration(milliseconds: 100), () {

print('6. Esta tarea tiene retraso');
});

print('2. Más código síncrono');
print('3. Código síncrono termina');
}

void main() {

demostrarEventLoop();
}

```

Salida:

1. Código síncrono inicia
2. Más código síncrono
3. Código síncrono termina
4. Esta es una microtarea
5. Esta es una tarea del event loop
6. Esta tarea tiene retraso
Orden de ejecución:

Todo el código síncrono se ejecuta primero.

Las microtareas (programadas con scheduleMicrotask() ) se ejecutan después del código síncrono pero antes de las tareas del event loop.

Las tareas del event loop (programadas con Future() ) se ejecutan después.

Las tareas con retraso se ejecutan según su tiempo programado.

Este modelo permite que Dart maneje operaciones asíncronas de manera eficiente sin bloquear la thread principal.

#### 8.2 Futures

Un Future representa el resultado de una operación asíncrona. Puede estar en uno de dos estados: incompleto o completado (con un valor o con un error).

1. 2.
3. 4.

#### 8.2.1 Creación y uso básico de futures

Creación de Futures Hay varias formas de crear un Future :

```dart
// Future que se completa inmediatamente con un valor
Future<String> futuroInmediato = Future.value('Resultado
inmediato');

// Future que se completa con un error
Future<String> futuroConError = Future.error('Algo salió mal');

// Future que se completa después de un retraso
Future<String> futuroConRetraso = Future.delayed(

```

Duration(seconds: 2), () => 'Resultado después de 2 segundos',

```dart
);

// Future creado a partir de una función asíncrona
Future<String> futuroDesdeAsync() async {

await Future.delayed(Duration(seconds: 1));
return 'Resultado de función async';
}

```

Uso básico con then, catchError y whenComplete Puedes manejar el resultado de un Future usando los métodos then() , catchError() y whenComplete() :

```dart
void ejemploThenCatchError() {

print('Inicio');

Future<String> futuro = obtenerDatosAsincrono();

```

futuro

```dart
.then((resultado) {

print('Resultado: $resultado');
})
.catchError((error) {

print('Error: $error');
})
.whenComplete(() {

print('Operación finalizada');
});

print('Esperando resultado...');
}

```

```dart
Future<String> obtenerDatosAsincrono() {

// Simular una operación asíncrona que puede fallar
return Future.delayed(Duration(seconds: 2), () {

bool exito = DateTime.now().second % 2 == 0;
if (exito) {

return 'Datos obtenidos correctamente';
} else {

throw Exception('Error al obtener datos');
}
});
}

void main() {

ejemploThenCatchError();

// Para mantener el programa en ejecución mientras se completa

```

el Future

```dart
Future.delayed(Duration(seconds: 3), () {});
}

```

#### 8.2.2 Encadenamiento de futures

Los Futures pueden encadenarse para realizar operaciones secuenciales:

```dart
void encadenamientoFutures() {

print('Inicio de encadenamiento');

Future<int> paso1 = Future.value(5);

```

paso1

```dart
.then((valor) {

print('Paso 1: $valor');
return valor * 2; // Este valor se pasa al siguiente then
})
.then((valor) {

print('Paso 2: $valor');
return Future.delayed(Duration(seconds: 1), () => valor +
3);

})
.then((valor) {

print('Paso 3: $valor');
if (valor > 10) {

throw Exception('Valor demasiado grande');
}
return valor;
})
.then((valor) {

print('Resultado final: $valor');
})
.catchError((e) {

```

```dart
print('Error en el proceso: $e');
});

print('Encadenamiento iniciado');
}

void main() {

encadenamientoFutures();

// Para mantener el programa en ejecución
Future.delayed(Duration(seconds: 2), () {});
}

```

Transformación de valores El método then() permite transformar el valor de un Future :

```dart
Future<String> obtenerNombre() {

return Future.value('Ana García');
}

void transformacionValores() {

```

obtenerNombre() .then((nombre) => nombre.toUpperCase()) .then((nombreMayusculas) => 'Hola, $nombreMayusculas') .then(print); }

#### 8.2.3 Combinación de múltiples futures

Dart proporciona varias formas de trabajar con múltiples Futures:

Future.wait Espera a que se completen todos los Futures y devuelve una lista con sus resultados:

```dart
void ejemploFutureWait() {

print('Inicio de Future.wait');

Future<int> futuro1 = Future.delayed(Duration(seconds: 2), ()
=> 1);

Future<int> futuro2 = Future.delayed(Duration(seconds: 1), ()
=> 2);

Future<int> futuro3 = Future.delayed(Duration(seconds: 3), ()
=> 3);

Future.wait([futuro1, futuro2, futuro3]).then((resultados) {

print('Todos los futuros completados: $resultados');

```

```dart
int suma = resultados.reduce((a, b) => a + b);
print('Suma de resultados: $suma');
}).catchError((e) {

print('Al menos uno de los futuros falló: $e');
});

print('Future.wait iniciado');
}

```

Future.any Devuelve el resultado del primer Future que se complete:

```dart
void ejemploFutureAny() {

print('Inicio de Future.any');

Future<String> futuro1 = Future.delayed(

```

Duration(seconds: 2), () => 'Futuro 1 completado'

```dart
);

Future<String> futuro2 = Future.delayed(

```

Duration(seconds: 1), () => 'Futuro 2 completado'

```dart
);

Future<String> futuro3 = Future.delayed(

```

Duration(seconds: 3), () => 'Futuro 3 completado'

```dart
);

Future.any([futuro1, futuro2, futuro3]).then((resultado) {

print('El primer futuro en completarse: $resultado');
});

print('Future.any iniciado');
}

```

Future.forEach Ejecuta una función asíncrona para cada elemento de una colección, uno tras otro:

```dart
Future<void> ejemploFutureForEach() async {

print('Inicio de Future.forEach');

List<String> elementos = ['A', 'B', 'C'];

await Future.forEach(elementos, (String elemento) async {

await Future.delayed(Duration(seconds: 1));

```

```dart
print('Procesando elemento: $elemento');
});

print('Future.forEach completado');
}

```

#### 8.3 Async y await

Las palabras clave async y await proporcionan una forma más limpia y legible de trabajar con código asíncrono, haciendo que parezca código síncrono.

#### 8.3.1 Funciones async

Una función marcada como async siempre devuelve un Future . Si la función devuelve un valor, este se envuelve automáticamente en un Future :

```dart
// Esta función devuelve Future<String>
Future<String> saludar(String nombre) async {

return 'Hola, $nombre';
}

// Esta función devuelve Future<void>
Future<void> mostrarSaludo() async {

print('Iniciando saludo');
String mensaje = await saludar('Ana');
print(mensaje);
print('Saludo completado');
}

void main() async {

await mostrarSaludo();
}

```

#### 8.3.2 Operador await

El operador await pausa la ejecución de una función async hasta que se complete el Future especificado:

```dart
Future<void> ejemploAwait() async {

print('Inicio');

try {

// Esperar a que se complete el Future antes de continuar
String resultado = await obtenerDatosAsincrono();
print('Resultado: $resultado');

// Este código no se ejecuta hasta que el Future anterior se

```

complete

```dart
int numero = await calcularAsincrono(10);
print('Número calculado: $numero');

} catch (e) {

print('Error capturado: $e');
}

print('Fin');
}

Future<String> obtenerDatosAsincrono() {

return Future.delayed(Duration(seconds: 2), () => 'Datos
obtenidos');
}

Future<int> calcularAsincrono(int valor) {

return Future.delayed(Duration(seconds: 1), () => valor * 2);
}

void main() async {

await ejemploAwait();
}

```

Await en bucles Cuando se usa await en un bucle, las iteraciones se ejecutan secuencialmente:

```dart
Future<void> procesarSecuencialmente() async {

List<int> numeros = [1, 2, 3, 4, 5];

for (int numero in numeros) {

// Cada iteración espera a que se complete la anterior
await procesarNumero(numero);
}

print('Todos los números procesados secuencialmente');
}

Future<void> procesarNumero(int numero) async {

await Future.delayed(Duration(seconds: 1));
print('Procesado número: $numero');
}

```

Si necesitas procesar elementos en paralelo, puedes crear una lista de Futures y usar Future.wait :

```dart
Future<void> procesarEnParalelo() async {

List<int> numeros = [1, 2, 3, 4, 5];

// Crear una lista de Futures (todos comienzan a ejecutarse

```

inmediatamente)

```dart
List<Future<void>> futuros = numeros.map(

```

(numero) => procesarNumero(numero)

```dart
).toList();

// Esperar a que todos se completen
await Future.wait(futuros);

print('Todos los números procesados en paralelo');
}

```

#### 8.3.3 Manejo de errores con async-await

Con async-await , puedes usar bloques try-catch normales para manejar errores:

```dart
Future<void> manejoErroresAsyncAwait() async {

try {

print('Iniciando operación');

await Future.delayed(Duration(seconds: 1));

// Simular un error
await Future<void>.error('Algo salió mal');

// Este código no se ejecutará si hay un error
print('Operación exitosa');

} catch (e) {

print('Error capturado: $e');
} finally {

print('Operación finalizada');
}
}

void main() async {

await manejoErroresAsyncAwait();
}

```

Propagación de errores Si no capturas un error en una función async , este se propaga al llamador:

```dart
Future<void> funcionQuePropagaError() async {

await Future.delayed(Duration(seconds: 1));

```

```dart
throw Exception('Error en función interna');
}

Future<void> funcionIntermedia() async {

// El error se propaga a través de esta función
await funcionQuePropagaError();
}

Future<void> manejarErrorPropagado() async {

try {

await funcionIntermedia();
} catch (e) {

print('Error capturado en el nivel superior: $e');
}
}

void main() async {

await manejarErrorPropagado();
}

```

#### 8.4 Streams

Mientras que un Future representa un único valor asíncrono, un Stream representa una secuencia de valores asíncronos. Los Streams son útiles para manejar eventos repetitivos como clics de usuario, notificaciones o datos que llegan en partes.

#### 8.4.1 Conceptos básicos de streams

Creación de Streams Hay varias formas de crear un Stream :

```dart
// Stream desde una lista
Stream<int> streamDesdeIterable() {

return Stream.fromIterable([1, 2, 3, 4, 5]);
}

// Stream periódico
Stream<int> streamPeriodico() {

return Stream.periodic(Duration(seconds: 1), (contador) =>
contador).take(5);
}

// Stream usando un StreamController
Stream<String> streamConController() {

final controller = StreamController<String>();

// Simular eventos que llegan en diferentes momentos

```

Future.delayed(Duration(seconds: 1), () =>

```dart
controller.add('Evento 1'));

```

Future.delayed(Duration(seconds: 2), () =>

```dart
controller.add('Evento 2'));

Future.delayed(Duration(seconds: 3), () {

controller.add('Evento final');
controller.close();
});

return controller.stream;
}

```

Escucha de Streams Puedes escuchar un Stream usando el método listen :

```dart
void escucharStream() {

final stream = streamConController();

final subscription = stream.listen(

```

(dato) => print('Recibido: $dato'), onError: (error) => print('Error: $error'), onDone: () => print('Stream completado'), cancelOnError: false,

```dart
);

// Cancelar la suscripción después de 5 segundos
Future.delayed(Duration(seconds: 5), () {

subscription.cancel();
print('Suscripción cancelada');
});
}

```

#### 8.4.2 Transformación de streams

Los Streams pueden ser transformados usando varios métodos:

```dart
void transformacionStreams() {

final numeros = Stream.fromIterable([1, 2, 3, 4, 5, 6, 7, 8,
9, 10]);

// Filtrar solo números pares
final pares = numeros.where((numero) => numero % 2 == 0);

// Transformar cada número a su cuadrado
final cuadrados = pares.map((numero) => numero * numero);

// Tomar solo los primeros 3 resultados
final primerosTres = cuadrados.take(3);

```

```dart
// Escuchar el stream transformado

```

primerosTres.listen( (valor) => print('Valor transformado: $valor'), onDone: () => print('Transformación completada'), ); }

Métodos comunes de transformación:

map : Transforma cada elemento.

where : Filtra elementos según una condición.

take : Limita el número de elementos.

skip : Omite un número de elementos.

distinct : Elimina elementos duplicados consecutivos.

timeout : Lanza un error si no hay eventos en un período.

#### 8.4.3 Async* y yield

Dart proporciona las palabras clave async* y yield para crear funciones que generan Streams:

```dart
Stream<int> contarHasta(int max) async* {

for (int i = 1; i <= max; i++) {

// Simular una operación asíncrona
await Future.delayed(Duration(milliseconds: 500));
yield i; // Emite un valor al Stream
}
}

Stream<int> contarPares(int max) async* {

for (int i = 2; i <= max; i += 2) {

await Future.delayed(Duration(milliseconds: 500));
yield i;
}
}

// Combinar Streams con yield*
Stream<int> contarVariosNumeros() async* {

yield* contarHasta(3); // Emite todos los valores de

```

contarHasta

```dart
yield* contarPares(6); // Luego emite todos los valores de

```

contarPares

```dart
}

void main() async {

print('Iniciando conteo');

```

```dart
await for (final numero in contarVariosNumeros()) {

print('Número: $numero');
}

print('Conteo finalizado');
}

```

Diferencia entre yield y yield* yield emite un solo valor al Stream.

yield* emite todos los valores de otro Stream.

#### 8.4.4 Streamcontroller y broadcaststream

StreamController Un StreamController te da control total sobre un Stream, permitiéndote añadir eventos manualmente:

```dart
void ejemploStreamController() {

final controller = StreamController<String>();

// Añadir un listener al stream

```

controller.stream.listen( (dato) => print('Listener recibió: $dato'), onError: (error) => print('Error: $error'), onDone: () => print('Stream cerrado'),

```dart
);

// Añadir eventos al stream
controller.add('Evento 1');
controller.add('Evento 2');

// Añadir un error
controller.addError('Algo salió mal');

// Añadir más eventos
controller.add('Evento 3');

// Cerrar el stream cuando hayas terminado
controller.close();
}

```

BroadcastStream Por defecto, un Stream en Dart solo puede tener un listener. Un BroadcastStream permite múltiples listeners:

```dart
void ejemploBroadcastStream() {

// Crear un StreamController que permita múltiples listeners
final controller = StreamController<int>.broadcast();

// Primer listener

```

controller.stream.listen( (dato) => print('Listener 1: $dato'), onDone: () => print('Stream cerrado para Listener 1'),

```dart
);

// Añadir algunos eventos
controller.add(1);
controller.add(2);

// Segundo listener (solo recibirá eventos futuros)

```

controller.stream.listen( (dato) => print('Listener 2: $dato'), onDone: () => print('Stream cerrado para Listener 2'),

```dart
);

// Añadir más eventos (ambos listeners los recibirán)
controller.add(3);
controller.add(4);

// Cerrar el stream
controller.close();
}

```

#### 8.5 Patrones y mejores prácticas

La programación asíncrona puede ser compleja. Aquí hay algunos patrones y mejores prácticas para trabajar con código asíncrono en Dart.

#### 8.5.1 Manejo de errores asíncronos

Captura de errores en diferentes niveles Es importante capturar errores en el nivel adecuado:

```dart
Future<void> operacionPropensaAErrores() async {

try {

await operacionQuePodriaFallar();
} catch (e) {

// Manejar el error específicamente para esta operación
print('Error en operación: $e');
// Decidir si propagar o no el error
if (e is CriticalError) {

rethrow; // Propagar errores críticos

```

```dart
}
}
}

Future<void> flujoCompleto() async {

try {

await operacionPropensaAErrores();
print('Operación completada con éxito');
} catch (e) {

// Manejar errores propagados
print('Error crítico capturado en el flujo principal: $e');
}
}

```

Zonas para errores no capturados Las zonas pueden capturar errores asíncronos no manejados:

```dart
import 'dart:async';

void main() {

runZonedGuarded(() async {

// Código que puede lanzar errores asíncronos
await Future.delayed(Duration(seconds: 1));
throw Exception('Error asíncrono no capturado');
}, (error, stackTrace) {

print('Error capturado por la zona: $error');
print('Stack trace: $stackTrace');
});
}

```

#### 8.5.2 Cancelación de operaciones asíncronas

Cancelación de Futures Dart no proporciona una forma directa de cancelar un Future en curso, pero puedes implementar un mecanismo de cancelación:

```dart
class CancelableOperation<T> {

final Future<T> _future;
bool _isCanceled = false;

```

CancelableOperation(Future<T> Function() operation)

```dart
: _future = operation();

Future<T?> valueOrCancellation() async {

if (_isCanceled) return null;

```

```dart
return await _future;
}

void cancel() {

_isCanceled = true;
}
}

Future<void> ejemploCancelacion() async {

final operation = CancelableOperation<String>(() async {

await Future.delayed(Duration(seconds: 3));
return 'Operación completada';
});

// Simular cancelación después de 1 segundo
Future.delayed(Duration(seconds: 1), () {

operation.cancel();
print('Operación cancelada');
});

final resultado = await operation.valueOrCancellation();
if (resultado != null) {

print('Resultado: $resultado');
} else {

print('No hay resultado debido a cancelación');
}
}

```

Cancelación de Streams Los Streams proporcionan un mecanismo de cancelación a través de la suscripción:

```dart
void ejemploCancelacionStream() {

final stream = Stream.periodic(Duration(seconds: 1), (i) =>
i).take(10);

final subscription = stream.listen((dato) {

print('Recibido: $dato');

// Cancelar después de recibir 5 elementos
if (dato >= 4) {

subscription.cancel();
print('Suscripción cancelada');
}
});
}

```

#### 8.5.3 Paralelismo vs. concurrencia

Ejecución secuencial Cuando necesitas que las operaciones se ejecuten en orden:

```dart
Future<void> operacionesSecuenciales() async {

print('Inicio de operaciones secuenciales');

final resultado1 = await operacion1();
print('Resultado 1: $resultado1');

final resultado2 = await operacion2(resultado1);
print('Resultado 2: $resultado2');

final resultado3 = await operacion3(resultado2);
print('Resultado 3: $resultado3');

print('Todas las operaciones completadas');
}

Future<String> operacion1() async {

await Future.delayed(Duration(seconds: 1));
return 'Datos de operación 1';
}

Future<String> operacion2(String entrada) async {

await Future.delayed(Duration(seconds: 1));
return 'Procesado: $entrada';
}

Future<String> operacion3(String entrada) async {

await Future.delayed(Duration(seconds: 1));
return 'Resultado final: $entrada';
}

```

Ejecución paralela Cuando las operaciones son independientes y pueden ejecutarse simultáneamente:

```dart
Future<void> operacionesParalelas() async {

print('Inicio de operaciones paralelas');

final futuro1 = operacionIndependiente('A');
final futuro2 = operacionIndependiente('B');
final futuro3 = operacionIndependiente('C');

final resultados = await Future.wait([futuro1, futuro2,
futuro3]);

```

```dart
print('Todos los resultados: $resultados');
}

Future<String> operacionIndependiente(String id) async {

await Future.delayed(Duration(seconds: 1));
return 'Resultado de operación $id';
}

```

#### 8.5.4 Throttling y debouncing

Estas técnicas son útiles para limitar la frecuencia de operaciones asíncronas:

Throttling Limita la frecuencia de ejecución de una función:

```dart
class Throttler {

final Duration interval;
DateTime? _lastExecutionTime;

Throttler(this.interval);

Future<void> throttle(Future<void> Function() action) async {

final now = DateTime.now();

if (_lastExecutionTime == null ||

now.difference(_lastExecutionTime!) > interval) {
_lastExecutionTime = now;
await action();
} else {

print('Acción limitada por throttle');
}
}
}

void main() async {

final throttler = Throttler(Duration(seconds: 2));

// Simular eventos rápidos
for (int i = 0; i < 5; i++) {

await throttler.throttle(() async {

print('Acción ejecutada: ${DateTime.now()}');
});

// Esperar un poco entre intentos
await Future.delayed(Duration(milliseconds: 500));
}
}

```

Debouncing Retrasa la ejecución hasta que no haya nuevas solicitudes durante un período:

```dart
class Debouncer {

final Duration delay;
Timer? _timer;

Debouncer(this.delay);

void debounce(void Function() action) {

_timer?.cancel();
_timer = Timer(delay, action);
}

void cancel() {

_timer?.cancel();
_timer = null;
}
}

void main() async {

final debouncer = Debouncer(Duration(seconds: 1));

// Simular eventos rápidos
for (int i = 0; i < 5; i++) {

print('Evento recibido: $i');
debouncer.debounce(() {

print('Acción ejecutada después del último evento');
});

// Esperar un poco entre eventos
await Future.delayed(Duration(milliseconds: 300));
}

// Esperar para ver el resultado final
await Future.delayed(Duration(seconds: 2));
}

```

Ejercicios - Capítulo 8 Futures básicos Escribe una función que simule la carga de datos desde un servidor con un retraso aleatorio Implementa el manejo de errores usando then y catchError Crea una cadena de operaciones asíncronas que dependen del resultado de la anterior

1. 2.
3. 4.
Utiliza Future.wait para ejecutar múltiples operaciones en paralelo Async y await Reescribe los ejercicios anteriores usando async y await Implementa una función que realice múltiples operaciones asíncronas secuenciales Crea un ejemplo de manejo de errores con try-catch en funciones asíncronas Compara la legibilidad del código con then/catchError versus async/await Streams Crea un Stream que emita números del 1 al 10 con un intervalo de un segundo Implementa transformaciones para filtrar, mapear y limitar los elementos del Stream Escribe una función async* que genere una secuencia de Fibonacci Crea un StreamController y demuestra cómo añadir eventos manualmente Patrones avanzados Implementa un mecanismo de reintentos para operaciones asíncronas que pueden fallar Crea una clase para limitar la tasa de operaciones asíncronas (rate limiting) Implementa un patrón de caché para resultados de operaciones asíncronas Escribe un ejemplo de cancelación de operaciones asíncronas Proyecto integrador Diseña un sistema de descarga de archivos con las siguientes características:

Capacidad para descargar múltiples archivos en paralelo Límite configurable de descargas simultáneas Posibilidad de pausar, reanudar y cancelar descargas Notificaciones de progreso usando Streams Manejo robusto de errores y reintentos automáticos

5. 6.
7. 8.
9. 10.
11. 12.
13. 14.
15. 16.
17. 18.
19. 20.
21. 22.

<a id="parte-3-temas-avanzados-en-dart"></a>
# Parte 3: temas avanzados en Dart

<a id="capítulo-9-bibliotecas-y-paquetes"></a>
### Capítulo 9: Bibliotecas y paquetes

Las bibliotecas y paquetes son fundamentales en el desarrollo moderno de software, ya que permiten organizar, reutilizar y compartir código. Dart tiene un sistema robusto de bibliotecas y un gestor de paquetes llamado Pub que facilita el uso de código de terceros y la distribución de tus propias bibliotecas.

#### 9.1 Sistema de bibliotecas de Dart

Una biblioteca en Dart es una colección de funcionalidades relacionadas, como clases, funciones, variables y constantes, que pueden ser importadas y utilizadas en otros programas.

#### 9.1.1 Bibliotecas integradas

Dart viene con un conjunto de bibliotecas integradas (core libraries) que proporcionan funcionalidades esenciales:

dart:core Esta biblioteca se importa automáticamente en todos los programas Dart y proporciona tipos básicos, colecciones y otras funcionalidades fundamentales:

```dart
// No es necesario importar dart:core explícitamente
void main() {

// Tipos básicos de dart:core
String texto = 'Hola';
int numero = 42;
List<int> lista = [1, 2, 3];
Map<String, int> mapa = {'uno': 1, 'dos': 2};

// Funciones de dart:core
print(texto.toUpperCase());
print(numero.toString());
print(lista.length);
print(mapa.keys);
}

```

dart:async Proporciona clases para programación asíncrona, como Future y Stream :

```dart
import 'dart:async';

void ejemploAsync() async {

// Future
Future<String> futuro = Future.delayed(

```

Duration(seconds: 1), () => 'Completado',

```dart
);

// Stream
StreamController<int> controller = StreamController<int>();
controller.stream.listen((dato) => print('Recibido: $dato'));

// Añadir datos al stream
controller.add(1);
controller.add(2);
controller.close();
}

```

dart:io Proporciona funcionalidades de entrada/salida para aplicaciones que no se ejecutan en un navegador:

```dart
import 'dart:io';

void ejemploIO() {

// Leer un archivo
File file = File('ejemplo.txt');
if (file.existsSync()) {

String contenido = file.readAsStringSync();
print('Contenido del archivo: $contenido');
}

// Escribir en un archivo
file.writeAsStringSync('Nuevo contenido');

// Trabajar con directorios
Directory dir = Directory('mi_directorio');
if (!dir.existsSync()) {

dir.createSync();
}

// Obtener información del sistema
print('Sistema operativo: ${Platform.operatingSystem}');
print('Número de procesadores: $
{Platform.numberOfProcessors}');
}

```

dart:html Proporciona elementos y funcionalidades para programación web:

```dart
import 'dart:html';

void ejemploHTML() {

// Acceder a elementos del DOM
Element? boton = querySelector('#miBoton');

// Añadir un evento
boton?.onClick.listen((event) {

window.alert('¡Botón presionado!');
});

// Crear un nuevo elemento
DivElement div = DivElement();
div.text = 'Nuevo elemento';
div.style.color = 'red';

// Añadir el elemento al DOM
document.body?.append(div);
}

```

Otras bibliotecas importantes dart:convert : Para codificación y decodificación de formatos como JSON, UTF-8, etc.

dart:math : Para funciones matemáticas.

dart:collection : Para colecciones especializadas.

dart:mirrors : Para reflexión (metaprogramación).

dart:isolate : Para concurrencia mediante aislados.

#### 9.1.2 Creación de bibliotecas

Puedes crear tus propias bibliotecas para organizar y reutilizar tu código:

Estructura básica de una biblioteca

```dart
// archivo: mi_biblioteca.dart

// Biblioteca principal
library mi_biblioteca;

// Importaciones
import 'dart:math';

```

```dart
// Partes de la biblioteca
part 'src/utilidades.dart';
part 'src/modelos.dart';

// Exportaciones (para re-exportar otras bibliotecas)
export 'otra_biblioteca.dart' show ClaseUtil;

// Variables y constantes públicas
const String VERSION = '1.0.0';

// Clases públicas
class MiClase {

void metodoPublico() {

print('Método público');
}

void _metodoPrivado() {

print('Método privado');
}
}

// Funciones públicas
int sumar(int a, int b) => a + b;

// Funciones privadas
void _funcionPrivada() {

print('Esta función es privada a la biblioteca');
}

```

Uso de la directiva part La directiva part permite dividir una biblioteca en múltiples archivos:

```dart
// archivo: src/utilidades.dart

// Indica que este archivo es parte de mi_biblioteca.dart
part of '../mi_biblioteca.dart';

// Funciones de utilidad
String formatearFecha(DateTime fecha) {

return '${fecha.day}/${fecha.month}/${fecha.year}';
}

// archivo: src/modelos.dart

// Indica que este archivo es parte de mi_biblioteca.dart
part of '../mi_biblioteca.dart';

// Clases de modelo

```

```dart
class Usuario {

final String nombre;
final int edad;

Usuario(this.nombre, this.edad);
}

```

Uso de la biblioteca

```dart
// archivo: programa_principal.dart

import 'mi_biblioteca.dart';

void main() {

print('Versión: $VERSION');

var miClase = MiClase();
miClase.metodoPublico();

print('2 + 3 = ${sumar(2, 3)}');

var fecha = DateTime.now();
print('Fecha actual: ${formatearFecha(fecha)}');

var usuario = Usuario('Ana', 30);
print('Usuario: ${usuario.nombre}, ${usuario.edad} años');
}

```

#### 9.1.3 Importación y exportación

Dart proporciona varias formas de importar y exportar bibliotecas:

Importación básica

```dart
// Importar una biblioteca completa
import 'dart:math';

// Importar una biblioteca local
import 'mi_biblioteca.dart';

// Importar una biblioteca de paquete
import 'package:http/http.dart';

```

Importación con prefijo Para evitar conflictos de nombres, puedes usar un prefijo:

```dart
import 'dart:math' as math;
import 'package:mi_paquete/math.dart' as mi_math;

void main() {

// Usar el prefijo para distinguir entre funciones con el

```

mismo nombre

```dart
print(math.sin(0.5));
print(mi_math.sin(0.5));
}

```

Importación selectiva Puedes importar solo partes específicas de una biblioteca:

```dart
// Importar solo lo que necesitas
import 'package:mi_paquete/utilidades.dart' show
formatearFecha, calcularEdad;

// Importar todo excepto lo que no necesitas
import 'package:mi_paquete/constantes.dart' hide
DEPRECATED_CONSTANT;

```

Exportación La directiva export permite re-exportar otras bibliotecas:

```dart
// archivo: mi_paquete.dart

// Re-exportar bibliotecas para proporcionar una API unificada
export 'src/modelos.dart';
export 'src/utilidades.dart';
export 'src/constantes.dart' show VERSION, API_KEY;

```

Esto permite a los usuarios importar una sola biblioteca en lugar de múltiples:

```dart
// En lugar de esto:
- import 'package:mi_paquete/src/modelos.dart';
- import 'package:mi_paquete/src/utilidades.dart';
- import 'package:mi_paquete/src/constantes.dart';
// Pueden hacer esto:
import 'package:mi_paquete/mi_paquete.dart';

```

#### 9.2 Sistema de paquetes pub

Pub es el gestor de paquetes de Dart, similar a npm para JavaScript o pip para Python.

Permite compartir y reutilizar código entre diferentes proyectos y desarrolladores.

#### 9.2.1 Estructura de un paquete

Un paquete Dart típico tiene la siguiente estructura:

mi_paquete/ ├──.dart_tool/

# Directorio generado por Dart (no

editar) ├──.packages

# Archivo generado por Dart (no

editar) ├──lib/

# Código fuente público del paquete

│ ├──mi_paquete.dart

# Punto de entrada principal

│ └──src/

# Código fuente interno (no público)

│ ├──modelos.dart │ └──utilidades.dart ├──test/

# Pruebas unitarias y de integración

├──example/

# Ejemplos de uso del paquete

├──bin/

# Ejecutables (si el paquete los

proporciona) ├──web/

# Código específico para web (si

aplica) ├──pubspec.yaml

# Configuración del paquete y

dependencias ├──pubspec.lock

# Versiones exactas de dependencias

(generado) ├──CHANGELOG.md

# Registro de cambios

├──LICENSE

# Licencia del paquete

└──README.md

# Documentación principal

pubspec.yaml El archivo pubspec.yaml es el corazón de un paquete Dart. Define metadatos, dependencias y configuraciones:

name: mi_paquete description: Una descripción concisa del paquete. versión: 1.0.0 environment:

sdk: '>=2.12.0 <3.0.0' dependencies:

http: ^0.13.3 path: ^1.8.0

dev_dependencies:

test: ^1.17.0 lints: ^1.0.0

# Configuraciones adicionales

homepage: https://github.com/usuario/mi_paquete repository: https://github.com/usuario/mi_paquete documentation: https://mi-documentacion.com

#### 9.2.2 Uso de dependencias

Especificación de dependencias En el archivo pubspec.yaml , puedes especificar dependencias de varias formas:

dependencies:

# Desde pub.dev con una versión específica

http: '0.13.3'

# Desde pub.dev con un rango de versiones

path: '>=1.8.0 <2.0.0'

# Desde pub.dev con versión compatible (^)

collection: ^1.15.0

# Cualquier versión compatible con 1.15.0

# Desde un repositorio git

mi_biblioteca:

git:

url: https://github.com/usuario/mi_biblioteca.git ref: main

# Rama, tag o commit

# Desde un path local

mi_otra_biblioteca:

path: ../mi_otra_biblioteca Instalación de dependencias Para instalar las dependencias especificadas en pubspec.yaml :

dart pub get O si estás usando Flutter:

flutter pub get

Actualización de dependencias Para actualizar a las últimas versiones compatibles:

dart pub upgrade Para actualizar a las últimas versiones, incluso si rompen la compatibilidad:

dart pub upgrade --major-versions

#### 9.2.3 Publicación de paquetes

Puedes publicar tus propios paquetes en pub.dev, el repositorio oficial de paquetes Dart:

Preparación para publicación Asegúrate de que tu pubspec.yaml esté completo y correcto.

Verifica que tu paquete cumpla con las convenciones de Dart.

Ejecuta el analizador para verificar problemas:

dart analyze Ejecuta las pruebas:

dart test Verifica que tu paquete sea válido para publicación:

dart pub publish --dry-run Publicación Cuando estés listo para publicar:

dart pub publish La primera vez que publiques, se te pedirá que te autentiques con tu cuenta de Google.

1. 2.
3. 1.
1.

Actualización de un paquete publicado Actualiza el número de versión en pubspec.yaml siguiendo Semantic Versioning.

Actualiza CHANGELOG.md con los cambios realizados.

Ejecuta dart pub publish nuevamente.

#### 9.3 Bibliotecas populares

El ecosistema de Dart cuenta con numerosas bibliotecas que facilitan el desarrollo. A continuación, se presentan algunas de las más populares y útiles.

#### 9.3.1 Bibliotecas para HTTP y redes

http La biblioteca http proporciona una forma sencilla de realizar solicitudes HTTP:

```dart
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<void> obtenerDatos() async {

final url = Uri.parse('https://jsonplaceholder.typicode.com/
posts/1');

final respuesta = await http.get(url);

if (respuesta.statusCode == 200) {

final datos = jsonDecode(respuesta.body);
print('Título: ${datos['title']}');
print('Cuerpo: ${datos['body']}');
} else {

print('Error: ${respuesta.statusCode}');
}
}

```

dio dio es una potente biblioteca HTTP con características avanzadas:

```dart
import 'package:dio/dio.dart';

Future<void> ejemploDio() async {

final dio = Dio();

// Configuración global
dio.options.baseUrl = 'https://api.ejemplo.com';
dio.options.connectTimeout = 5000; // 5 segundos
dio.options.receiveTimeout = 3000; // 3 segundos

```

1. 2.
3.

```dart
// Interceptores
dio.interceptors.add(LogInterceptor(responseBody: true));

try {

// GET con parámetros
final respuesta = await dio.get(

```

'/usuarios',

```dart
queryParameters: {'rol': 'admin'},
);
print('Usuarios: ${respuesta.data}');

// POST con datos
final respuestaPost = await dio.post(

```

'/usuarios',

```dart
data: {

```

'nombre': 'Ana', 'email': 'ana@ejemplo.com',

```dart
},
);
print('Usuario creado: ${respuestaPost.data}');

} catch (e) {

if (e is DioError) {

print('Error DIO: ${e.message}');
print('Datos de error: ${e.response?.data}');
} else {

print('Error: $e');
}
}
}

```

web_socket_channel Para comunicación en tiempo real mediante WebSockets:

```dart
import 'package:web_socket_channel/web_socket_channel.dart';

void conectarWebSocket() {

final wsUrl = Uri.parse('wss://echo.websocket.org');
final channel = WebSocketChannel.connect(wsUrl);

// Enviar mensaje
channel.sink.add('Hola, WebSocket!');

// Escuchar mensajes

```

channel.stream.listen(

```dart
(mensaje) {

print('Mensaje recibido: $mensaje');
channel.sink.close();

```

```dart
},

```

onError: (error) => print('Error: $error'), onDone: () => print('Conexión cerrada'),

```dart
);
}

```

#### 9.3.2 Bibliotecas para manejo de datos

json_serializable Facilita la serialización y deserialización de JSON:

```dart
// usuario.dart
import 'package:json_annotation/json_annotation.dart';

// Este archivo se genera automáticamente con build_runner
part 'usuario.g.dart';

```

@JsonSerializable()

```dart
class Usuario {

final String nombre;
final int edad;

```

@JsonKey(name: 'correo_electronico')

```dart
final String email;

Usuario(this.nombre, this.edad, this.email);

// Métodos generados automáticamente

```

factory Usuario.fromJson(Map<String, dynamic> json) =>

```dart
_$UsuarioFromJson(json);

Map<String, dynamic> toJson() => _$UsuarioToJson(this);
}

```

Para generar el código necesario:

dart pub run build_runner build hive Una base de datos ligera y rápida para almacenamiento local:

```dart
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

```

@HiveType(typeId: 0)

```dart
class Persona {

```

@HiveField(0)

```dart
final String nombre;

```

@HiveField(1)

```dart
final int edad;

Persona(this.nombre, this.edad);
}

Future<void> ejemploHive() async {

// Inicializar Hive
await Hive.initFlutter();

// Registrar adaptadores
Hive.registerAdapter(PersonaAdapter());

// Abrir una caja (box)
final personasBox = await Hive.openBox<Persona>('personas');

// Guardar datos
await personasBox.put('ana', Persona('Ana', 30));
await personasBox.put('carlos', Persona('Carlos', 25));

// Leer datos
final ana = personasBox.get('ana');
print('Nombre: ${ana?.nombre}, Edad: ${ana?.edad}');

// Actualizar datos
await personasBox.put('ana', Persona('Ana García', 31));

// Eliminar datos
await personasBox.delete('carlos');

// Cerrar la caja
await personasBox.close();
}

```

sqflite Para trabajar con bases de datos SQLite:

```dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

Future<void> ejemploSqflite() async {

// Obtener la ruta de la base de datos
final dbPath = await getDatabasesPath();
final path = join(dbPath, 'mi_db.db');

// Abrir la base de datos

```

```dart
final database = await openDatabase(

```

path, versión: 1,

```dart
onCreate: (db, version) {

// Crear tablas
return db.execute(

```

'CREATE TABLE usuarios(id INTEGER PRIMARY KEY, nombre TEXT, edad INTEGER)',

```dart
);
},
);

// Insertar datos

```

await database.insert( 'usuarios',

```dart
{'nombre': 'Ana', 'edad': 30},

```

conflictAlgorithm: ConflictAlgorithm.replace,

```dart
);

// Consultar datos
final List<Map<String, dynamic>> usuarios = await
database.query('usuarios');

for (var usuario in usuarios) {

print('ID: ${usuario['id']}, Nombre: ${usuario['nombre']},
Edad: ${usuario['edad']}');

}

// Actualizar datos

```

await database.update( 'usuarios',

```dart
{'nombre': 'Ana García', 'edad': 31},

```

where: 'id = ?', whereArgs: [1],

```dart
);

// Eliminar datos

```

await database.delete( 'usuarios', where: 'id = ?', whereArgs: [1],

```dart
);

// Cerrar la base de datos
await database.close();
}

```

#### 9.3.3 Bibliotecas para interfaz de usuario

flutter_bloc Para gestión de estado en aplicaciones Flutter:

```dart
import 'package:flutter_bloc/flutter_bloc.dart';

// Eventos
abstract class ContadorEvento {}
class Incrementar extends ContadorEvento {}
class Decrementar extends ContadorEvento {}

// Estado
class ContadorEstado {

final int valor;
ContadorEstado(this.valor);
}

// Bloc
class ContadorBloc extends Bloc<ContadorEvento, ContadorEstado>
{

ContadorBloc() : super(ContadorEstado(0)) {

on<Incrementar>((event, emit) {

emit(ContadorEstado(state.valor + 1));
});

on<Decrementar>((event, emit) {

emit(ContadorEstado(state.valor - 1));
});
}
}

// Uso en Flutter
// BlocProvider(
// create: (context) => ContadorBloc(),
// child: MiWidget(),
// )

```

provider Una solución más sencilla para la gestión de estado:

```dart
import 'package:provider/provider.dart';

class ContadorModelo extends ChangeNotifier {

int _contador = 0;

int get contador => _contador;

void incrementar() {

_contador++;
notifyListeners();
}

```

```dart
void decrementar() {

_contador--;
notifyListeners();
}
}

// Uso en Flutter
// ChangeNotifierProvider(
// create: (context) => ContadorModelo(),
// child: MiWidget(),
// )

```

get_it Un localizador de servicios para inyección de dependencias:

```dart
import 'package:get_it/get_it.dart';

// Singleton global
final getIt = GetIt.instance;

// Configuración
void configurarDependencias() {

// Registro como singleton
getIt.registerSingleton<BaseDeDatos>(BaseDeDatosImpl());

// Registro como factory (nueva instancia cada vez)

```

getIt.registerFactory<RepositorioUsuarios>(() =>

```dart
RepositorioUsuariosImpl());

// Registro como singleton perezoso (se crea en el primer uso)

```

getIt.registerLazySingleton<ServicioAutenticacion>(() =>

```dart
ServicioAutenticacionImpl());
}

// Uso
final db = getIt<BaseDeDatos>();
final repo = getIt<RepositorioUsuarios>();

```

#### 9.3.4 Bibliotecas para pruebas

test La biblioteca estándar para pruebas en Dart:

```dart
import 'package:test/test.dart';

int sumar(int a, int b) => a + b;

```

```dart
void main() {

group('Pruebas de la función sumar', () {

test('Suma de números positivos', () {

expect(sumar(2, 3), equals(5));
});

test('Suma con cero', () {

expect(sumar(5, 0), equals(5));
expect(sumar(0, 5), equals(5));
});

test('Suma de números negativos', () {

expect(sumar(-2, -3), equals(-5));
});
});
}

```

mockito Para crear objetos simulados (mocks) en pruebas:

```dart
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:test/test.dart';

// Interfaces
abstract class RepositorioUsuarios {

Future<List<Usuario>> obtenerTodos();
Future<Usuario> obtenerPorId(int id);
}

class Usuario {

final int id;
final String nombre;

Usuario(this.id, this.nombre);
}

// Clase a probar
class ServicioUsuarios {

final RepositorioUsuarios repositorio;

ServicioUsuarios(this.repositorio);

Future<String> obtenerNombreUsuario(int id) async {

final usuario = await repositorio.obtenerPorId(id);
return usuario.nombre;
}
}

```

```dart
// Generar mock

```

@GenerateMocks([RepositorioUsuarios])

```dart
void main() {

late MockRepositorioUsuarios mockRepositorio;
late ServicioUsuarios servicio;

setUp(() {

mockRepositorio = MockRepositorioUsuarios();
servicio = ServicioUsuarios(mockRepositorio);
});

```

test('obtenerNombreUsuario devuelve el nombre correcto', ()

```dart
async {

// Configurar el mock

```

when(mockRepositorio.obtenerPorId(1))

```dart
.thenAnswer((_) async => Usuario(1, 'Ana'));

// Ejecutar el método a probar
final nombre = await servicio.obtenerNombreUsuario(1);

// Verificar el resultado
expect(nombre, equals('Ana'));

// Verificar que el método fue llamado
verify(mockRepositorio.obtenerPorId(1)).called(1);
});
}

```

#### 9.4 Creación de un paquete

Crear tu propio paquete es una excelente manera de organizar y compartir tu código. A continuación, se presenta una guía paso a paso para crear un paquete Dart.

#### 9.4.1 Configuración inicial

Crear la estructura del paquete

# Crear el directorio del paquete

mkdir mi_paquete cd mi_paquete

# Inicializar un paquete Dart

dart create --template=package .

Esto creará la estructura básica de un paquete Dart:

mi_paquete/ ├── .gitignore ├── CHANGELOG.md ├── README.md ├── analysis_options.yaml ├── lib/ │ ├── mi_paquete.dart │ └── src/ │ └── mi_paquete_base.dart ├── pubspec.yaml └── test/ └── mi_paquete_test.dart

Configurar pubspec.yaml Edita el archivo pubspec.yaml para incluir la información de tu paquete:

name: mi_paquete description: Una descripción clara y concisa de lo que hace tu paquete. version: 0.1.0 homepage: https://github.com/tu_usuario/mi_paquete environment:

sdk: '>=2.12.0 <3.0.0' dependencies:

# Dependencias de producción

path: ^1.8.0 dev_dependencies:

# Dependencias de desarrollo

lints: ^1.0.0 test: ^1.16.0

#### 9.4.2 Desarrollo del paquete

Implementar la API pública Edita el archivo principal ( lib/mi_paquete.dart ) para definir la API pública de tu paquete:

```dart
/// Biblioteca para [descripción breve].
///
/// Más detalles sobre lo que hace el paquete y cómo usarlo.
library mi_paquete;

```

```dart
// Exportar clases y funciones públicas
export 'src/calculadora.dart';
export 'src/formateador.dart';

// Funcionalidad pública directa
const String version = '0.1.0';

/// Función de utilidad pública.
String saludar(String nombre) => 'Hola, $nombre!';

```

Implementar clases y funciones internas Crea archivos en el directorio lib/src/ para implementar la funcionalidad interna:

```dart
// lib/src/calculadora.dart
/// Clase para realizar operaciones matemáticas.
class Calculadora {

/// Suma dos números.
double sumar(double a, double b) => a + b;

/// Resta dos números.
double restar(double a, double b) => a - b;

/// Multiplica dos números.
double multiplicar(double a, double b) => a * b;

/// Divide dos números.
///
/// Lanza [ArgumentError] si [b] es cero.
double dividir(double a, double b) {

if (b == 0) {

throw ArgumentError('No se puede dividir por cero');
}
return a / b;
}
}

// lib/src/formateador.dart
/// Clase para formatear valores.
class Formateador {

/// Formatea un número con el número especificado de

```

decimales.

```dart
String formatearNumero(double numero, {int decimales = 2}) {

return numero.toStringAsFixed(decimales);
}

/// Formatea una fecha en formato dd/mm/yyyy.
String formatearFecha(DateTime fecha) {

return '${fecha.day.toString().padLeft(2, '0')}/'

```

```dart
'${fecha.month.toString().padLeft(2, '0')}/'
'${fecha.year}';
}
}

```

#### 9.4.3 Documentación y pruebas

Escribir pruebas Crea pruebas para verificar que tu paquete funciona correctamente:

```dart
// test/calculadora_test.dart
import 'package:test/test.dart';
import 'package:mi_paquete/mi_paquete.dart';

void main() {

late Calculadora calculadora;

setUp(() {

calculadora = Calculadora();
});

group('Calculadora', () {

test('sumar', () {

expect(calculadora.sumar(2, 3), equals(5));
expect(calculadora.sumar(-1, 1), equals(0));
expect(calculadora.sumar(0.1, 0.2), closeTo(0.3, 0.0001));
});

test('restar', () {

expect(calculadora.restar(5, 3), equals(2));
expect(calculadora.restar(3, 5), equals(-2));
});

test('multiplicar', () {

expect(calculadora.multiplicar(2, 3), equals(6));
expect(calculadora.multiplicar(0, 5), equals(0));
});

test('dividir', () {

expect(calculadora.dividir(6, 3), equals(2));
expect(calculadora.dividir(5, 2), equals(2.5));

```

expect(() => calculadora.dividir(5, 0),

```dart
throwsArgumentError);

});
});
}

```

Documentar el código

Asegúrate de documentar todas las clases, métodos y funciones públicas:

Usa comentarios de documentación ( /// ) antes de cada elemento público.

Describe qué hace cada elemento, sus parámetros y valores de retorno.

Menciona las excepciones que pueden ser lanzadas.

Proporciona ejemplos de uso cuando sea apropiado.

Actualizar README.md El archivo README.md es lo primero que verán los usuarios de tu paquete. Debe incluir:

Una descripción clara del paquete.

Instrucciones de instalación.

Ejemplos de uso básicos.

Documentación más detallada o enlaces a ella.

Información sobre cómo contribuir.

# Mi paquete

Una biblioteca Dart que proporciona funcionalidades para cálculos matemáticos y formateo de valores.

## Instalación

```yaml dependencies: mi_paquete: ^0.1.0

### Uso

```dart
import 'package:mi_paquete/mi_paquete.dart'; void main() { // Usar la calculadora final calculadora = Calculadora(); print('2 + 3 = ${calculadora.sumar(2, 3)}');

// Usar el formateador final formateador = Formateador(); print('Número formateado: $ {formateador.formatearNumero(3.14159, decimales: 3)}'); print('Fecha actual: $ {formateador.formatearFecha(DateTime.now())}'); // Usar función de utilidad

```

1. 2.
3. 4.
1. 2.
3. 4.
5.

print(saludar('Mundo'));
}

### Características

Operaciones matemáticas básicas

Formateo de números y fechas

Funciones de utilidad

### Documentación adicional

Para más detalles, consulta la documentación completa.

### Licencia

Este proyecto está licenciado bajo la Licencia MIT - ver el archivo LICENSE para más

detalles.

**Actualizar CHANGELOG.md**

Mantén un registro de los cambios en tu paquete:

```markdown

# Changelog

## 0.1.0

- Versión inicial - Implementación de la clase Calculadora - Implementación de la clase Formateador - Función de utilidad saludar
#### 9.4.4 Publicación y mantenimiento

Ejecutar pruebas y análisis Antes de publicar, verifica que todo funcione correctamente:

# Ejecutar el analizador

dart analyze

# Ejecutar las pruebas

dart test

Publicar el paquete Cuando estés listo para publicar:

# Verificar que todo esté en orden

dart pub publish --dry-run

# Publicar el paquete

dart pub publish Mantener el paquete Responde a los problemas y solicitudes de los usuarios.

Actualiza el paquete regularmente.

Sigue las prácticas de versionado semántico:

Incrementa la versión MAJOR cuando haces cambios incompatibles.

Incrementa la versión MINOR cuando añades funcionalidad de manera compatible.

Incrementa la versión PATCH cuando corriges errores de manera compatible.

Ejercicios - Capítulo 9 Uso de bibliotecas integradas Crea un programa que utilice la biblioteca dart:io para leer y escribir archivos Implementa un programa que use dart:convert para codificar y decodificar datos JSON Escribe un programa que utilice dart:math para generar números aleatorios y realizar cálculos matemáticos Crea una aplicación de consola que utilice dart:async para operaciones asíncronas Creación de bibliotecas Diseña una biblioteca para manipulación de cadenas con funciones como capitalizar, truncar, etc.

Implementa una biblioteca para operaciones con fechas que extienda las funcionalidades de DateTime Crea una biblioteca para validación de datos (email, teléfono, etc.) Organiza tu biblioteca en múltiples archivos usando la directiva part Uso de paquetes externos Crea un proyecto que utilice el paquete http para obtener datos de una API REST

1. 2.
3. 4.
5. 6.
1. 2.
3. 4.
5. 6.
7. 8.
9. 10.
11. 12.
Implementa un programa que use sqflite para almacenar y recuperar datos Escribe una aplicación que utilice path_provider para trabajar con archivos en diferentes plataformas Crea un proyecto que use intl para internacionalización y formateo Creación de un paquete Diseña e implementa un paquete Dart con una funcionalidad específica Escribe pruebas unitarias completas para tu paquete Documenta todas las clases y métodos públicos Prepara el paquete para publicación (sin publicarlo realmente) Proyecto integrador Crea una aplicación de gestión de tareas que utilice:

Bibliotecas integradas para operaciones básicas Un paquete externo para almacenamiento persistente Tu propia biblioteca para lógica de negocio Documentación completa del código Pruebas unitarias para verificar la funcionalidad

<a id="capítulo-10-integración-con-flutter"></a>
### Capítulo 10: Integración con Flutter

Flutter es un framework de UI desarrollado por Google que utiliza Dart como lenguaje de programación. Permite crear aplicaciones nativas multiplataforma para móvil, web y escritorio a partir de una única base de código. En este capítulo, exploraremos cómo Dart se integra con Flutter y cómo aprovechar las características del lenguaje para desarrollar aplicaciones Flutter eficientes y mantenibles.

#### 10.1 Introducción a Flutter

Flutter es un SDK (Software Development Kit) de código abierto que permite crear interfaces de usuario hermosas y nativas para múltiples plataformas con un único código base.

13. 14.
15. 16.
17. 18.
19. 20.
21. 22.

#### 10.1.1 ¿Qué es Flutter?

Flutter es un framework de UI completo que incluye widgets, un motor de renderizado, APIs para pruebas y integración, y herramientas de línea de comandos. Sus principales características son:

Desarrollo multiplataforma: Permite crear aplicaciones para iOS, Android, web, Windows, macOS y Linux con un solo código base.

Hot Reload: Permite ver los cambios en el código casi instantáneamente sin perder el estado de la aplicación.

Widgets personalizables: Proporciona un conjunto rico de widgets que siguen los principios de diseño de Material Design y Cupertino (iOS).

Rendimiento nativo: Las aplicaciones Flutter se compilan a código nativo, lo que resulta en un rendimiento similar al de las aplicaciones nativas.

Comunidad activa: Cuenta con una comunidad grande y creciente de desarrolladores.

#### 10.1.2 Relación entre Dart y Flutter

Dart fue elegido como el lenguaje para Flutter por varias razones:

Compilación AOT (Ahead of Time): Dart puede compilarse a código nativo, lo que permite un rendimiento óptimo en dispositivos móviles.

Compilación JIT (Just in Time): Durante el desarrollo, Dart utiliza compilación JIT, lo que permite características como Hot Reload.

Garbage collection: Dart incluye un recolector de basura optimizado para interfaces de usuario, con pausas cortas y predecibles.

Lenguaje orientado a objetos: El modelo de programación orientada a objetos de Dart se alinea bien con el sistema de widgets de Flutter.

Asincronía nativa: Las características asíncronas de Dart (Future, Stream, async/ await) son ideales para la programación reactiva necesaria en aplicaciones móviles.

#### 10.1.3 Instalación y configuración

Para comenzar a desarrollar con Flutter, necesitas instalar el SDK de Flutter:

Instalación Descarga el SDK de Flutter desde flutter.dev

1. 2.
3. 4.
5. 1.
Extrae el archivo en la ubicación deseada (por ejemplo, C:\flutter en Windows o /Users/<tu-usuario>/flutter en macOS) Añade el directorio flutter/bin a tu PATH Ejecuta flutter doctor para verificar si hay dependencias adicionales que necesites instalar

# Verificar la instalación

flutter doctor

# Actualizar Flutter

flutter upgrade

# Ver la versión instalada

flutter --versión Configuración del editor Flutter funciona bien con varios editores, pero los más populares son:

Visual Studio Code:

Instala la extensión "Flutter" desde el marketplace La extensión proporciona funciones como completado de código, snippets, depuración y Hot Reload Android Studio / IntelliJ IDEA:

Instala el plugin "Flutter" desde Preferences > Plugins El plugin proporciona un conjunto completo de herramientas para desarrollo Flutter Crear un nuevo proyecto

# Crear un nuevo proyecto Flutter

flutter create mi_app_flutter

# Entrar al directorio del proyecto

cd mi_app_flutter

# Ejecutar la aplicación

flutter run

2. 3.
4.

#### 10.2 Widgets y estructura de una aplicación Flutter

Flutter utiliza un enfoque declarativo para construir interfaces de usuario, donde todo es un widget. Comprender cómo funcionan los widgets y cómo se estructura una aplicación Flutter es fundamental para aprovechar al máximo Dart en este contexto.

#### 10.2.1 Conceptos básicos de widgets

En Flutter, los widgets son los bloques de construcción básicos de la interfaz de usuario.

Un widget puede ser tan simple como un botón o tan complejo como una aplicación completa.

Tipos de widgets Widgets de diseño: Controlan cómo se organizan otros widgets (Row, Column, Stack, Container).

Widgets de UI: Elementos visuales como botones, texto e imágenes (Text, Button, Image).

Widgets de estado: Manejan el estado y la interactividad (StatefulWidget).

Widgets de navegación: Controlan la navegación entre pantallas (Navigator, Routes).

Ejemplo de widgets básicos

```dart
import 'package:flutter/material.dart';

void main() {

runApp(MiApp());
}

class MiApp extends StatelessWidget {

@override
Widget build(BuildContext context) {

return MaterialApp(

```

title: 'Mi Primera App Flutter', theme: ThemeData( primarySwatch: Colors.blue, ), home: MiPaginaInicio(),

```dart
);
}
}

class MiPaginaInicio extends StatelessWidget {

@override
Widget build(BuildContext context) {

return Scaffold(

```

1. 2.
3. 4.
appBar: AppBar( title: Text('Página de Inicio'), ), body: Center( child: Column( mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[ Text( 'Bienvenido a Flutter', style: TextStyle(fontSize: 24), ), SizedBox(height: 20), ElevatedButton(

```dart
onPressed: () {

print('Botón presionado');
},

```

child: Text('Presionar'), ), ], ), ),

```dart
);
}
}

```

#### 10.2.2 Statelesswidget VS statefulwidget

Flutter tiene dos tipos principales de widgets según cómo manejan el estado:

StatelessWidget Un StatelessWidget es inmutable, lo que significa que sus propiedades no pueden cambiar durante su vida útil. Es ideal para partes de la interfaz que no cambian basadas en interacciones del usuario o datos que cambian con el tiempo.

```dart
class SaludoWidget extends StatelessWidget {

final String nombre;

// Constructor
const SaludoWidget({Key? key, required this.nombre}) :
super(key: key);

@override
Widget build(BuildContext context) {

return Container(

```

padding: EdgeInsets.all(16.0), decoration: BoxDecoration( color: Colors.blue.shade100, borderRadius: BorderRadius.circular(8.0),

), child: Text( 'Hola, $nombre!', style: TextStyle(fontSize: 20), ),

```dart
);
}
}

```

StatefulWidget Un StatefulWidget puede cambiar su apariencia en respuesta a eventos o cuando sus datos cambian. Consta de dos clases: la clase widget en sí (que es inmutable) y una clase State asociada (que es mutable).

```dart
class Contador extends StatefulWidget {

const Contador({Key? key}) : super(key: key);

@override
_ContadorState createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {

int _contador = 0;

void _incrementarContador() {

setState(() {

_contador++;
});
}

@override
Widget build(BuildContext context) {

return Column(

```

mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[ Text( 'Contador: $_contador', style: TextStyle(fontSize: 24), ), SizedBox(height: 20), ElevatedButton( onPressed: _incrementarContador, child: Text('Incrementar'), ), ],

```dart
);
}
}

```

Cuándo usar cada uno Usa StatelessWidget cuando la parte de la UI que estás construyendo no depende de nada más que de la configuración de información y el contexto de construcción.

Usa StatefulWidget cuando la parte de la UI puede cambiar dinámicamente, como cuando responde a interacciones del usuario o cuando cambia con el tiempo.

#### 10.2.3 Estructura de una aplicación Flutter

Una aplicación Flutter típica sigue una estructura organizada para facilitar el desarrollo y mantenimiento:

Estructura de directorios mi_app_flutter/ ├── android/ # Código específico de Android ├── ios/ # Código específico de iOS ├── lib/ # Código Dart principal │ ├── main.dart # Punto de entrada de la aplicación │ ├── screens/ # Pantallas/páginas de la aplicación │ ├── widgets/ # Widgets reutilizables │ ├── models/ # Clases de modelo de datos │ ├── services/ # Servicios (API, base de datos, etc.) │ └── utils/ # Utilidades y helpers ├── test/ # Pruebas ├── web/ # Código específico para web ├── pubspec.yaml # Configuración del proyecto y dependencias └── README.md # Documentación

Punto de entrada El archivo main.dart es el punto de entrada de una aplicación Flutter:

```dart
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {

runApp(MyApp());
}

class MyApp extends StatelessWidget {

@override
Widget build(BuildContext context) {

```

```dart
return MaterialApp(

```

title: 'Mi Aplicación', theme: ThemeData( primarySwatch: Colors.blue, visualDensity: VisualDensity.adaptivePlatformDensity, ), home: HomeScreen(),

```dart
);
}
}

```

Organización del código Para aplicaciones más grandes, es recomendable organizar el código en diferentes archivos y carpetas:

```dart
// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../widgets/custom_card.dart';
import '../models/item.dart';
import '../services/data_service.dart';

class HomeScreen extends StatefulWidget {

@override
_HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

final DataService _dataService = DataService();
List<Item> _items = [];

@override
void initState() {

super.initState();
_cargarDatos();
}

Future<void> _cargarDatos() async {

final items = await _dataService.obtenerItems();
setState(() {

_items = items;
});
}

@override
Widget build(BuildContext context) {

return Scaffold(

```

appBar: AppBar(title: Text('Inicio')), body: ListView.builder( itemCount: _items.length,

```dart
itemBuilder: (context, index) {

return CustomCard(item: _items[index]);
},

```

),

```dart
);
}
}

```

#### 10.3 Características de Dart en Flutter

Dart proporciona varias características que son especialmente útiles cuando se desarrolla con Flutter. Entender cómo aprovechar estas características puede mejorar significativamente la calidad y mantenibilidad de tu código.

#### 10.3.1 Constructores y parámetros nombrados

Los parámetros nombrados de Dart son ampliamente utilizados en Flutter para crear APIs claras y expresivas:

```dart
class ProductoCard extends StatelessWidget {

final String nombre;
final double precio;
final String? imagenUrl;
final VoidCallback? onTap;

// Constructor con parámetros nombrados
const ProductoCard({

```

Key? key, required this.nombre, required this.precio, this.imagenUrl, this.onTap,

```dart
}) : super(key: key);

@override
Widget build(BuildContext context) {

return GestureDetector(

```

onTap: onTap, child: Card( child: Column( children: [ if (imagenUrl != null) Image.network( imagenUrl!, height: 100, width: double.infinity, fit: BoxFit.cover, ), Padding(

padding: EdgeInsets.all(8.0), child: Column( crossAxisAlignment: CrossAxisAlignment.start, children: [ Text( nombre, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold), ), Text(

```dart
'\$${precio.toStringAsFixed(2)}',

```

style: TextStyle(fontSize: 14, color: Colors.green), ), ], ), ), ], ), ),

```dart
);
}
}

// Uso

```

ProductoCard( nombre: 'Smartphone XYZ', precio: 599.99, imagenUrl: 'https://ejemplo.com/imagen.jpg', onTap: () => print('Producto seleccionado'), )

Constructores con inicializadores Los inicializadores de Dart son útiles para validar o transformar parámetros antes de asignarlos:

```dart
class CirculoWidget extends StatelessWidget {

final double radio;
final Color color;
final double area;

CirculoWidget({

```

Key? key, required this.radio, this.color = Colors.blue,

```dart
}) : area = 3.14159 * radio * radio,

```

assert(radio > 0, 'El radio debe ser positivo'),

```dart
super(key: key);

```

```dart
@override
Widget build(BuildContext context) {

return Container(

```

width: radio * 2, height: radio * 2, decoration: BoxDecoration( shape: BoxShape.circle, color: color, ), child: Center( child: Text(

```dart
'Área: ${area.toStringAsFixed(2)}',

```

style: TextStyle(color: Colors.white), ), ),

```dart
);
}
}

```

#### 10.3.2 Funciones anónimas y callbacks

Las funciones anónimas son ampliamente utilizadas en Flutter para manejar eventos y callbacks:

ElevatedButton(

```dart
onPressed: () {

// Función anónima como callback
print('Botón presionado');

```

Navigator.of(context).push( MaterialPageRoute(builder: (context) => SegundaPantalla()),

```dart
);
},

```

child: Text('Ir a la siguiente pantalla'), ) Paso de funciones como parámetros

```dart
class BotonPersonalizado extends StatelessWidget {

final String texto;
final VoidCallback? onPressed;

const BotonPersonalizado({

```

Key? key, required this.texto, this.onPressed,

```dart
}) : super(key: key);

```

```dart
@override
Widget build(BuildContext context) {

return ElevatedButton(

```

onPressed: onPressed, style: ElevatedButton.styleFrom( padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12), shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(8), ), ), child: Text(texto),

```dart
);
}
}

// Uso

```

BotonPersonalizado( texto: 'Guardar',

```dart
onPressed: () {

// Lógica para guardar
guardarDatos();
mostrarMensaje('Datos guardados');
},

```

)

#### 10.3.3 Programación asíncrona en Flutter

La programación asíncrona es esencial en Flutter para operaciones como llamadas a API, acceso a base de datos o lectura de archivos:

FutureBuilder FutureBuilder es un widget que simplifica el trabajo con Future :

```dart
class ProductosScreen extends StatelessWidget {

final ProductoService _service = ProductoService();

@override
Widget build(BuildContext context) {

return Scaffold(

```

appBar: AppBar(title: Text('Productos')), body: FutureBuilder<List<Producto>>( future: _service.obtenerProductos(),

```dart
builder: (context, snapshot) {

if (snapshot.connectionState ==
ConnectionState.waiting) {

return Center(child: CircularProgressIndicator());
} else if (snapshot.hasError) {

return Center(child: Text('Error: $

```

```dart
{snapshot.error}'));

} else if (!snapshot.hasData ||
snapshot.data!.isEmpty) {

return Center(child: Text('No hay productos
disponibles'));

} else {

return ListView.builder(

```

itemCount: snapshot.data!.length,

```dart
itemBuilder: (context, index) {

final producto = snapshot.data![index];
return ListTile(

```

title: Text(producto.nombre), subtitle: Text('\$$

```dart
{producto.precio.toStringAsFixed(2)}'),

```

leading: producto.imagenUrl != null ? Image.network(producto.imagenUrl!, width: 50, height: 50) : Icon(Icons.image_not_supported),

```dart
);
},
);
}
},

```

),

```dart
);
}
}

```

StreamBuilder StreamBuilder es similar a FutureBuilder , pero trabaja con Stream para datos que cambian con el tiempo:

```dart
class MensajesScreen extends StatelessWidget {

final MensajeService _service = MensajeService();

@override
Widget build(BuildContext context) {

return Scaffold(

```

appBar: AppBar(title: Text('Mensajes')), body: StreamBuilder<List<Mensaje>>( stream: _service.obtenerMensajesStream(),

```dart
builder: (context, snapshot) {

if (snapshot.connectionState ==
ConnectionState.waiting) {

return Center(child: CircularProgressIndicator());
} else if (snapshot.hasError) {

return Center(child: Text('Error: $
{snapshot.error}'));

} else if (!snapshot.hasData ||

```

```dart
snapshot.data!.isEmpty) {

return Center(child: Text('No hay mensajes'));
} else {

return ListView.builder(

```

itemCount: snapshot.data!.length,

```dart
itemBuilder: (context, index) {

final mensaje = snapshot.data![index];
return ListTile(

```

title: Text(mensaje.remitente), subtitle: Text(mensaje.contenido), trailing: Text( formatearFecha(mensaje.fecha), style: TextStyle(fontSize: 12), ),

```dart
);
},
);
}
},

```

), floatingActionButton: FloatingActionButton(

```dart
onPressed: () {

// Lógica para enviar un nuevo mensaje
},

```

child: Icon(Icons.send), ),

```dart
);
}

String formatearFecha(DateTime fecha) {

// Lógica para formatear la fecha
return '${fecha.hour}:${fecha.minute}';
}
}

```

#### 10.3.4 Mixins y extensiones

Los mixins y extensiones de Dart son herramientas poderosas para reutilizar código en Flutter:

Mixins

```dart
// Mixin para añadir funcionalidad de validación
mixin FormValidationMixin {

String? validarEmail(String? value) {

if (value == null || value.isEmpty) {

return 'El email es obligatorio';
}

final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]

```

```dart
{2,4}$');

if (!emailRegExp.hasMatch(value)) {

return 'Ingrese un email válido';
}

return null;
}

String? validarPassword(String? value) {

if (value == null || value.isEmpty) {

return 'La contraseña es obligatoria';
}

if (value.length < 6) {

return 'La contraseña debe tener al menos 6 caracteres';
}

return null;
}
}

// Uso del mixin
class LoginForm extends StatefulWidget {

@override
_LoginFormState createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> with
FormValidationMixin {

final _formKey = GlobalKey<FormState>();
final _emailController = TextEditingController();
final _passwordController = TextEditingController();

@override
Widget build(BuildContext context) {

return Form(

```

key: _formKey, child: Column( children: [ TextFormField( controller: _emailController, decoration: InputDecoration(labelText: 'Email'), validator: validarEmail, ), TextFormField( controller: _passwordController, decoration: InputDecoration(labelText: 'Contraseña'), obscureText: true, validator: validarPassword, ), ElevatedButton(

```dart
onPressed: () {

if (_formKey.currentState!.validate()) {

// Procesar el formulario
}
},

```

child: Text('Iniciar sesión'), ), ], ),

```dart
);
}
}

```

Extensiones

```dart
// Extensión para añadir funcionalidad a BuildContext
extension BuildContextExtensions on BuildContext {

// Acceso rápido a Theme
ThemeData get theme => Theme.of(this);
TextTheme get textTheme => Theme.of(this).textTheme;
ColorScheme get colorScheme => Theme.of(this).colorScheme;

// Acceso rápido a MediaQuery
MediaQueryData get mediaQuery => MediaQuery.of(this);
double get height => mediaQuery.size.height;
double get width => mediaQuery.size.width;

// Acceso rápido a Navigator
NavigatorState get navigator => Navigator.of(this);

// Métodos útiles
void showSnackBar(String message) {

```

ScaffoldMessenger.of(this).showSnackBar( SnackBar(content: Text(message)),

```dart
);
}

Future<T?> pushNamed<T>(String routeName, {Object?
arguments}) {

return Navigator.of(this).pushNamed<T>(routeName,
arguments: arguments);

}
}

// Uso de la extensión
class MiWidget extends StatelessWidget {

@override
Widget build(BuildContext context) {

return Container(

```

width: context.width * 0.8,

child: Column( children: [ Text( 'Título', style: context.textTheme.headline6, ), ElevatedButton(

```dart
onPressed: () {

context.showSnackBar('¡Botón presionado!');
context.pushNamed('/detalles');
},

```

child: Text('Presionar'), ), ], ),

```dart
);
}
}

```

#### 10.4 Gestión de estado en Flutter

La gestión de estado es uno de los aspectos más importantes y desafiantes en el desarrollo de aplicaciones Flutter. Existen múltiples enfoques y soluciones, cada uno con sus propias ventajas y casos de uso.

#### 10.4.1 ¿Qué es la gestión de estado?

En Flutter, el "estado" se refiere a cualquier dato que puede cambiar durante la vida útil de la aplicación, como:

Datos de usuario Configuraciones de la aplicación Resultados de operaciones de red Selecciones del usuario Estado de la interfaz (como si un botón está presionado) La gestión de estado se refiere a cómo se almacenan, actualizan y propagan estos datos a través de la aplicación.

10.4.2 setState y gestión de estado local El enfoque más básico para la gestión de estado es usar setState() dentro de un StatefulWidget :

```dart
class ContadorScreen extends StatefulWidget {

@override

```

```dart
_ContadorScreenState createState() => _ContadorScreenState();
}

class _ContadorScreenState extends State<ContadorScreen> {

int _contador = 0;

void _incrementar() {

setState(() {

_contador++;
});
}

@override
Widget build(BuildContext context) {

return Scaffold(

```

appBar: AppBar(title: Text('Contador')), body: Center( child: Column( mainAxisAlignment: MainAxisAlignment.center, children: [ Text( 'Has presionado el botón $_contador veces', style: TextStyle(fontSize: 18), ), SizedBox(height: 20), ElevatedButton( onPressed: _incrementar, child: Text('Incrementar'), ), ], ), ),

```dart
);
}
}

```

Ventajas: - Simple y fácil de entender - Integrado en Flutter - No requiere dependencias externas Desventajas: - No escala bien para aplicaciones complejas - Difícil de compartir estado entre widgets distantes - Puede llevar a reconstrucciones innecesarias de widgets

#### 10.4.3 Inheritedwidget y provider

InheritedWidget es un widget de Flutter que permite pasar datos eficientemente hacia abajo en el árbol de widgets. Provider es una biblioteca popular que simplifica el uso de InheritedWidget .

Provider

```dart
// Modelo de datos
class ContadorModel extends ChangeNotifier {

int _contador = 0;

int get contador => _contador;

void incrementar() {

_contador++;
notifyListeners(); // Notifica a los oyentes sobre el cambio
}
}

// Aplicación principal
class MyApp extends StatelessWidget {

@override
Widget build(BuildContext context) {

return ChangeNotifierProvider(

```

create: (context) => ContadorModel(), child: MaterialApp( title: 'Ejemplo Provider', home: ContadorScreen(), ),

```dart
);
}
}

// Pantalla que consume el estado
class ContadorScreen extends StatelessWidget {

@override
Widget build(BuildContext context) {

return Scaffold(

```

appBar: AppBar(title: Text('Contador con Provider')), body: Center( child: Column( mainAxisAlignment: MainAxisAlignment.center, children: [

```dart
// Consumir el estado

```

Consumer<ContadorModel>(

```dart
builder: (context, model, child) {

return Text(

'Has presionado el botón ${model.contador}

```

veces', style: TextStyle(fontSize: 18),

```dart
);
},

```

), SizedBox(height: 20), ElevatedButton(

```dart
onPressed: () {

// Acceder al modelo y llamar a un método

```

Provider.of<ContadorModel>(context, listen:

```dart
false).incrementar();

},

```

child: Text('Incrementar'), ), ], ), ),

```dart
);
}
}

```

Ventajas: - Más escalable que setState - Fácil de compartir estado entre widgets - Evita reconstrucciones innecesarias - API sencilla y bien documentada Desventajas: - Requiere una dependencia externa - Puede volverse complejo con múltiples providers

#### 10.4.4 Bloc y cubit

BLoC (Business Logic Component) es un patrón de diseño que separa la lógica de negocio de la interfaz de usuario. Cubit es una versión simplificada de BLoC.

Cubit

```dart
// Importar el paquete
import 'package:flutter_bloc/flutter_bloc.dart';

// Estado
class ContadorState {

final int contador;

ContadorState(this.contador);
}

// Cubit
class ContadorCubit extends Cubit<ContadorState> {

ContadorCubit() : super(ContadorState(0));

void incrementar() => emit(ContadorState(state.contador + 1));
void decrementar() => emit(ContadorState(state.contador - 1));
void reiniciar() => emit(ContadorState(0));
}

// Aplicación principal
class MyApp extends StatelessWidget {

@override
Widget build(BuildContext context) {

return BlocProvider(

```

create: (context) => ContadorCubit(),

child: MaterialApp( title: 'Ejemplo Cubit', home: ContadorScreen(), ),

```dart
);
}
}

// Pantalla que consume el estado
class ContadorScreen extends StatelessWidget {

@override
Widget build(BuildContext context) {

return Scaffold(

```

appBar: AppBar(title: Text('Contador con Cubit')), body: Center( child: Column( mainAxisAlignment: MainAxisAlignment.center, children: [

```dart
// Consumir el estado

```

BlocBuilder<ContadorCubit, ContadorState>(

```dart
builder: (context, state) {

return Text(

'Has presionado el botón ${state.contador}

```

veces', style: TextStyle(fontSize: 18), ); }, ), SizedBox(height: 20), Row( mainAxisAlignment: MainAxisAlignment.center, children: [ ElevatedButton( onPressed: () => context.read<ContadorCubit>().decrementar(), child: Icon(Icons.remove), ), SizedBox(width: 20), ElevatedButton( onPressed: () => context.read<ContadorCubit>().incrementar(), child: Icon(Icons.add), ), SizedBox(width: 20), ElevatedButton( onPressed: () => context.read<ContadorCubit>().reiniciar(), child: Icon(Icons.refresh), ), ], ), ],

), ),

```dart
);
}
}

```

BLoC

```dart
// Eventos
abstract class ContadorEvento {}
class IncrementarEvento extends ContadorEvento {}
class DecrementarEvento extends ContadorEvento {}
class ReiniciarEvento extends ContadorEvento {}

// Estado
class ContadorState {

final int contador;

ContadorState(this.contador);
}

// BLoC
class ContadorBloc extends Bloc<ContadorEvento, ContadorState> {

ContadorBloc() : super(ContadorState(0)) {

on<IncrementarEvento>((event, emit) {

emit(ContadorState(state.contador + 1));
});

on<DecrementarEvento>((event, emit) {

emit(ContadorState(state.contador - 1));
});

on<ReiniciarEvento>((event, emit) {

emit(ContadorState(0));
});
}
}

// Uso en la UI

```

ElevatedButton( onPressed: () => context.read<ContadorBloc>().add(IncrementarEvento()), child: Icon(Icons.add), ) Ventajas: - Separación clara entre UI y lógica de negocio - Facilita las pruebas unitarias - Manejo robusto de estados complejos - Buen soporte para operaciones asíncronas

Desventajas: - Curva de aprendizaje más pronunciada - Más código boilerplate - Puede ser excesivo para aplicaciones simples

#### 10.4.5 Riverpod

Riverpod es una reescritura de Provider que resuelve algunas de sus limitaciones:

```dart
// Importar el paquete
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Definir providers
final contadorProvider =
StateNotifierProvider<ContadorNotifier, int>((ref) {

return ContadorNotifier();
});

class ContadorNotifier extends StateNotifier<int> {

ContadorNotifier() : super(0);

void incrementar() => state++;
void decrementar() => state--;
void reiniciar() => state = 0;
}

// Aplicación principal
class MyApp extends StatelessWidget {

@override
Widget build(BuildContext context) {

return ProviderScope(

```

child: MaterialApp( title: 'Ejemplo Riverpod', home: ContadorScreen(), ),

```dart
);
}
}

// Pantalla que consume el estado
class ContadorScreen extends ConsumerWidget {

@override
Widget build(BuildContext context, WidgetRef ref) {

final contador = ref.watch(contadorProvider);

return Scaffold(

```

appBar: AppBar(title: Text('Contador con Riverpod')), body: Center( child: Column( mainAxisAlignment: MainAxisAlignment.center, children: [ Text(

'Has presionado el botón $contador veces', style: TextStyle(fontSize: 18), ), SizedBox(height: 20), Row( mainAxisAlignment: MainAxisAlignment.center, children: [ ElevatedButton( onPressed: () => ref.read(contadorProvider.notifier).decrementar(), child: Icon(Icons.remove), ), SizedBox(width: 20), ElevatedButton( onPressed: () => ref.read(contadorProvider.notifier).incrementar(), child: Icon(Icons.add), ), SizedBox(width: 20), ElevatedButton( onPressed: () => ref.read(contadorProvider.notifier).reiniciar(), child: Icon(Icons.refresh), ), ], ), ], ), ),

```dart
);
}
}

```

Ventajas: - Seguridad de tipos mejorada - No depende del árbol de widgets - Facilita la combinación de providers - Mejor manejo de errores Desventajas: - Requiere una dependencia externa - Curva de aprendizaje inicial

#### 10.5 Patrones de diseño en Flutter

Los patrones de diseño son soluciones probadas para problemas comunes en el desarrollo de software. En Flutter, ciertos patrones son especialmente útiles para crear aplicaciones mantenibles y escalables.

#### 10.5.1 Patrón repository

El patrón Repository separa la lógica de acceso a datos del resto de la aplicación, proporcionando una API limpia y consistente:

```dart
// Modelo de datos
class Producto {

final int id;
final String nombre;
final double precio;
final String? imagenUrl;

Producto({

```

required this.id, required this.nombre, required this.precio, this.imagenUrl,

```dart
});

factory Producto.fromJson(Map<String, dynamic> json) {

return Producto(

```

id: json['id'], nombre: json['nombre'], precio: json['precio'].toDouble(), imagenUrl: json['imagen_url'],

```dart
);
}

Map<String, dynamic> toJson() {

return {

```

'id': id, 'nombre': nombre, 'precio': precio, 'imagen_url': imagenUrl,

```dart
};
}
}

// Interfaz del repositorio
abstract class ProductoRepository {

Future<List<Producto>> obtenerTodos();
Future<Producto?> obtenerPorId(int id);
Future<void> guardar(Producto producto);
Future<void> eliminar(int id);
}

// Implementación con API REST
class ApiProductoRepository implements ProductoRepository {

final http.Client _client;
final String _baseUrl;

ApiProductoRepository({

```

http.Client? client,

```dart
String baseUrl = 'https://api.ejemplo.com/productos',
}) : _client = client ?? http.Client(),

_baseUrl = baseUrl;

```

```dart
@override
Future<List<Producto>> obtenerTodos() async {

final response = await _client.get(Uri.parse(_baseUrl));

if (response.statusCode == 200) {

final List<dynamic> jsonList = json.decode(response.body);
return jsonList.map((json) =>
Producto.fromJson(json)).toList();

} else {

throw Exception('Error al obtener productos: $
{response.statusCode}');

}
}

@override
Future<Producto?> obtenerPorId(int id) async {

final response = await _client.get(Uri.parse('$_baseUrl/
$id'));

if (response.statusCode == 200) {

return Producto.fromJson(json.decode(response.body));
} else if (response.statusCode == 404) {

return null;
} else {

throw Exception('Error al obtener producto: $
{response.statusCode}');

}
}

@override
Future<void> guardar(Producto producto) async {

final url = producto.id > 0 ? '$_baseUrl/${producto.id}' :
_baseUrl;

final method = producto.id > 0 ? 'PUT' : 'POST';

final response = await _client.send(

```

http.Request(method, Uri.parse(url)) ..headers['Content-Type'] = 'application/json' ..body = json.encode(producto.toJson()),

```dart
);

if (response.statusCode != 200 && response.statusCode !=
201) {

throw Exception('Error al guardar producto: $
{response.statusCode}');

}
}

@override
Future<void> eliminar(int id) async {

final response = await _client.delete(Uri.parse('$_baseUrl/

```

```dart
$id'));

if (response.statusCode != 200 && response.statusCode !=
204) {

throw Exception('Error al eliminar producto: $
{response.statusCode}');

}
}
}

// Implementación con base de datos local
class DbProductoRepository implements ProductoRepository {

final Database _db;

DbProductoRepository(this._db);

@override
Future<List<Producto>> obtenerTodos() async {

final List<Map<String, dynamic>> maps = await
_db.query('productos');

return List.generate(maps.length, (i) {

return Producto(

```

id: maps[i]['id'], nombre: maps[i]['nombre'], precio: maps[i]['precio'], imagenUrl: maps[i]['imagen_url'],

```dart
);
});
}

// Implementación de los demás métodos...
}

// Uso del repositorio
class ProductosScreen extends StatefulWidget {

final ProductoRepository repository;

ProductosScreen({required this.repository});

@override

```

_ProductosScreenState createState() =>

```dart
_ProductosScreenState();
}

class _ProductosScreenState extends State<ProductosScreen> {

late Future<List<Producto>> _productosFuture;

@override
void initState() {

super.initState();
_cargarProductos();
}

```

```dart
void _cargarProductos() {

_productosFuture = widget.repository.obtenerTodos();
}

@override
Widget build(BuildContext context) {

return Scaffold(

```

appBar: AppBar(title: Text('Productos')), body: FutureBuilder<List<Producto>>( future: _productosFuture,

```dart
builder: (context, snapshot) {

if (snapshot.connectionState ==
ConnectionState.waiting) {

return Center(child: CircularProgressIndicator());
} else if (snapshot.hasError) {

return Center(child: Text('Error: $
{snapshot.error}'));

} else if (!snapshot.hasData ||
snapshot.data!.isEmpty) {

return Center(child: Text('No hay productos
disponibles'));

} else {

return ListView.builder(

```

itemCount: snapshot.data!.length,

```dart
itemBuilder: (context, index) {

final producto = snapshot.data![index];
return ListTile(

```

title: Text(producto.nombre), subtitle: Text('\$$

```dart
{producto.precio.toStringAsFixed(2)}'),

```

trailing: IconButton( icon: Icon(Icons.delete),

```dart
onPressed: () async {

```

await

```dart
widget.repository.eliminar(producto.id);

setState(() {

_cargarProductos();
});
},

```

),

```dart
);
},
);
}
},

```

),

```dart
);
}
}

```

#### 10.5.2 Patrón service locator

El patrón Service Locator proporciona un punto centralizado para registrar y recuperar servicios:

```dart
// Usando get_it como service locator
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void configurarDependencias() {

// Registrar servicios como singletons
getIt.registerSingleton<HttpClient>(HttpClient());

getIt.registerSingleton<AuthService>(AuthService(getIt<HttpClient>()));

// Registrar repositorios

```

getIt.registerSingleton<ProductoRepository>( ApiProductoRepository(client: getIt<HttpClient>()),

```dart
);

// Registrar blocs/cubits

```

getIt.registerFactory<ProductosBloc>(() => ProductosBloc(getIt<ProductoRepository>()),

```dart
);
}

// Uso en la aplicación
void main() {

configurarDependencias();
runApp(MyApp());
}

class MyApp extends StatelessWidget {

@override
Widget build(BuildContext context) {

return MaterialApp(

```

title: 'Mi App', home: BlocProvider( create: (_) => getIt<ProductosBloc>(), child: ProductosScreen(), ),

```dart
);
}
}

```

#### 10.5.3 Patrón factory

El patrón Factory encapsula la lógica de creación de objetos:

```dart
// Interfaz base
abstract class Boton {

Widget build(BuildContext context);
}

// Implementaciones concretas
class BotonPrimario implements Boton {

final String texto;
final VoidCallback onPressed;

BotonPrimario(this.texto, this.onPressed);

@override
Widget build(BuildContext context) {

return ElevatedButton(

```

onPressed: onPressed, style: ElevatedButton.styleFrom( primary: Colors.blue, padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12), ), child: Text( texto, style: TextStyle(fontSize: 16, color: Colors.white), ),

```dart
);
}
}

class BotonSecundario implements Boton {

final String texto;
final VoidCallback onPressed;

BotonSecundario(this.texto, this.onPressed);

@override
Widget build(BuildContext context) {

return OutlinedButton(

```

onPressed: onPressed, style: OutlinedButton.styleFrom( side: BorderSide(color: Colors.blue), padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12), ), child: Text( texto, style: TextStyle(fontSize: 16, color: Colors.blue), ),

```dart
);
}
}

```

```dart
class BotonPeligro implements Boton {

final String texto;
final VoidCallback onPressed;

BotonPeligro(this.texto, this.onPressed);

@override
Widget build(BuildContext context) {

return ElevatedButton(

```

onPressed: onPressed, style: ElevatedButton.styleFrom( primary: Colors.red, padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12), ), child: Text( texto, style: TextStyle(fontSize: 16, color: Colors.white), ),

```dart
);
}
}

// Factory
class BotonFactory {

```

static Boton crear( String tipo, String texto, VoidCallback onPressed,

```dart
) {

switch (tipo) {

case 'primario':

return BotonPrimario(texto, onPressed);
case 'secundario':

return BotonSecundario(texto, onPressed);
case 'peligro':

return BotonPeligro(texto, onPressed);
default:

throw ArgumentError('Tipo de botón no soportado:
$tipo');

}
}
}

// Uso
class MiPantalla extends StatelessWidget {

@override
Widget build(BuildContext context) {

return Scaffold(

```

appBar: AppBar(title: Text('Ejemplo Factory')), body: Center(

child: Column( mainAxisAlignment: MainAxisAlignment.center, children: [ BotonFactory.crear( 'primario', 'Guardar', () => print('Guardado'), ).build(context), SizedBox(height: 20), BotonFactory.crear(

'secundario', 'Cancelar', () => print('Cancelado'), ).build(context), SizedBox(height: 20), BotonFactory.crear(

'peligro', 'Eliminar', () => print('Eliminado'), ).build(context), ], ), ),

```dart
);
}
}

```

Ejercicios - Capítulo 10 Creación de una aplicación básica Crea una aplicación Flutter con una pantalla de inicio que muestre un título y una imagen Implementa una segunda pantalla y configura la navegación entre ambas Añade un botón flotante que realice alguna acción cuando se presiona Personaliza el tema de la aplicación (colores, tipografía, etc.) Widgets y layouts Crea una interfaz de usuario que utilice diferentes widgets de layout (Row, Column, Stack) Implementa una lista desplazable con elementos personalizados Añade un formulario con diferentes tipos de campos (texto, número, selección) Implementa validación para los campos del formulario Gestión de estado

1. 2.
3. 4.
5. 6.
7. 8.
9. 10.
11.

Implementa un contador utilizando setState Refactoriza el contador para usar Provider Crea una aplicación de lista de tareas que permita añadir, marcar como completadas y eliminar tareas Implementa la persistencia de datos utilizando SharedPreferences o Hive Integración con APIs Crea una aplicación que consuma datos de una API REST pública Implementa el patrón Repository para separar la lógica de acceso a datos Muestra los datos en una interfaz de usuario atractiva Añade funcionalidad para actualizar los datos (pull-to-refresh) Proyecto integrador Diseña y desarrolla una aplicación de comercio electrónico con las siguientes características:

Pantalla de inicio con categorías de productos Lista de productos por categoría Detalles de producto Carrito de compras Gestión de estado con Provider o Bloc Implementación del patrón Repository para acceso a datos Navegación entre pantallas Diseño responsive que funcione en diferentes tamaños de pantalla

<a id="conclusión"></a>
# Conclusión

A lo largo de este manual, hemos explorado el lenguaje de programación Dart desde sus fundamentos básicos hasta sus características más avanzadas. Hemos visto cómo Dart combina la eficiencia y rendimiento con una sintaxis clara y moderna, lo que lo convierte en una excelente opción para el desarrollo de aplicaciones multiplataforma, especialmente en combinación con Flutter.

Comenzamos con los conceptos fundamentales como variables, tipos de datos, estructuras de control y funciones, que constituyen la base de cualquier programa Dart.

Luego avanzamos hacia temas más complejos como la programación orientada a objetos, el manejo de colecciones avanzadas, excepciones y programación asíncrona, que son esenciales para desarrollar aplicaciones robustas y eficientes.

12. 13.
14. 15.
16. 17.
18. 19.
20. 21.
22.

En la parte final, exploramos el ecosistema de Dart a través de sus bibliotecas y paquetes, así como su integración con Flutter para el desarrollo de aplicaciones móviles, web y de escritorio. Estos conocimientos te permitirán aprovechar al máximo las capacidades de Dart en diversos contextos de desarrollo.

Esperamos que este manual te haya proporcionado una comprensión sólida de Dart y te sirva como referencia en tus proyectos futuros. Recuerda que la práctica constante es clave para dominar cualquier lenguaje de programación, así que te animamos a aplicar lo aprendido en proyectos reales.

¡Buena suerte en tu viaje de programación con Dart!

<a id="apéndice-a-recursos-adicionales"></a>
# Apéndice A: recursos adicionales

### Documentación oficial

Sitio web oficial de Dart Documentación de Dart API de referencia de Dart Sitio web oficial de Flutter

### Comunidad y soporte

Stack Overflow - Dart Stack Overflow - Flutter Reddit - r/dartlang Reddit - r/FlutterDev Discord de Flutter

### Herramientas en línea

DartPad - Editor en línea para experimentar con Dart pub.dev - Repositorio oficial de paquetes Dart y Flutter

### Libros recomendados

"Dart: Up and Running" por Kathy Walrath y Seth Ladd "Programming in Dart" por Gilad Bracha

"Flutter in Action" por Eric Windmill "Flutter for Beginners" por Alessandro Biessek

### Cursos en línea

Dart Programming Tutorial for Beginners por freeCodeCamp.org Flutter & Dart - The Complete Guide por Academind Flutter - Beginner Course por The Net Ninja

<a id="apéndice-b-glosario-de-términos"></a>
# Apéndice B: glosario de términos

AOT (Ahead of Time): Compilación que ocurre antes de la ejecución del programa, generando código nativo optimizado.

API (Application Programming Interface): Conjunto de definiciones y protocolos que permite la comunicación entre diferentes componentes de software.

Asincronía: Modelo de programación que permite que las operaciones se ejecuten sin bloquear el hilo principal.

Clase: Plantilla para crear objetos que define atributos y comportamientos.

Colección: Estructura de datos que permite almacenar y manipular grupos de objetos.

Compilador: Programa que traduce código escrito en un lenguaje de programación a otro lenguaje o a código máquina.

Dart VM: Máquina virtual de Dart que ejecuta código Dart.

Encapsulación: Principio de POO que consiste en ocultar los detalles internos de implementación de un objeto.

Flutter: Framework de UI desarrollado por Google que utiliza Dart como lenguaje de programación.

Future: Objeto que representa un valor potencial o error que estará disponible en algún momento en el futuro.

Garbage Collector: Sistema que se encarga de liberar automáticamente la memoria ocupada por objetos que ya no son utilizados.

Herencia: Mecanismo que permite que una clase adquiera propiedades y métodos de otra clase.

Interfaz: Contrato que especifica un conjunto de métodos que una clase debe implementar.

JIT (Just in Time): Compilación que ocurre durante la ejecución del programa, permitiendo optimizaciones dinámicas.

Mixin: Mecanismo para reutilizar código en múltiples jerarquías de clases.

Null Safety: Característica de Dart que ayuda a prevenir errores relacionados con valores nulos.

Paquete: Colección de código Dart que puede ser compartida y reutilizada.

Polimorfismo: Capacidad de un objeto para tomar muchas formas, permitiendo que un objeto sea tratado como si fuera de otro tipo.

Pub: Gestor de paquetes de Dart.

Stream: Secuencia de eventos asíncronos.

Widget: En Flutter, elemento básico de construcción de la interfaz de usuario.

<a id="índice-alfabético"></a>
# Índice alfabético

A - Abstractas, clases, 78 - Análisis estático, 25 - Asincronía, 145 - Atributos, 75 B - Bibliotecas, 180 - Bloc (patrón), 220 C - Clases, 75 - Colecciones, 100 - Constructores, 80 - Cubit, 221 D - Dart VM, 15 - Declaración de variables, 30 - Decoradores, 85 E - Encapsulación, 77 - Enumeraciones, 40 - Excepciones, 130 - Extensiones, 90 F - Factory, patrón, 225 - Flutter, 200 - Funciones, 60 - Futures, 150 G - Genéricos, 95 - Getters y setters, 82 H - Herencia, 85 - Hot reload, 205 I - Interfaces, 87 - Interpolación de strings, 35 - Isolates, 170

J - JSON, serialización, 190 L - Lambda, funciones, 65 - Listas, 100 M - Mapas, 105 - Métodos, 75 - Mixins, 88 N - Null safety, 42 O - Objetos, 75 - Operadores, 32 P - Paquetes, 185 - Polimorfismo, 86 - Provider, 215 R - Repository, patrón, 222 - Riverpod, 218 S - Sets, 103 - Streams, 160 - Sintaxis, 28 T - Tipos de datos, 35 V - Variables, 30 W - Widgets, 205
