# Manual completo de variables en Dart

Autor: Julián / Kuvuni
Versión: 1.2
Fecha: Mayo 2026

## Tabla de contenidos

- [Prólogo](#prologo)
  - [Introducción al manual](#introduccion-al-manual)
  - [Objetivos de aprendizaje](#objetivos-de-aprendizaje)
  - [Cómo usar este manual](#como-usar-este-manual)
  - [Prerrequisitos](#prerrequisitos)
- [Parte I: Fundamentos de variables en Dart](#parte-i-fundamentos-de-variables-en-dart)
  - [Capítulo 1: Introducción a Dart y variables](#capitulo-1-introduccion-a-dart-y-variables)
  - [Capítulo 2: Declaración y inicialización de variables](#capitulo-2-declaracion-y-inicializacion-de-variables)
  - [Capítulo 3: Null safety en Dart](#capitulo-3-null-safety-en-dart)
- [Parte II: Tipos de variables y datos](#parte-ii-tipos-de-variables-y-datos)
  - [Capítulo 4: Tipos numéricos](#capitulo-4-tipos-numericos)
  - [Capítulo 5: Strings y texto](#capitulo-5-strings-y-texto)
  - [Capítulo 6: Valores booleanos](#capitulo-6-valores-booleanos)
  - [Capítulo 7: Colecciones](#capitulo-7-colecciones)
  - [Capítulo 8: Tipos especiales](#capitulo-8-tipos-especiales)
  - [Capítulo 9: Variables final y const](#capitulo-9-variables-final-y-const)
  - [Capítulo 10: Variables late](#capitulo-10-variables-late)
  - [Capítulo 11: Alcance y visibilidad](#capitulo-11-alcance-y-visibilidad)
- [Parte III: Ejemplos prácticos y casos de uso](#parte-iii-ejemplos-practicos-y-casos-de-uso)
  - [Capítulo 12: Patrones de uso común](#capitulo-12-patrones-de-uso-comun)
  - [Capítulo 13: Integración con Flutter](#capitulo-13-integracion-con-flutter)
- [Parte IV: Ejercicios y soluciones](#parte-iv-ejercicios-y-soluciones)
  - [Capítulo 15: Ejercicios básicos](#capitulo-15-ejercicios-basicos)
  - [Capítulo 16: Ejercicios intermedios](#capitulo-16-ejercicios-intermedios)
  - [Capítulo 17: Ejercicios avanzados](#capitulo-17-ejercicios-avanzados)
- [Parte V: Conclusiones y referencias](#parte-v-conclusiones-y-referencias)
  - [Capítulo 18: Mejores prácticas y recomendaciones](#capitulo-18-mejores-practicas-y-recomendaciones)
  - [Capítulo 19: Conclusiones](#capitulo-19-conclusiones)
  - [Referencias y recursos adicionales](#referencias-y-recursos-adicionales)
- [Sobre el autor](#sobre-el-autor)
- [Agradecimientos](#agradecimientos)
- [Licencia y uso](#licencia-y-uso)

<a id="prologo"></a>
## Prólogo

<a id="introduccion-al-manual"></a>
### Introducción al manual

Bienvenido al Manual Completo de Variables en Dart, una guía exhaustiva diseñada para llevarte desde los conceptos más básicos hasta el dominio avanzado del manejo de variables en el lenguaje de programación Dart. Este manual ha sido cuidadosamente estructurado para proporcionar una experiencia de aprendizaje progresiva y práctica.

Dart, desarrollado por Google, ha emergido como uno de los lenguajes de programación más importantes en el desarrollo moderno, especialmente con el auge de Flutter para el desarrollo de aplicaciones móviles multiplataforma. Las variables constituyen el fundamento de cualquier programa en Dart, y su comprensión profunda es esencial para escribir código eficiente, mantenible y robusto.

<a id="objetivos-de-aprendizaje"></a>
### Objetivos de aprendizaje

Al completar este manual, serás capaz de:

1. Comprender completamente los conceptos fundamentales de variables en Dart

2. Dominar todos los tipos de datos disponibles y sus características específicas

3. Aplicar null safety de manera efectiva en tus proyectos

4. Utilizar modificadores como final , const y late apropiadamente

5. Implementar patrones de uso avanzados y optimizaciones

6. Resolver problemas complejos utilizando las mejores prácticas

7. Integrar conocimientos de variables en proyectos Flutter reales

<a id="como-usar-este-manual"></a>
### Cómo usar este manual

Este manual está diseñado para ser utilizado de múltiples maneras:

Lectura Secuencial: Para principiantes, se recomienda seguir el orden establecido, ya que cada capítulo construye sobre los conocimientos del anterior.

Consulta Rápida: Los desarrolladores experimentados pueden utilizar el índice y la referencia rápida para encontrar información específica.

Práctica Dirigida: Cada capítulo incluye ejemplos prácticos que deben ejecutarse y modificarse para reforzar el aprendizaje.

Ejercicios Progresivos: Los capítulos de ejercicios están organizados por nivel de dificultad y incluyen soluciones detalladas.

<a id="prerrequisitos"></a>
### Prerrequisitos

Para aprovechar al máximo este manual, se recomienda tener:

• Conocimientos básicos de programación en cualquier lenguaje

• Familiaridad con conceptos como variables, tipos de datos y estructuras de control

• Dart SDK instalado en tu sistema de desarrollo

• Un editor de código con soporte para Dart (recomendado: VS Code con extensión de Dart)

Si eres completamente nuevo en programación, considera revisar recursos introductorios antes de continuar con este manual especializado.

<a id="parte-i-fundamentos-de-variables-en-dart"></a>
## Parte I: Fundamentos de variables en Dart

<a id="capitulo-1-introduccion-a-dart-y-variables"></a>
### Capítulo 1: Introducción a Dart y variables

#### 1.1 ¿Qué es Dart?

Dart es un lenguaje de programación moderno, orientado a objetos y optimizado para el desarrollo de aplicaciones cliente [1]. Desarrollado por Google y lanzado por primera vez en 2011, Dart ha evolucionado significativamente hasta convertirse en una herramienta fundamental para el desarrollo de aplicaciones multiplataforma, especialmente a través del framework Flutter [2].

El lenguaje Dart fue diseñado con varios objetivos específicos en mente. Primero, proporcionar un rendimiento excepcional tanto en desarrollo como en producción. Segundo, ofrecer una sintaxis familiar y expresiva que facilite la transición desde otros lenguajes populares como Java, JavaScript o C#. Tercero, incluir características modernas de programación como null safety, programación asíncrona robusta y un sistema de tipos sólido.

Una de las características más distintivas de Dart es su capacidad de compilación dual. El código Dart puede ser compilado ahead-of-time (AOT) para producir código nativo eficiente, o puede ser compilado just-in-time (JIT) para permitir características como hot reload durante el desarrollo.

Esta flexibilidad hace que Dart sea especialmente atractivo para el desarrollo de aplicaciones móviles, donde el rendimiento es crucial pero la productividad del desarrollador también es importante.

Dart también se destaca por su enfoque en la productividad del desarrollador. El lenguaje incluye características como inferencia de tipos automática, que reduce la verbosidad del código sin sacrificar la seguridad de tipos. Además, Dart proporciona herramientas integradas para formateo de código, análisis estático y debugging que mejoran significativamente la experiencia de desarrollo.

El ecosistema de Dart se ha expandido considerablemente desde sus inicios. Inicialmente concebido como un posible reemplazo para JavaScript en navegadores web, Dart ha encontrado su nicho principal en el desarrollo de aplicaciones móviles a través de Flutter. Sin embargo, también se utiliza para desarrollo web, aplicaciones de escritorio y incluso desarrollo del lado del servidor.

#### 1.2 Historia y evolución de Dart

La historia de Dart comenzó en 2010 cuando Google inició el desarrollo de un nuevo lenguaje de programación que pudiera abordar las limitaciones percibidas de JavaScript para aplicaciones web complejas [3]. El proyecto fue liderado por Lars Bak y Kasper Lund, quienes previamente habían trabajado en la máquina virtual V8 de JavaScript.

Dart fue anunciado públicamente en octubre de 2011 en la conferencia GOTO en Aarhus, Dinamarca. La presentación inicial generó considerable controversia en la comunidad de desarrollo web, ya que algunos lo vieron como un intento de Google de reemplazar JavaScript. Sin embargo, Google aclaró que Dart estaba diseñado para coexistir con JavaScript y proporcionar una alternativa para desarrolladores que necesitaran características más avanzadas.

Los primeros años de Dart estuvieron marcados por un desarrollo activo pero una adopción limitada. La versión 1.0 fue lanzada en noviembre de 2013, estableciendo una base estable para el lenguaje. Durante este período, Dart se enfocó principalmente en el desarrollo web, con herramientas para compilar código Dart a JavaScript optimizado.

Un punto de inflexión crucial llegó en 2015 con el anuncio de Flutter, el framework de UI de Google para desarrollo móvil multiplataforma. Flutter eligió Dart como su lenguaje de programación principal, lo que proporcionó a Dart un propósito claro y una base de usuarios en crecimiento. Esta decisión se basó en varias características de Dart que lo hacían ideal para Flutter, incluyendo su capacidad de compilación AOT para rendimiento nativo y JIT para hot reload.

La versión 2.0 de Dart, lanzada en agosto de 2018, marcó otro hito importante. Esta versión introdujo un sistema de tipos más estricto y eliminó el modo "checked", simplificando el modelo de ejecución del lenguaje. También mejoró significativamente el rendimiento y redujo el tamaño de las aplicaciones compiladas.

En 2019, Dart 2.3 introdujo soporte para extensiones de UI, permitiendo a los desarrolladores agregar funcionalidad a tipos existentes. Dart 2.6 agregó dart2native, permitiendo la compilación de aplicaciones Dart a ejecutables nativos independientes.

El año 2020 trajo Dart 2.8 con soporte mejorado para metadatos y Dart 2.9 con extensiones de métodos. Pero el cambio más significativo llegó en marzo de 2021 con Dart 2.12, que introdujo null safety como característica estable. Null safety representa uno de los avances más importantes en la evolución de Dart, proporcionando garantías en tiempo de compilación sobre la ausencia de errores de referencia nula.

Las versiones más recientes han continuado refinando el lenguaje. Dart 2.13 introdujo alias de tipos, Dart 2.14 mejoró el formateo de código, y Dart 2.15 agregó constructores de tear-off. Dart
#### 2.16 Introdujo parámetros super, simplificando la escritura de constructores en jerarquías de clases.

La versión actual, Dart 3.0, lanzada en mayo de 2023, representa otro salto significativo. Esta versión hace que null safety sea obligatorio, elimina características obsoletas y introduce records y patterns, características que modernizan significativamente la sintaxis y capacidades del lenguaje.

#### 1.3 Características principales del lenguaje

Dart incorpora numerosas características modernas que lo distinguen de otros lenguajes de programación. Estas características han sido cuidadosamente diseñadas para proporcionar un equilibrio entre expresividad, rendimiento y facilidad de uso.

Orientación a Objetos Pura: Dart es un lenguaje puramente orientado a objetos, donde todo es un objeto, incluyendo números, funciones y null. Esta consistencia simplifica el modelo mental del lenguaje y permite un diseño más uniforme de APIs. Cada objeto es una instancia de una clase, y todas las clases descienden de Object, proporcionando una jerarquía clara y predecible.

Sistema de Tipos Sólido: Dart utiliza un sistema de tipos estático con inferencia automática. Esto significa que el compilador puede determinar automáticamente los tipos de variables en muchos casos, reduciendo la verbosidad del código sin sacrificar la seguridad de tipos. El sistema de tipos de Dart es sound, lo que significa que si el código pasa el análisis estático, está garantizado que no tendrá errores de tipo en tiempo de ejecución.

Null Safety: Una de las características más importantes de Dart moderno es null safety, que previene errores de referencia nula en tiempo de compilación. El sistema de tipos distingue entre tipos nullable y non-nullable, requiriendo que los desarrolladores manejen explícitamente la posibilidad de valores null. Esto elimina una clase completa de errores comunes en tiempo de ejecución.

Programación Asíncrona Integrada: Dart proporciona soporte de primera clase para programación asíncrona a través de async/await y Futures. Esto permite escribir código asíncrono que se lee como código síncrono, simplificando significativamente el manejo de operaciones que toman tiempo, como llamadas de red o acceso a archivos.

Generics Robustos: Dart soporta generics con reificación completa, lo que significa que la información de tipos genéricos está disponible en tiempo de ejecución. Esto permite verificaciones de tipo más precisas y mejor rendimiento en comparación con sistemas de generics que utilizan type erasure.

Mixins y Herencia: Dart soporta herencia simple de clases pero permite composición más flexible a través de mixins. Los mixins permiten reutilizar código entre múltiples jerarquías de clases sin los problemas asociados con herencia múltiple.

Compilación Flexible: Dart puede ser compilado de múltiples maneras dependiendo del caso de uso. Para desarrollo, utiliza compilación JIT que permite características como hot reload. Para producción, utiliza compilación AOT que produce código nativo optimizado. También puede ser transpilado a JavaScript para ejecución en navegadores web.

Gestión de Memoria Automática: Dart incluye un recolector de basura generacional que maneja automáticamente la gestión de memoria. Esto libera a los desarrolladores de la necesidad de gestionar manualmente la memoria mientras proporciona un rendimiento predecible.

Isolates para Concurrencia: En lugar de threads compartidos, Dart utiliza isolates para concurrencia. Los isolates son unidades de computación aisladas que se comunican a través de paso de mensajes, eliminando la necesidad de sincronización explícita y reduciendo la posibilidad de condiciones de carrera.

#### 1.4 Concepto de variables en programación

Las variables constituyen uno de los conceptos fundamentales en programación, sirviendo como contenedores nombrados para almacenar y manipular datos durante la ejecución de un programa. En su esencia más básica, una variable representa una ubicación en memoria que puede contener un valor y a la cual se puede hacer referencia mediante un identificador simbólico.

El concepto de variable en programación deriva de las matemáticas, donde las variables representan cantidades desconocidas o que pueden cambiar. Sin embargo, en programación, las variables tienen características adicionales importantes: tienen un tipo que determina qué clase de datos pueden almacenar, un alcance que determina dónde pueden ser accedidas, y un tiempo de vida que determina cuándo existen en memoria.

Propósito y Funcionalidad de las Variables: Las variables sirven múltiples propósitos esenciales en programación. Primero, proporcionan una forma de almacenar datos temporalmente durante la ejecución del programa. Esto permite que los programas mantengan estado y procesen información de manera dinámica. Segundo, las variables actúan como abstracciones que permiten a los programadores trabajar con datos sin preocuparse por los detalles específicos de gestión de memoria.

Las variables también facilitan la reutilización de valores. En lugar de repetir literales en múltiples lugares del código, los valores pueden almacenarse en variables y referenciarse según sea

necesario. Esto no solo hace el código más legible sino también más mantenible, ya que cambiar un valor requiere modificar solo la asignación de la variable.

Tipos de Variables: En la mayoría de los lenguajes de programación, incluyendo Dart, las variables pueden clasificarse de varias maneras. Una clasificación importante es por mutabilidad: variables mutables pueden cambiar su valor después de la inicialización, mientras que variables inmutables mantienen su valor inicial durante toda su vida útil.

Otra clasificación importante es por alcance. Las variables locales existen solo dentro del bloque o función donde se declaran. Las variables de instancia pertenecen a objetos específicos y existen mientras el objeto exista. Las variables de clase (o estáticas) pertenecen a la clase en sí y son compartidas entre todas las instancias de la clase.

Gestión de Memoria y Variables: Detrás de escena, las variables están íntimamente relacionadas con la gestión de memoria. Cuando se declara una variable, el sistema debe asignar memoria para almacenar su valor. El tipo de la variable determina cuánta memoria se necesita y cómo se interpreta el contenido de esa memoria.

En lenguajes con gestión manual de memoria, los programadores deben explícitamente asignar y liberar memoria para variables. Sin embargo, en lenguajes modernos como Dart, la gestión de memoria es automática a través de recolección de basura, liberando a los programadores de esta responsabilidad mientras mantienen control sobre el comportamiento del programa.

Variables y Abstracción: Las variables representan un nivel fundamental de abstracción en programación. Permiten a los programadores trabajar con conceptos de alto nivel sin preocuparse por detalles de implementación de bajo nivel. Por ejemplo, una variable llamada temperatura

puede representar un concepto del mundo real sin que el programador necesite preocuparse por la representación binaria específica del valor en memoria.

Esta abstracción es crucial para la productividad del programador y la mantenibilidad del código. Permite que los programas sean escritos en términos de conceptos del dominio del problema en lugar de detalles técnicos de la máquina.

#### 1.5 Variables en Dart: una visión general

En Dart, las variables adoptan las mejores prácticas de lenguajes modernos mientras introducen innovaciones propias que mejoran la seguridad y expresividad del código. El sistema de variables de Dart está diseñado para ser intuitivo para desarrolladores provenientes de otros lenguajes mientras proporciona características avanzadas que previenen errores comunes.

Filosofía de Diseño: El diseño de variables en Dart sigue varios principios fundamentales. Primero, la seguridad por defecto: el sistema está diseñado para prevenir errores comunes como referencias nulas no manejadas. Segundo, la expresividad: el código debe ser claro en su intención sin ser verboso. Tercero, la consistencia: las reglas para variables deben ser uniformes y predecibles a través de diferentes contextos.

Dart logra estos objetivos a través de características como inferencia de tipos automática, null safety obligatorio, y un sistema de modificadores que permite expresar claramente la intención del programador respecto al comportamiento de las variables.

Declaración y Tipos: En Dart, las variables pueden declararse de varias maneras, cada una con implicaciones específicas para el comportamiento del programa. La forma más simple utiliza la palabra clave var , que permite que Dart infiera automáticamente el tipo basándose en el valor

inicial. Alternativamente, los desarrolladores pueden especificar explícitamente el tipo, proporcionando documentación adicional y verificaciones de tipo más estrictas.

El sistema de tipos de Dart distingue entre tipos nullable y non-nullable, una característica crucial para prevenir errores de referencia nula. Esta distinción debe ser considerada desde el momento de la declaración de la variable, ya que afecta cómo la variable puede ser utilizada a lo largo del programa.

Modificadores de Variables: Dart proporciona varios modificadores que alteran el comportamiento de las variables. El modificador final crea variables de solo lectura que pueden

ser asignadas solo una vez. El modificador const crea constantes en tiempo de compilación que

deben tener valores conocidos en tiempo de compilación. El modificador late permite la

inicialización tardía de variables, útil en casos donde la inicialización inmediata no es posible o deseable.

Estos modificadores permiten a los desarrolladores expresar claramente sus intenciones respecto al comportamiento de las variables, lo que ayuda tanto en la legibilidad del código como en la optimización del compilador.

Alcance y Visibilidad: El alcance de las variables en Dart sigue reglas claras y predecibles. Las variables declaradas dentro de funciones o bloques son locales a ese contexto. Las variables declaradas a nivel de clase pueden ser variables de instancia o variables de clase (estáticas). Las variables declaradas a nivel de biblioteca son accesibles desde cualquier parte de esa biblioteca.

Dart también proporciona control sobre la visibilidad de variables a través de convenciones de nomenclatura. Los identificadores que comienzan con guión bajo son privados a la biblioteca donde se declaran, proporcionando encapsulación sin necesidad de palabras clave adicionales.

Integración con Null Safety: Una de las características más importantes de las variables en Dart moderno es su integración con null safety. Este sistema requiere que los desarrolladores sean explícitos sobre si una variable puede contener null, y proporciona garantías en tiempo de compilación sobre la ausencia de errores de referencia nula.

Null safety afecta cómo se declaran, inicializan y utilizan las variables. Las variables non-nullable deben ser inicializadas antes de su uso, mientras que las variables nullable requieren verificaciones explícitas antes de acceder a sus propiedades o métodos.

Rendimiento y Optimización: El diseño de variables en Dart está optimizado para rendimiento. La

inferencia de tipos permite que el compilador genere código más eficiente sin requerir anotaciones explícitas del desarrollador. Los modificadores como final y const proporcionan

información adicional al compilador que puede ser utilizada para optimizaciones.

El sistema de variables también está diseñado para trabajar eficientemente con el recolector de basura de Dart, minimizando la presión sobre el sistema de gestión de memoria mientras manteniendo un rendimiento predecible.

Esta visión general establece la base para una comprensión profunda de las variables en Dart. En los siguientes capítulos, exploraremos cada aspecto en detalle, proporcionando ejemplos prácticos y mejores prácticas para utilizar variables de manera efectiva en aplicaciones Dart reales.

<a id="capitulo-2-declaracion-y-inicializacion-de-variables"></a>
### Capítulo 2: Declaración y inicialización de variables

#### 2.1 Sintaxis básica de declaración

La declaración de variables en Dart sigue una sintaxis clara y consistente que permite múltiples enfoques dependiendo de las necesidades específicas del código. La forma más fundamental de declarar una variable en Dart utiliza la siguiente estructura general:

[modificador] [tipo] identificador [= valor_inicial];

Esta sintaxis flexible permite a los desarrolladores elegir el nivel de explicitidad apropiado para cada situación. En su forma más simple, una declaración de variable puede ser tan concisa como:

var nombre = 'Juan';

En este ejemplo, Dart automáticamente infiere que nombre es de tipo String basándose en el

valor inicial proporcionado. Esta inferencia automática de tipos es una de las características que hace que Dart sea tanto expresivo como seguro en términos de tipos.

La sintaxis también permite declaraciones más explícitas cuando la claridad o el control adicional son necesarios:

String nombre = 'Juan'; int edad = 25; double altura = 1.75; bool esEstudiante = true;

Cada una de estas declaraciones especifica explícitamente el tipo de la variable, proporcionando documentación adicional sobre la intención del programador y permitiendo verificaciones de tipo más estrictas por parte del compilador.

Reglas de Nomenclatura: Los identificadores de variables en Dart deben seguir reglas específicas que garantizan la consistencia y legibilidad del código. Un identificador válido debe comenzar con una letra (a-z, A-Z) o un guión bajo (_), seguido de cualquier combinación de letras, dígitos (0-9) o guiones bajos.

Dart es sensible a mayúsculas y minúsculas, lo que significa que variable , Variable y VARIABLE

son identificadores completamente diferentes. La convención estándar en Dart utiliza camelCase para nombres de variables, donde la primera letra es minúscula y cada palabra subsiguiente comienza con mayúscula:

var nombreCompleto = 'María García'; var fechaNacimiento = DateTime.now(); var numeroTelefono = '+34 123 456 789';

Palabras Reservadas: Dart tiene un conjunto de palabras reservadas que no pueden utilizarse como identificadores de variables. Estas incluyen palabras clave del lenguaje como class , if ,

for , while , return , entre otras. Intentar usar una palabra reservada como nombre de variable

resultará en un error de compilación.

Sin embargo, Dart permite el uso de palabras reservadas como identificadores cuando se utilizan en contextos específicos, como nombres de propiedades en objetos o después de un punto en acceso a miembros. Esta flexibilidad permite interoperabilidad con APIs que pueden usar palabras reservadas de Dart como nombres de propiedades.

#### 2.2 Palabra clave var

La palabra clave var representa una de las características más utilizadas y útiles de Dart para la

declaración de variables. Cuando se utiliza var , Dart emplea su sistema de inferencia de tipos

para determinar automáticamente el tipo más específico posible basándose en el valor inicial proporcionado.

var mensaje = 'Hola, mundo!'; // Inferido como String var contador = 42; // Inferido como int var precio = 19.99; // Inferido como double var activo = true; // Inferido como bool

La inferencia de tipos con var no es simplemente una conveniencia sintáctica; es un mecanismo

sofisticado que analiza el contexto y determina el tipo más restrictivo posible. Esto significa que una vez que una variable es declarada con var y se le asigna un valor inicial, su tipo queda fijado

para toda la vida de la variable.

var numero = 10; // numero es de tipo int numero = 20; // Válido: asignando otro int

// numero = 'veinte'; // Error: no se puede asignar String a int

Ventajas de Usar **** var ****: El uso de var proporciona varios beneficios significativos. Primero,

reduce la verbosidad del código sin sacrificar la seguridad de tipos. Esto es especialmente útil cuando el tipo es obvio por el contexto o cuando se trabaja con tipos complejos con nombres largos.

Segundo, var hace que el código sea más mantenible. Si el tipo de retorno de una función

cambia, las variables que almacenan ese valor no necesitan ser actualizadas manualmente si fueron declaradas con var . El sistema de inferencia automáticamente adaptará el tipo.

var resultado = calcularComplejo(); // Tipo inferido automáticamente var datos = obtenerDatosDeAPI(); // Se adapta al tipo de retorno

Limitaciones y Consideraciones: Aunque var es extremadamente útil, tiene ciertas limitaciones

que los desarrolladores deben entender. La más importante es que var requiere inicialización

inmediata. No es posible declarar una variable con var sin proporcionar un valor inicial, ya que

Dart no tendría información suficiente para inferir el tipo.

// var x; // Error: debe proporcionar un valor inicial var x = 0; // Correcto: tipo inferido como int

Además, cuando se usa var sin inicialización en contextos donde Dart no puede inferir el tipo, la

variable será de tipo dynamic , lo que elimina las ventajas de la verificación de tipos estática.

Mejores Prácticas con **** var ****: La guía de estilo oficial de Dart recomienda usar var para

variables locales cuando el tipo es obvio por el contexto [4]. Esto incluye casos donde el valor inicial hace que el tipo sea inmediatamente claro, o donde el tipo es muy largo y verboso.

Sin embargo, se recomienda usar declaraciones de tipo explícitas cuando el tipo no es inmediatamente obvio, cuando se quiere documentar explícitamente la intención, o cuando se trabaja con APIs públicas donde la claridad es crucial.

#### 2.3 Declaración explícita de tipos

La declaración explícita de tipos en Dart proporciona un control preciso sobre el comportamiento de las variables y sirve como documentación viva del código. Aunque Dart puede inferir tipos automáticamente en muchos casos, hay situaciones donde la especificación explícita de tipos es preferible o necesaria.

String nombre = 'Ana'; int edad = 30; double salario = 45000.50;

bool esPermanente = true; List<String> ciudades = ['Madrid', 'Barcelona', 'Valencia']; Map<String, int> puntuaciones = {'Juan': 95, 'María': 87};

Cuándo Usar Declaración Explícita: La declaración explícita de tipos es especialmente valiosa en varios escenarios. Primero, en APIs públicas donde la claridad del tipo es crucial para los usuarios de la API. Segundo, cuando el tipo no es inmediatamente obvio por el valor inicial. Tercero, cuando se quiere restringir explícitamente qué tipos de valores pueden ser asignados a una variable.

// API pública - tipo explícito para claridad String formatearFecha(DateTime fecha) {

return fecha.toString(); }

// Tipo no obvio por el valor inicial num valor = 42; // Podría ser int o double

// Restricción explícita de tipo Object configuracion = obtenerConfiguracion();

Tipos Genéricos: Dart soporta tipos genéricos que permiten crear código reutilizable mientras mantienen la seguridad de tipos. Los tipos genéricos son especialmente importantes en colecciones, donde especifican qué tipo de elementos puede contener la colección.

List<int> numeros = [1, 2, 3, 4, 5]; Set<String> nombres = {'Ana', 'Luis', 'Carmen'}; Map<String, double> precios = {

'manzana': 1.20, 'naranja': 0.80, 'plátano': 0.60 };

Los tipos genéricos también pueden ser utilizados con tipos personalizados y funciones, proporcionando flexibilidad mientras mantienen la verificación de tipos en tiempo de compilación.

Tipos de Unión y Intersección: Aunque Dart no soporta directamente tipos de unión como algunos otros lenguajes, proporciona mecanismos para trabajar con múltiples tipos posibles. El tipo Object puede contener cualquier valor no nulo, mientras que Object? puede contener

cualquier valor incluyendo null.

Object valor = 42; // Puede ser cualquier tipo no nulo valor = 'texto'; // Válido valor = [1, 2, 3]; // Válido

Object? valorOpcional = null; // Puede ser cualquier tipo o null

valorOpcional = 'algo'; // Válido

#### 2.4 Inicialización de variables

La inicialización de variables en Dart es un aspecto crítico que afecta tanto la seguridad como el

rendimiento del código. Dart proporciona múltiples mecanismos para inicializar variables, cada uno apropiado para diferentes situaciones y patrones de uso.

Inicialización Inmediata: La forma más común de inicialización ocurre en el momento de la declaración. Esta aproximación es simple, clara y garantiza que la variable tenga un valor válido desde el momento de su creación.

var nombre = 'Pedro'; int contador = 0; List<String> elementos = []; Map<String, dynamic> datos = {};

La inicialización inmediata es especialmente importante para variables non-nullable en Dart con null safety habilitado. Estas variables deben tener un valor no nulo antes de poder ser utilizadas, y la inicialización inmediata es la forma más directa de satisfacer este requisito.

Inicialización Tardía: En algunos casos, no es posible o deseable inicializar una variable en el momento de su declaración. Dart proporciona el modificador late para estos escenarios,

permitiendo que la inicialización ocurra después de la declaración pero antes del primer uso.

late String configuracion; late List<int> datos;

void inicializar() { configuracion = cargarConfiguracion(); datos = procesarDatos(); }

void usar() { print(configuracion); // Debe llamarse después de inicializar() print(datos.length); }

El modificador late es particularmente útil en situaciones donde la inicialización depende de

otros factores que no están disponibles en el momento de la declaración, como parámetros de entrada o resultados de operaciones asíncronas.

Inicialización Condicional: Dart permite patrones de inicialización condicional que pueden ser útiles para establecer valores por defecto o manejar casos especiales.

String? entrada = obtenerEntrada(); String mensaje = entrada ?? 'Valor por defecto';

int? numero = obtenerNumero(); int valor = numero != null ? numero * 2 : 0;

El operador de coalescencia nula ( ?? ) es especialmente útil para proporcionar valores por defecto

cuando se trabaja con tipos nullable.

Inicialización de Colecciones: Las colecciones en Dart pueden ser inicializadas de varias maneras, desde literales simples hasta construcciones más complejas que involucran generación dinámica de contenido.

// Inicialización con literales List<int> numeros = [1, 2, 3, 4, 5]; Set<String> colores = {'rojo', 'verde', 'azul'}; Map<String, int> edades = {'Ana': 25, 'Luis': 30};

// Inicialización con constructores List<int> lista = List.filled(10, 0); // Lista de 10 ceros Set<String> conjunto = Set.from(['a', 'b', 'c']); Map<String, int> mapa = Map.fromEntries([ MapEntry('clave1', 1), MapEntry('clave2', 2) ]);

// Inicialización con generadores List<int> cuadrados = [for (int i = 1; i <= 5; i++) i * i]; Set<String> mayusculas = {for (String s in ['a', 'b', 'c']) s.toUpperCase()};

#### 2.5 Buenas prácticas en declaración

El desarrollo de código mantenible y robusto requiere seguir buenas prácticas establecidas para la declaración de variables. Estas prácticas han evolucionado a partir de la experiencia colectiva de la comunidad de desarrolladores y están respaldadas por herramientas de análisis estático y guías de estilo oficiales.

Principio de Menor Privilegio: Una práctica fundamental es declarar variables con el nivel de mutabilidad más restrictivo posible. Si una variable no necesita cambiar después de su inicialización, debe declararse como final . Si el valor es conocido en tiempo de compilación,

debe declararse como const .

// Preferido: inmutable cuando sea posible final String nombre = obtenerNombre(); const int maxIntentos = 3;

// Evitar: mutable cuando no es necesario String nombre = obtenerNombre(); // No cambiará después int maxIntentos = 3; // Valor constante

Nomenclatura Descriptiva: Los nombres de variables deben ser descriptivos y expresar claramente su propósito. Los nombres deben ser lo suficientemente específicos para entender su uso sin necesidad de comentarios adicionales, pero no tan largos que hagan el código difícil de leer.

// Bueno: nombres descriptivos int numeroDeUsuarios = 150; String direccionEmail = 'usuario@ejemplo.com'; bool estaAutenticado = false;

// Evitar: nombres ambiguos o abreviados int n = 150; // ¿Qué representa n? String email = 'usuario@ejemplo.com'; // ¿Dirección o contenido? bool auth = false; // Abreviación no clara

Inicialización Consistente: Las variables deben inicializarse de manera consistente a lo largo del código. Esto incluye usar patrones similares para tipos similares y evitar mezclar diferentes estilos de inicialización sin una razón clara.

// Consistente: mismo patrón para tipos similares List<String> nombres = []; List<int> edades = []; List<bool> estados = [];

// Inconsistente: patrones mezclados sin razón List<String> nombres = []; List<int> edades = List<int>.empty(growable: true); List<bool> estados = <bool>[];

Alcance Mínimo: Las variables deben declararse en el alcance más pequeño posible donde son necesarias. Esto reduce la complejidad cognitiva del código y minimiza la posibilidad de uso accidental o modificación no intencionada.

// Bueno: alcance mínimo void procesarDatos() {

for (int i = 0; i < datos.length; i++) { String elemento = datos[i]; // Declarado donde se usa procesarElemento(elemento); } }

// Evitar: alcance innecesariamente amplio void procesarDatos() {

String elemento; // Declarado demasiado temprano

for (int i = 0; i < datos.length; i++) { elemento = datos[i]; procesarElemento(elemento); } }

Documentación a Través de Tipos: Cuando sea apropiado, usar tipos explícitos para documentar la intención del código, especialmente en APIs públicas o cuando el tipo no es inmediatamente obvio.

// API pública: tipo explícito para claridad Future<List<Usuario>> obtenerUsuarios() async {

// implementación }

// Uso interno: var es apropiado void procesarInternamente() {

var usuarios = obtenerUsuarios(); // Tipo obvio por contexto }

Estas prácticas, cuando se aplican consistentemente, resultan en código que es más fácil de leer, mantener y debuggear. También facilitan la colaboración en equipos de desarrollo al establecer expectativas claras sobre cómo debe estructurarse el código.

<a id="capitulo-3-null-safety-en-dart"></a>
### Capítulo 3: Null safety en Dart

#### 3.1 Introducción a null safety

Null safety representa una de las innovaciones más significativas en la evolución moderna de Dart, introducida como característica estable en Dart 2.12 y convertida en obligatoria en Dart 3.0 [5]. Esta característica fundamental transforma la manera en que los desarrolladores manejan valores potencialmente nulos, moviendo la detección de errores de referencia nula desde el tiempo de ejecución al tiempo de compilación.

El problema de las referencias nulas, famosamente descrito por Tony Hoare como su "error de mil millones de dólares", ha plagado la programación durante décadas [6]. Los errores de referencia nula ocurren cuando el código intenta acceder a propiedades o métodos de una variable que contiene null, resultando en fallos inesperados del programa. Estos errores son particularmente problemáticos porque a menudo se manifiestan solo en tiempo de ejecución, potencialmente en producción, cuando pueden causar el mayor daño.

Dart aborda este problema fundamental a través de un sistema de tipos que distingue explícitamente entre valores que pueden ser null y aquellos que no pueden serlo. Esta distinción no es meramente una convención o una verificación en tiempo de ejecución; está integrada en el

sistema de tipos del lenguaje y es verificada por el compilador antes de que el código pueda ejecutarse.

Filosofía del Diseño: El diseño de null safety en Dart se basa en el principio de "seguridad por defecto". Esto significa que, a menos que se especifique explícitamente lo contrario, las variables no pueden contener null. Esta aproximación invierte la situación tradicional donde null era un valor posible para cualquier variable, requiriendo verificaciones defensivas constantes.

La filosofía también enfatiza la expresividad: el código debe ser claro sobre cuándo null es una posibilidad legítima y cuándo no lo es. Esto no solo previene errores sino que también hace que el código sea más autodocumentado, ya que los tipos comunican explícitamente las expectativas sobre los valores.

Beneficios del Sistema: Null safety proporciona múltiples beneficios tangibles. Primero, elimina una clase completa de errores en tiempo de ejecución, haciendo que las aplicaciones sean más robustas y confiables. Segundo, mejora la productividad del desarrollador al proporcionar retroalimentación inmediata sobre problemas potenciales durante el desarrollo en lugar de descubrirlos durante las pruebas o en producción.

Tercero, permite optimizaciones del compilador más agresivas, ya que el compilador puede asumir que las variables non-nullable siempre contienen valores válidos. Esto puede resultar en código generado más eficiente y mejor rendimiento en tiempo de ejecución.

Impacto en el Ecosistema: La introducción de null safety ha tenido un impacto profundo en todo el ecosistema de Dart. Las bibliotecas existentes han sido migradas para aprovechar null safety, y las nuevas bibliotecas se diseñan desde el principio con null safety en mente. Esto ha resultado en APIs más claras y código más robusto en todo el ecosistema.

#### 3.2 Variables nullable VS non-nullable

La distinción fundamental en null safety de Dart es entre tipos nullable y non-nullable. Esta distinción se expresa a través de la sintaxis del sistema de tipos y tiene implicaciones profundas para cómo se declaran, inicializan y utilizan las variables.

Tipos Non-nullable: Por defecto, todos los tipos en Dart son non-nullable. Esto significa que una variable de tipo String no puede contener null, una variable de tipo int no puede contener null,

y así sucesivamente. Esta es una inversión significativa de la situación en versiones anteriores de Dart y en muchos otros lenguajes.

String nombre = 'Juan'; // Non-nullable: debe contener un String válido int edad = 25; // Non-nullable: debe contener un int válido bool activo = true; // Non-nullable: debe contener un bool válido

// nombre = null; // Error de compilación // edad = null; // Error de compilación // activo = null; // Error de compilación

Los tipos non-nullable proporcionan garantías fuertes sobre el contenido de las variables. El compilador puede asumir que estas variables siempre contienen valores válidos, lo que permite optimizaciones y elimina la necesidad de verificaciones defensivas constantes.

Tipos Nullable: Cuando null es un valor legítimo para una variable, el tipo debe marcarse

explícitamente como nullable agregando un signo de interrogación ( ? ) después del nombre del

tipo. Esto comunica claramente que la variable puede contener null y requiere manejo especial.

String? nombreOpcional = null; // Nullable: puede contener String o null int? edadOpcional; // Nullable: inicializada automáticamente a null bool? activoOpcional = obtenerEstado(); // Puede retornar bool o null

nombreOpcional = 'María'; // Válido: asignando String nombreOpcional = null; // Válido: asignando null

Las variables nullable requieren verificaciones explícitas antes de acceder a sus propiedades o métodos, ya que el compilador no puede garantizar que contengan valores válidos en cualquier momento dado.

Implicaciones de la Inicialización: Los tipos non-nullable deben ser inicializados antes de su uso. Esto puede ocurrir en el momento de la declaración, en el constructor (para variables de instancia), o antes del primer uso (para variables locales). El compilador rastrea el flujo de control para asegurar que las variables non-nullable tengan valores válidos antes de ser accedidas.

// Inicialización inmediata String mensaje = 'Hola';

// Inicialización antes del uso String saludo; if (esMañana()) { saludo = 'Buenos días'; } else { saludo = 'Buenas tardes'; } print(saludo); // Válido: saludo está inicializado en todos los caminos

Las variables nullable, por otro lado, se inicializan automáticamente a null si no se proporciona un

valor inicial explícito. Esto refleja el hecho de que null es un valor válido para estos tipos.

Conversión entre Tipos: Dart proporciona mecanismos para convertir entre tipos nullable y non- nullable de manera segura. La conversión de nullable a non-nullable requiere verificaciones explícitas o el uso de operadores especiales que manejan la posibilidad de null.

String? nombreNullable = obtenerNombre();

// Verificación explícita if (nombreNullable != null) {

String nombreNonNull = nombreNullable; // Promoción automática de tipo print(nombreNonNull.length); // Seguro: sabemos que no es null }

// Operador de aserción null String nombreForzado = nombreNullable!; // Asume que no es null

// Operador de coalescencia null String nombreConDefault = nombreNullable ?? 'Desconocido';

#### 3.3 Operador de nullabilidad ?

El operador de nullabilidad ( ? ) es el mecanismo sintáctico fundamental que permite a los

desarrolladores expresar que una variable puede contener null. Este operador simple pero poderoso transforma el comportamiento de los tipos y habilita el sistema de null safety de Dart.

Sintaxis y Uso Básico: El operador ? se coloca inmediatamente después del nombre del tipo para

indicar que la variable puede contener null además del tipo especificado. Esta sintaxis es consistente a través de todos los tipos en Dart, desde tipos primitivos hasta tipos complejos y genéricos.

// Tipos primitivos nullable int? numero = null; double? precio = 19.99; String? texto = null; bool? estado = true;

// Tipos complejos nullable List<String>? lista = null; Map<String, int>? mapa = {'clave': 1}; DateTime? fecha = DateTime.now();

// Tipos genéricos nullable Future<String>? operacionAsincrona = null; Stream<int>? flujo = null;

Propagación de Nullabilidad: Cuando se trabaja con tipos genéricos, la nullabilidad puede

aplicarse tanto al tipo contenedor como al tipo contenido, creando diferentes semánticas según dónde se coloque el operador ? .

List<String>? listaNullable = null; // La lista puede ser null List<String?> listaDeNullables = [null, 'texto']; // Los elementos pueden ser null List<String?>? ambosNullables = null; // Tanto la lista como los elementos pueden ser null

// Diferencias en el uso listaNullable?.add('elemento'); // Verificación necesaria para la lista listaDeNullables.add(null); // Válido: null es un elemento permitido ambosNullables?.add(null); // Verificación para la lista, null permitido como elemento

Interacción con Herencia: El operador de nullabilidad interactúa de manera específica con la

herencia de tipos. Un tipo nullable es un supertipo del tipo non-nullable correspondiente, lo que significa que un valor non-nullable puede asignarse a una variable nullable, pero no viceversa sin verificaciones adicionales.

String textoNonNull = 'Hola'; String? textoNullable = textoNonNull; // Válido: promoción automática

// String textoNonNull2 = textoNullable; // Error: requiere verificación String textoNonNull2 = textoNullable!; // Válido con aserción String textoNonNull3 = textoNullable ?? 'default'; // Válido con coalescencia

#### 3.4 Manejo de valores null

El manejo efectivo de valores null es crucial para aprovechar completamente el sistema de null safety de Dart. El lenguaje proporciona múltiples operadores y patrones para trabajar con valores nullable de manera segura y expresiva.

Verificación Explícita: La forma más directa de manejar valores nullable es a través de verificaciones explícitas usando declaraciones condicionales. Dart incluye análisis de flujo que reconoce estas verificaciones y promociona automáticamente el tipo de nullable a non-nullable en el contexto apropiado.

String? nombre = obtenerNombre();

if (nombre != null) {

// Dentro de este bloque, 'nombre' es promocionado a String (non-nullable) print(nombre.length); // Seguro: no necesita verificación adicional print(nombre.toUpperCase()); // Todos los métodos de String están disponibles }

// Verificación con retorno temprano if (nombre == null) {

return; // o throw, o manejar el caso null

} // Después de esta verificación, 'nombre' es non-nullable print(nombre.length);

Operador de Acceso Condicional (**** ?. ****): El operador de acceso condicional permite

acceder a propiedades y métodos de manera segura en variables nullable. Si la variable es null, la expresión completa evalúa a null en lugar de lanzar una excepción.

String? texto = obtenerTexto();

// Acceso seguro a propiedades int? longitud = texto?.length; // null si texto es null

// Encadenamiento de acceso condicional String? primerCaracter = texto?.substring(0, 1)?.toUpperCase();

// Llamadas a métodos condicionales bool? contienePalabra = texto?.contains('palabra');

Operador de Coalescencia Null (**** ?? ****): Este operador proporciona un valor por defecto

cuando una expresión evalúa a null. Es especialmente útil para establecer valores por defecto o convertir tipos nullable a non-nullable.

String? nombreOpcional = obtenerNombre(); String nombreFinal = nombreOpcional ?? 'Anónimo';

// Encadenamiento de coalescencia String configuracion = obtenerConfigUsuario() ?? obtenerConfigDefault() ??

'configuracion-hardcoded';

// Con tipos complejos List<String> elementos = obtenerElementos() ?? []; Map<String, int> datos = obtenerDatos() ?? <String, int>{};

Operador de Asignación con Coalescencia (**** ??= ****): Este operador asigna un valor a una

variable solo si la variable es null. Es útil para inicialización perezosa y establecimiento de valores por defecto.

String? cache;

// Asignar solo si es null cache ??= calcularValorCostoso();

// Equivalente a: if (cache == null) {

cache = calcularValorCostoso(); }

// Uso con colecciones List<String>? elementos; elementos ??= []; elementos.add('nuevo elemento');

Operador de Aserción Null (**** ! ****): Cuando el desarrollador está seguro de que una variable

nullable no es null en un contexto específico, puede usar el operador de aserción null para forzar la conversión a non-nullable. Este operador debe usarse con cuidado, ya que lanzará una excepción si la variable es null.

String? nombre = obtenerNombreValidado(); // Sabemos que retorna un valor válido

// Aserción: estamos seguros de que no es null String nombreSeguro = nombre!;

// Uso directo en expresiones int longitud = obtenerTextoValidado()!.length;

// Cuidado: puede lanzar excepción si la suposición es incorrecta String? textoIncierto = obtenerTextoIncierto(); // String peligroso = textoIncierto!; // Podría fallar en tiempo de ejecución

#### 3.5 Migración a null safety

La migración a null safety representa un cambio significativo que requiere planificación cuidadosa y ejecución sistemática. Dart proporciona herramientas y estrategias específicas para facilitar esta transición, permitiendo que los proyectos existentes adopten null safety de manera gradual y segura.

Estrategia de Migración: La migración exitosa a null safety típicamente sigue un enfoque por fases. Primero, se actualiza el SDK de Dart y se configuran las herramientas de desarrollo. Segundo, se ejecutan herramientas de análisis para identificar problemas potenciales. Tercero, se realizan cambios incrementales en el código, comenzando con las partes más críticas o independientes.

// Antes de null safety String nombre; // Podía ser null implícitamente List<String> elementos; // Podía ser null

void inicializar() {

if (nombre != null) { // Verificación defensiva necesaria

print(nombre.length); } }

// Después de null safety String? nombre; // Explícitamente nullable List<String> elementos = []; // Non-nullable con inicialización

void inicializar() {

if (nombre != null) { // Verificación reconocida por el compilador

print(nombre.length); // Promoción automática de tipo } }

Herramientas de Migración: Dart proporciona herramientas automatizadas para asistir en la migración. La herramienta dart migrate analiza el código existente y sugiere cambios necesarios

para adoptar null safety. Esta herramienta utiliza análisis estático sofisticado para inferir qué variables deben ser nullable y cuáles pueden permanecer non-nullable.

# Ejecutar análisis de migración
dart migrate

# Aplicar cambios sugeridos
dart migrate --apply-changes

Patrones de Migración Comunes: Durante la migración, ciertos patrones aparecen frecuentemente. Las variables que se inicializan en constructores o métodos de inicialización pueden necesitar el modificador late . Las variables que pueden legitimamente ser null necesitan

el operador ? . Los parámetros opcionales pueden necesitar valores por defecto o marcarse como

nullable.

// Patrón: inicialización tardía class Configuracion { late String rutaArchivo; // Inicializada en init()

void init(String ruta) { rutaArchivo = ruta; } }

// Patrón: parámetros opcionales void procesarDatos({String? filtro, int limite = 10}) {

// filtro puede ser null, limite tiene valor por defecto }

// Patrón: conversión de APIs legacy String? obtenerValorLegacy() {

// API que podía retornar null return valorLegacy; // Ahora explícitamente nullable }

Consideraciones de Rendimiento: La migración a null safety puede tener implicaciones de rendimiento positivas. El compilador puede generar código más eficiente cuando puede asumir que las variables no son null. Sin embargo, el uso excesivo de verificaciones null puede introducir overhead, por lo que es importante equilibrar la seguridad con el rendimiento.

Migración Gradual: Para proyectos grandes, Dart soporta migración gradual donde diferentes partes del código pueden estar en diferentes estados de migración. Esto permite que los equipos migren incrementalmente sin necesidad de cambiar todo el código base simultáneamente.

// @dart=2.9 - Archivo sin null safety String nombre; // Comportamiento legacy

// Archivo con null safety (sin anotación) String nombre = 'valor'; // Comportamiento null safety

Esta aproximación gradual es especialmente valiosa en proyectos grandes donde una migración completa inmediata no es práctica. Permite que los equipos adopten null safety a su propio ritmo mientras mantienen la funcionalidad existente.

<a id="parte-ii-tipos-de-variables-y-datos"></a>
## Parte II: Tipos de variables y datos

<a id="capitulo-4-tipos-numericos"></a>
### Capítulo 4: Tipos numéricos

#### 4.1 Tipo int - números enteros

El tipo int en Dart representa números enteros sin parte decimal y constituye uno de los tipos

fundamentales más utilizados en la programación. Los enteros en Dart tienen características específicas que los desarrolladores deben comprender para utilizarlos efectivamente en diferentes contextos y plataformas.

Rango y Precisión: En plataformas nativas (aplicaciones móviles y de escritorio compiladas), los enteros de Dart pueden representar valores desde -2^63 hasta 2^63 - 1, proporcionando un rango extremadamente amplio para la mayoría de aplicaciones prácticas [7]. Este rango corresponde a enteros de 64 bits con signo, lo que permite representar números tan grandes como 9,223,372,036,854,775,807.

// Ejemplos de valores int válidos int pequeño = 42; int negativo = -1000; int grande = 9223372036854775807; // Valor máximo en plataformas nativas int minimo = -9223372036854775808; // Valor mínimo en plataformas nativas

// Verificación de límites print(pequeño.runtimeType); // int print('Valor máximo: ${double.maxFinite.toInt()}');

Sin embargo, en plataformas web, donde Dart se compila a JavaScript, los enteros están limitados por las restricciones de JavaScript. En este contexto, los enteros pueden representar valores seguros desde -2^53 hasta 2^53 - 1, que corresponde aproximadamente a ±9,007,199,254,740,991. Esta diferencia es importante para aplicaciones que necesitan funcionar tanto en plataformas nativas como web.

Declaración e Inicialización: Los enteros pueden declararse e inicializarse de múltiples maneras, cada una apropiada para diferentes situaciones. La forma más directa utiliza literales decimales, pero Dart también soporta literales en otras bases numéricas.

// Literales decimales int decimal = 42; int negativo = -17;

// Literales hexadecimales (base 16) int hexadecimal = 0xFF; // 255 en decimal int colorRGB = 0x00FF00; // Verde en RGB

// Literales octales (base 8) - menos comunes int octal = 0o77; // 63 en decimal

// Literales binarios (base 2) - útiles para flags y máscaras int binario = 0b1010; // 10 en decimal int mascara = 0b11110000; // 240 en decimal

Operaciones Aritméticas: Los enteros soportan todas las operaciones aritméticas estándar, con comportamientos específicos que los desarrolladores deben entender para evitar resultados inesperados.

int a = 10; int b = 3;

// Operaciones básicas int suma = a + b; // 13 int resta = a - b; // 7 int multiplicacion = a * b; // 30

// División entera vs división real int divisionEntera = a ~/ b; // 3 (división entera) double divisionReal = a / b; // 3.3333... (retorna double)

// Módulo (resto de división) int modulo = a % b; // 1

// Potenciación - requiere importar dart:math import 'dart:math' as math; int potencia = math.pow(a, 2).toInt(); // 100

Conversiones y Parsing: Dart proporciona métodos robustos para convertir entre enteros y otros tipos, especialmente strings, lo que es crucial para el procesamiento de entrada de usuario y comunicación con APIs.

// String a int String numeroTexto = '123'; int numeroConvertido = int.parse(numeroTexto); // 123

// Manejo de errores en parsing String textoInvalido = 'abc'; try { int numeroInvalido = int.parse(textoInvalido); } catch (e) { print('Error de conversión: $e'); }

// Parsing con valor por defecto int numeroSeguro = int.tryParse(textoInvalido) ?? 0; // 0 si falla

// int a String int numero = 456; String textoNumero = numero.toString(); // '456'

// Formateo con base específica String hexString = numero.toRadixString(16); // '1c8' en hexadecimal

String binString = numero.toRadixString(2); // '111001000' en binario

#### 4.2 Tipo double - números de punto flotante

El tipo double en Dart implementa números de punto flotante de doble precisión según el

estándar IEEE 754, proporcionando la capacidad de representar números con partes decimales y un rango mucho mayor que los enteros [8]. Este tipo es esencial para cálculos científicos, financieros y cualquier aplicación que requiera precisión decimal.

Precisión y Representación: Los valores double utilizan 64 bits para representar números de

punto flotante, proporcionando aproximadamente 15-17 dígitos decimales de precisión. Esta precisión es suficiente para la mayoría de aplicaciones, pero los desarrolladores deben ser conscientes de las limitaciones inherentes de la aritmética de punto flotante.

// Declaración de doubles double precio = 19.99; double temperatura = -15.5; double pi = 3.141592653589793;

// Notación científica double grande = 1.23e6; // 1,230,000 double pequeño = 4.56e-3; // 0.00456

// Valores especiales double infinito = double.infinity; double infinito_negativo = double.negativeInfinity; double no_numero = double.nan; // Not a Number

// Verificación de valores especiales print(infinito.isInfinite); // true print(no_numero.isNaN); // true print(precio.isFinite); // true

Operaciones y Precisión: Las operaciones con números de punto flotante pueden producir resultados que no son exactamente lo que se espera debido a la representación binaria interna. Es importante entender estas limitaciones para escribir código robusto.

double a = 0.1; double b = 0.2; double suma = a + b;

print(suma); // 0.30000000000000004 (no exactamente 0.3) print(suma == 0.3); // false

// Comparación segura con tolerancia bool sonIguales = (suma - 0.3).abs() < 0.0001; // true

// Redondeo para comparaciones double redondeado = double.parse(suma.toStringAsFixed(1)); // 0.3 print(redondeado == 0.3); // true

Métodos Útiles: El tipo double proporciona numerosos métodos para manipulación y formateo

de números de punto flotante.

double numero = 123.456789;

// Redondeo double redondeado = numero.round().toDouble(); // 123.0 double hacia_arriba = numero.ceil().toDouble(); // 124.0 double hacia_abajo = numero.floor().toDouble(); // 123.0

// Truncamiento double truncado = numero.truncate().toDouble(); // 123.0

// Formateo de string String formateado = numero.toStringAsFixed(2); // '123.46' String precision = numero.toStringAsPrecision(4); // '123.5'

// Conversión a int (con pérdida de precisión decimal) int entero = numero.toInt(); // 123

#### 4.3 Tipo num - números genéricos

El tipo num sirve como la superclase tanto de int como de double , proporcionando una

abstracción útil cuando el código necesita trabajar con números sin importar si son enteros o de punto flotante. Esta flexibilidad es especialmente valiosa en APIs y funciones que pueden aceptar cualquier tipo de número.

Jerarquía de Tipos: La jerarquía num → int / double permite polimorfismo numérico, donde una

variable de tipo num puede contener tanto enteros como números de punto flotante, y el

comportamiento específico se determina en tiempo de ejecución.

// Variables num pueden contener int o double num numero1 = 42; // int num numero2 = 3.14; // double num numero3 = 0; // int

// Verificación de tipo en tiempo de ejecución if (numero1 is int) { print('$numero1 es un entero'); }

if (numero2 is double) { print('$numero2 es un double');

}

// Conversión segura int? entero = numero1 is int ? numero1 as int : null; double? decimal = numero2 is double ? numero2 as double : null;

Operaciones Polimórficas: Las operaciones aritméticas con tipo num siguen reglas específicas de

promoción de tipos que determinan el tipo del resultado basándose en los operandos.

num a = 10; // int num b = 3.5; // double

num suma = a + b; // 13.5 (double - promoción automática) num producto = a * 2; // 20 (int - ambos operandos son int)

// El tipo del resultado depende de los operandos print(suma.runtimeType); // double print(producto.runtimeType); // int

// Funciones que aceptan cualquier tipo numérico num calcularPromedio(List<num> numeros) {

if (numeros.isEmpty) return 0; num suma = 0; for (num numero in numeros) { suma += numero; }

return suma / numeros.length; }

// Uso con tipos mixtos List<num> valores = [1, 2.5, 3, 4.7, 5]; num promedio = calcularPromedio(valores); // 3.24

#### 4.4 Operaciones matemáticas

Dart proporciona un conjunto completo de operaciones matemáticas a través de operadores integrados y la biblioteca dart:math . Estas operaciones cubren desde aritmética básica hasta

funciones trigonométricas y logarítmicas avanzadas.

Operadores Aritméticos Básicos: Los operadores aritméticos en Dart siguen las reglas matemáticas estándar de precedencia y asociatividad.

// Operadores básicos int a = 10, b = 3;

int suma = a + b; // 13 int resta = a - b; // 7 int multiplicacion = a * b; // 30 double division = a / b; // 3.3333... int divisionEntera = a ~/ b; // 3 int modulo = a % b; // 1

// Precedencia de operadores int resultado = 2 + 3 * 4; // 14 (no 20) int conParentesis = (2 + 3) * 4; // 20

// Operadores de asignación compuesta int contador = 5; contador += 3; // contador = 8 contador -= 2; // contador = 6 contador *= 2; // contador = 12 contador ~/= 3; // contador = 4 (división entera) contador %= 3; // contador = 1

Biblioteca dart:math: Para operaciones matemáticas más avanzadas, Dart proporciona la biblioteca dart:math que incluye constantes matemáticas y funciones especializadas.

import 'dart:math' as math;

// Constantes matemáticas double pi = math.pi; // 3.141592653589793 double e = math.e; // 2.718281828459045

// Funciones de potencia y raíz double cuadrado = math.pow(5, 2); // 25.0 double cubo = math.pow(2, 3); // 8.0 double raizCuadrada = math.sqrt(16); // 4.0

// Funciones trigonométricas (en radianes) double seno = math.sin(math.pi / 2); // 1.0 double coseno = math.cos(0); // 1.0 double tangente = math.tan(math.pi / 4); // 1.0

// Conversión entre grados y radianes double gradosARadianes(double grados) => grados * math.pi / 180; double radianesAGrados(double radianes) => radianes * 180 / math.pi;

// Funciones logarítmicas double logaritmoNatural = math.log(math.e); // 1.0 double logaritmoBase10 = math.log(100) / math.log(10); // 2.0

// Funciones de redondeo y valor absoluto double absoluto = math.abs(-5.7); // 5.7 double maximo = math.max(10, 20); // 20 double minimo = math.min(10, 20); // 10

#### 4.5 Conversiones entre tipos numéricos

Las conversiones entre diferentes tipos numéricos son operaciones comunes que requieren comprensión de las reglas de Dart y las posibles pérdidas de precisión o rango que pueden ocurrir.

Conversiones Implícitas: Dart realiza algunas conversiones automáticas en contextos específicos, pero es más restrictivo que muchos otros lenguajes para prevenir errores sutiles.

// int a double - conversión automática en operaciones int entero = 5; double decimal = 2.5; double resultado = entero + decimal; // 7.5 (int promovido a double)

// Asignación directa requiere conversión explícita // double x = entero; // Error: no hay conversión implícita double x = entero.toDouble(); // Correcto: conversión explícita

Conversiones Explícitas: Para conversiones que pueden resultar en pérdida de datos, Dart requiere métodos explícitos que hacen clara la intención del programador.

// double a int - puede perder la parte decimal double decimal = 123.789; int entero = decimal.toInt(); // 123 (trunca la parte decimal) int redondeado = decimal.round(); // 124 (redondea al entero más cercano) int hacia_arriba = decimal.ceil(); // 124 (redondea hacia arriba) int hacia_abajo = decimal.floor(); // 123 (redondea hacia abajo)

// Manejo de valores especiales double infinito = double.infinity; double nan = double.nan;

// Conversiones de valores especiales try {

int desde_infinito = infinito.toInt(); // Lanza excepción } catch (e) { print('Error: $e'); }

// Verificación antes de conversión if (decimal.isFinite) {

int seguro = decimal.toInt(); }

Parsing desde Strings: La conversión desde strings es una operación crítica para el procesamiento de entrada de usuario y datos externos.

// Parsing básico String textoEntero = '123'; String textoDecimal = '45.67';

int entero = int.parse(textoEntero); // 123 double decimal = double.parse(textoDecimal); // 45.67

// Parsing seguro con manejo de errores String textoInvalido = 'no-es-numero';

int? enteroSeguro = int.tryParse(textoInvalido); // null si falla double? decimalSeguro = double.tryParse(textoInvalido); // null si falla

// Valores por defecto int enteroConDefault = int.tryParse(textoInvalido) ?? 0; double decimalConDefault = double.tryParse(textoInvalido) ?? 0.0;

// Parsing con diferentes bases (solo para enteros) String hexadecimal = 'FF'; int desde_hex = int.parse(hexadecimal, radix: 16); // 255

String binario = '1010'; int desde_binario = int.parse(binario, radix: 2); // 10

#### 4.6 Separadores de dígitos

Los separadores de dígitos son una característica moderna de Dart que mejora significativamente la legibilidad de números grandes al permitir el uso de guiones bajos como separadores visuales. Esta característica, introducida en Dart 2.6, hace que el código sea más fácil de leer y menos propenso a errores cuando se trabaja con números grandes.

Sintaxis y Uso: Los separadores de dígitos utilizan el carácter de guión bajo ( _ ) y pueden

colocarse en cualquier posición dentro de un literal numérico, excepto al principio o al final.

// Números enteros con separadores int millones = 1_000_000; // Un millón int poblacion = 7_800_000_000; // Población mundial aproximada int bytes = 1_073_741_824; // 1 GB en bytes

// Números decimales con separadores double precio = 1_234.56; // Precio con separador en la parte entera double precision = 0.000_000_001; // Separadores en la parte decimal

// Números en diferentes bases int direccionMAC = 0x00_14_22_01_23_45; // Dirección MAC int mascara = 0b1111_0000_1111_0000; // Máscara binaria int permisos = 0o755_644; // Permisos de archivo en octal

Flexibilidad en la Colocación: Los separadores pueden colocarse de manera flexible para reflejar agrupaciones conceptuales significativas, no solo cada tres dígitos.

// Agrupación por significado conceptual int numeroTelefono = 555_123_4567; // Número telefónico estadounidense int codigoPostal = 28_001; // Código postal español int isbn = 978_84_376_0494_7; // ISBN de libro

// Múltiples separadores para agrupación jerárquica int granNumero = 100__000_000__000_000; // Cien billones con agrupación visual

// En números hexadecimales para bytes int colorRGB = 0xFF_80_40; // Color en formato RGB int direccionMemoria = 0x7FFF_FFFF_FFFF_FFFF; // Dirección de memoria de 64 bits

Mejores Prácticas: El uso efectivo de separadores de dígitos sigue ciertas convenciones que mejoran la legibilidad sin crear confusión.

// Buenas prácticas: agrupación consistente int distanciaKm = 384_400; // Distancia a la Luna en km int velocidadLuz = 299_792_458; // Velocidad de la luz en m/s double constante = 6.626_070_15e-34; // Constante de Planck

// Evitar: uso inconsistente o confuso // int confuso = 1_2_3_4_5; // Agrupación sin sentido // int inconsistente = 1_000_00; // Agrupación inconsistente

#### 4.7 Operadores bitwise

Los operadores bitwise en Dart permiten manipulación directa de los bits individuales en números enteros, proporcionando control de bajo nivel que es esencial para ciertas aplicaciones como programación de sistemas, criptografía, y optimizaciones de rendimiento.

Operadores Básicos: Dart proporciona el conjunto completo de operadores bitwise estándar, cada uno con comportamientos específicos para manipulación de bits.

int a = 0b1100; // 12 en decimal int b = 0b1010; // 10 en decimal

// AND bitwise (&) - 1 solo si ambos bits son 1 int and_result = a & b; // 0b1000 = 8 print('$a & $b = $and_result'); // 12 & 10 = 8

// OR bitwise (|) - 1 si al menos un bit es 1 int or_result = a | b; // 0b1110 = 14 print('$a | $b = $or_result'); // 12 | 10 = 14

// XOR bitwise (^) - 1 si los bits son diferentes int xor_result = a ^ b; // 0b0110 = 6 print('$a ^ $b = $xor_result'); // 12 ^ 10 = 6

// NOT bitwise (~) - invierte todos los bits int not_a = ~a; // Invierte todos los bits de a print('~$a = $not_a'); // Resultado depende del tamaño del entero

Operadores de Desplazamiento: Los operadores de desplazamiento mueven bits hacia la izquierda o derecha, efectivamente multiplicando o dividiendo por potencias de 2.

int numero = 8; // 0b1000

// Desplazamiento a la izquierda (<<) - multiplica por 2^n int izquierda1 = numero << 1; // 16 (8 * 2^1) int izquierda2 = numero << 2; // 32 (8 * 2^2) int izquierda3 = numero << 3; // 64 (8 * 2^3)

// Desplazamiento a la derecha (>>) - divide por 2^n int derecha1 = numero >> 1; // 4 (8 / 2^1) int derecha2 = numero >> 2; // 2 (8 / 2^2) int derecha3 = numero >> 3; // 1 (8 / 2^3)

// Desplazamiento a la derecha sin signo (>>>) int negativo = -8; int desplazamiento_con_signo = negativo >> 1; // Mantiene el signo int desplazamiento_sin_signo = negativo >>> 1; // Rellena con ceros

Aplicaciones Prácticas: Los operadores bitwise tienen numerosas aplicaciones prácticas en programación real.

// Máscaras de bits para flags class Permisos { static const int LEER = 1 << 0; // 0b001 = 1 static const int ESCRIBIR = 1 << 1; // 0b010 = 2 static const int EJECUTAR = 1 << 2; // 0b100 = 4 static bool tienePermiso(int permisos, int permiso) {

return (permisos & permiso) != 0; } static int agregarPermiso(int permisos, int permiso) {

return permisos | permiso; } static int quitarPermiso(int permisos, int permiso) {

return permisos & ~permiso;

} }

// Uso de la clase de permisos int misPermisos = Permisos.LEER | Permisos.ESCRIBIR; // 3 bool puedeEjecutar = Permisos.tienePermiso(misPermisos, Permisos.EJECUTAR); // false int conEjecucion = Permisos.agregarPermiso(misPermisos, Permisos.EJECUTAR); // 7

// Manipulación de colores RGB class Color {

final int valor; Color(this.valor); int get rojo => (valor >> 16) & 0xFF; int get verde => (valor >> 8) & 0xFF; int get azul => valor & 0xFF; static int crearRGB(int r, int g, int b) {

return (r << 16) | (g << 8) | b; } }

// Uso de manipulación de colores Color blanco = Color(0xFFFFFF); print('Rojo: ${blanco.rojo}, Verde: ${blanco.verde}, Azul: ${blanco.azul}');

int colorPersonalizado = Color.crearRGB(255, 128, 64); Color miColor = Color(colorPersonalizado);

Los tipos numéricos en Dart proporcionan una base sólida para cálculos matemáticos y

manipulación de datos numéricos. La comprensión profunda de estos tipos, sus capacidades y limitaciones es esencial para escribir código eficiente y correcto. En el siguiente capítulo, exploraremos los strings y el manejo de texto, otro aspecto fundamental de la programación en Dart.

<a id="capitulo-5-strings-y-texto"></a>
### Capítulo 5: Strings y texto

#### 5.1 Declaración de strings

Los strings en Dart representan secuencias de caracteres UTF-16 y constituyen uno de los tipos de datos más utilizados en la programación moderna. El manejo efectivo de strings es esencial para el desarrollo de aplicaciones que interactúan con usuarios, procesan datos textuales, o se comunican con servicios externos.

Naturaleza de los Strings en Dart: En Dart, un string es un objeto inmutable que contiene una secuencia de unidades de código UTF-16. Esta inmutabilidad significa que una vez creado un string, su contenido no puede modificarse. Cualquier operación que parezca modificar un string en

realidad crea un nuevo objeto string con el contenido modificado.

String mensaje = 'Hola, mundo!'; String nombre = "Ana García"; String vacio = ''; String nulo = String.fromCharCodes([]); // String vacío alternativo

// Los strings son inmutables String original = 'Dart'; String modificado = original + ' es genial'; // Nuevo string print(original); // 'Dart' - sin cambios print(modificado); // 'Dart es genial'

La inmutabilidad de los strings proporciona beneficios importantes en términos de seguridad de hilos y optimización de memoria, ya que múltiples referencias al mismo string pueden compartir la misma representación en memoria sin riesgo de modificación accidental.

Codificación UTF-16: Dart utiliza UTF-16 como codificación interna para strings, lo que permite representar todos los caracteres Unicode de manera eficiente. Esta elección de codificación significa que la mayoría de caracteres comunes (ASCII y caracteres latinos extendidos) se representan con una sola unidad de código de 16 bits, mientras que caracteres menos comunes pueden requerir dos unidades de código (pares sustitutos).

// Caracteres ASCII básicos String ascii = 'Hello'; print(ascii.length); // 5 - cada carácter es una unidad de código

// Caracteres con acentos String acentos = 'café, niño, corazón'; print(acentos.length); // 19 - incluye espacios y comas

// Caracteres Unicode especiales String emoji = '

'; // Saludo y mundo print(emoji.length); // 4 - cada emoji son 2 unidades de código UTF-16

// Caracteres de diferentes idiomas String multiidioma = 'Hello, 你好, ﻣﺮﺣﺒﺎ ,Здравствуйте'; print(multiidioma.length); // Longitud basada en unidades de código UTF-16

Declaración con Diferentes Sintaxis: Dart proporciona flexibilidad en la declaración de strings, permitiendo diferentes estilos de comillas según las necesidades del contexto.

// Comillas simples - estilo preferido para strings simples String simple = 'Este es un string simple';

// Comillas dobles - útiles cuando el string contiene comillas simples

String conComillasSimples = "Él dijo: 'Hola'";

// Escape de caracteres cuando se usan comillas del mismo tipo String conEscape = 'Él dijo: \'Hola\''; String conEscapeDoble = "Ella respondió: \"¡Hola!\"";

// Strings con caracteres especiales String conSaltoLinea = 'Primera línea\nSegunda línea'; String conTab = 'Columna1\tColumna2'; String conBarra = 'Ruta\\archivo.txt'; // Barra invertida literal

#### 5.2 Comillas simples VS dobles

La elección entre comillas simples y dobles en Dart no es meramente estética; cada estilo tiene ventajas específicas según el contexto y el contenido del string. La guía de estilo oficial de Dart recomienda usar comillas simples como estilo por defecto, pero proporciona flexibilidad para casos específicos.

Convención y Estilo: La convención estándar en Dart favorece las comillas simples para la mayoría de strings. Esta convención se basa en la legibilidad y consistencia del código, especialmente cuando se trabaja en equipos de desarrollo.

// Estilo preferido - comillas simples String saludo = 'Buenos días'; String despedida = 'Hasta luego'; String mensaje = 'Bienvenido a Dart';

// Aceptable pero menos preferido para strings simples String alternativo = "Buenos días";

Casos Donde las Comillas Dobles Son Preferibles: Las comillas dobles se vuelven la opción preferida cuando el string contiene comillas simples naturalmente, evitando la necesidad de escape.

// Mejor con comillas dobles - evita escape String cita = "Él dijo: 'La programación es arte'"; String contraccion = "Don't worry, be happy"; String posesivo = "María's book is on the table";

// Alternativa con escape (menos legible) String citaConEscape = 'Él dijo: \'La programación es arte\''; String contraccionConEscape = 'Don\'t worry, be happy';

Consistencia en el Contexto: Cuando se trabaja con código que mezcla strings con diferentes tipos de comillas, es importante mantener consistencia dentro del mismo contexto o función.

// Consistente dentro de la función void mostrarDialogo() {

String titulo = "Confirmación"; String mensaje = "¿Estás seguro de que quieres continuar?"; String botonSi = "Sí"; String botonNo = "No";

// Todos usan comillas dobles por consistencia }

// Mezclado según necesidad pero justificado void procesarTexto() {

String textoSimple = 'Procesando datos...'; String textoConComillas = "El usuario dijo: 'Proceder'";

// Cada estilo tiene justificación clara }

#### 5.3 Interpolación de strings

La interpolación de strings es una característica poderosa de Dart que permite insertar valores de variables y expresiones directamente dentro de literales de string. Esta funcionalidad hace que la construcción de strings dinámicos sea más legible y eficiente que la concatenación tradicional.

Sintaxis Básica: La interpolación utiliza la sintaxis $variable para variables simples y

${expresión} para expresiones más complejas.

String nombre = 'Carlos'; int edad = 28; double altura = 1.75;

// Interpolación simple con variables String presentacion = 'Mi nombre es $nombre y tengo $edad años'; String descripcion = 'Mido $altura metros de altura';

print(presentacion); // Mi nombre es Carlos y tengo 28 años print(descripcion); // Mido 1.75 metros de altura

// Interpolación con expresiones String calculo = 'En 5 años tendré ${edad + 5} años'; String comparacion = 'Soy ${altura > 1.70 ? 'alto' : 'bajo'}';

print(calculo); // En 5 años tendré 33 años print(comparacion); // Soy alto

Interpolación con Objetos: Cuando se interpola un objeto, Dart automáticamente llama al método

toString() del objeto para obtener su representación textual.

DateTime ahora = DateTime.now(); List<String> colores = ['rojo', 'verde', 'azul']; Map<String, int> puntuaciones = {'Ana': 95, 'Luis': 87};

String fechaHora = 'Fecha y hora actual: $ahora'; String listaColores = 'Colores disponibles: $colores'; String resultados = 'Puntuaciones: $puntuaciones';

print(fechaHora); print(listaColores); print(resultados);

// Interpolación con propiedades de objetos String fechaFormateada = 'Hoy es ${ahora.day}/${ahora.month}/${ahora.year}'; String primerColor = 'El primer color es ${colores.first}'; String puntuacionAna = 'Ana obtuvo ${puntuaciones['Ana']} puntos';

Interpolación Compleja: Para expresiones más complejas, las llaves son obligatorias y permiten cualquier expresión válida de Dart.

List<int> numeros = [1, 2, 3, 4, 5]; String nombre = 'producto';

// Operaciones matemáticas String suma = 'La suma es ${numeros.reduce((a, b) => a + b)}'; String promedio = 'El promedio es ${numeros.reduce((a, b) => a + b) / numeros.length}';

// Llamadas a métodos String nombreCapitalizado = 'Nombre: ${nombre.toUpperCase()}'; String longitudNombre = 'El nombre tiene ${nombre.length} caracteres';

// Operadores ternarios String estado = 'El producto está ${numeros.length > 3 ? 'disponible' : 'agotado'}';

// Interpolación anidada (usar con moderación) String complejo = 'Resultado: ${numeros.map((n) => n * 2).join(', ')}';

print(suma); // La suma es 15 print(promedio); // El promedio es 3.0 print(nombreCapitalizado); // Nombre: PRODUCTO print(estado); // El producto está disponible

#### 5.4 Strings multi-línea

Los strings multi-línea en Dart permiten crear texto que abarca múltiples líneas de manera natural y legible. Esta característica es especialmente útil para plantillas, documentación embebida, consultas SQL, o cualquier texto que requiera formato específico.

Sintaxis con Comillas Triples: Dart utiliza comillas triples (simples o dobles) para delimitar strings multi-línea.

// String multi-línea con comillas simples triples String poema = ''' Roses are red, Violets are blue, Dart is awesome, And so are you! ''';

// String multi-línea con comillas dobles triples String mensaje = """ Estimado usuario,

Gracias por usar nuestra aplicación. Esperamos que tengas una excelente experiencia.

Saludos cordiales, El equipo de desarrollo """;

print(poema); print(mensaje);

Preservación de Formato: Los strings multi-línea preservan exactamente el formato, incluyendo espacios en blanco, tabulaciones y saltos de línea.

String código = ''' void main() { print('Hola, mundo!'); for (int i = 0; i < 5; i++) { print('Iteración: \$i'); } } ''';

// El formato se preserva exactamente como se escribió print(código);

Interpolación en Strings Multi-línea: La interpolación funciona normalmente dentro de strings multi-línea, permitiendo contenido dinámico.

String usuario = 'Ana'; int mensajesNuevos = 3; DateTime fecha = DateTime.now();

String notificacion = ''' Hola $usuario,

Tienes $mensajesNuevos mensajes nuevos. Fecha de último acceso: ${fecha.day}/${fecha.month}/${fecha.year}

¿Te gustaría revisarlos ahora? ''';

print(notificacion);

Casos de Uso Prácticos: Los strings multi-línea son especialmente útiles para ciertos tipos de contenido.

// Plantillas HTML String plantillaHTML = ''' <!DOCTYPE html> <html> <head> <title>Mi Aplicación</title> </head> <body> <h1>Bienvenido</h1> <p>Esta es una página generada dinámicamente.</p> </body> </html> ''';

// Consultas SQL String consultaSQL = ''' SELECT u.nombre, u.email, p.titulo FROM usuarios u JOIN posts p ON u.id = p.usuario_id WHERE u.activo = true ORDER BY p.fecha_creacion DESC LIMIT 10; ''';

// Documentación embebida String ayuda = ''' COMANDOS DISPONIBLES: help - Muestra esta ayuda list - Lista todos los elementos add - Agrega un nuevo elemento delete - Elimina un elemento exit - Sale de la aplicación

Para más información sobre un comando específico, usa: help <comando>

''';

#### 5.5 Raw strings

Los raw strings en Dart son strings literales que tratan todos los caracteres como literales, sin

interpretar secuencias de escape. Esta característica es especialmente útil cuando se trabaja con expresiones regulares, rutas de archivos, o cualquier texto que contenga muchas barras invertidas.

Sintaxis de Raw Strings: Los raw strings se crean prefijando el literal de string con la letra r .

// String normal con escapes String rutaNormal = 'C:\\Users\\Usuario\\Documents\\archivo.txt'; String regexNormal = '\\d+\\.\\d+'; // Expresión regular para números decimales

// Raw strings - sin interpretación de escapes String rutaRaw = r'C:\Users\Usuario\Documents\archivo.txt'; String regexRaw = r'\d+\.\d+'; // Mucho más legible

print(rutaNormal); // C:\Users\Usuario\Documents\archivo.txt print(rutaRaw); // C:\Users\Usuario\Documents\archivo.txt print(regexNormal); // \d+\.\d+ print(regexRaw); // \d+\.\d+

Ventajas en Expresiones Regulares: Los raw strings son especialmente valiosos cuando se trabaja con expresiones regulares, donde las barras invertidas son comunes.

// Sin raw string - difícil de leer y propenso a errores String emailRegexNormal = '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}\$';

// Con raw string - mucho más claro String emailRegexRaw = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

// Expresión regular para validar números de teléfono String telefonoRegex = r'^\+?[1-9]\d{1,14}$';

// Expresión regular para URLs String urlRegex = r'https?://[^\s/$.?#].[^\s]*';

Limitaciones de Raw Strings: Los raw strings no pueden contener el carácter de comilla que los delimita, ya que no se pueden escapar caracteres en raw strings.

// Esto no funciona - no se puede escapar la comilla // String invalido = r'Can't use single quotes here';

// Soluciones alternativas String solucion1 = r"Can't use single quotes, but double quotes work";

String solucion2 = 'Can\'t use raw strings here, but escaping works';

// Para strings multi-línea raw String rawMultilinea = r''' Este es un raw string multi-línea. Las \n no se interpretan como saltos de línea. Las \t no se interpretan como tabulaciones. ''';

#### 5.6 Concatenación de strings

Dart proporciona múltiples métodos para concatenar strings, cada uno con ventajas específicas según el contexto y los requisitos de rendimiento. La elección del método apropiado puede afectar tanto la legibilidad del código como su eficiencia.

Concatenación con Operador +: El método más directo utiliza el operador + para unir strings.

String nombre = 'Ana'; String apellido = 'García'; String nombreCompleto = nombre + ' ' + apellido;

print(nombreCompleto); // Ana García

// Concatenación múltiple String saludo = 'Hola, ' + nombre + ' ' + apellido + '!'; print(saludo); // Hola, Ana García!

// Concatenación con otros tipos (requiere conversión) int edad = 25; String presentacion = nombre + ' tiene ' + edad.toString() + ' años';

Concatenación con Literales Adyacentes: Dart permite concatenar strings literales simplemente colocándolos uno al lado del otro.

// Literales adyacentes - concatenación automática String mensaje = 'Este es un mensaje ' 'muy largo que se extiende ' 'a través de múltiples líneas ' 'para mejor legibilidad.';

// Útil para URLs largas o consultas String url = 'https://api.ejemplo.com/' 'v1/usuarios/' 'buscar?' 'nombre=ana&' 'activo=true';

// Funciona incluso con diferentes tipos de comillas

String mixto = 'Primera parte ' "segunda parte " '''tercera parte''';

Interpolación como Alternativa: La interpolación de strings a menudo es más legible que la concatenación explícita.

String nombre = 'Carlos'; int edad = 30; String ciudad = 'Madrid';

// Concatenación tradicional String descripcion1 = 'Mi nombre es ' + nombre +

', tengo ' + edad.toString() + ' años y vivo en ' + ciudad + '.';

// Interpolación (más legible) String descripcion2 = 'Mi nombre es $nombre, tengo $edad años y vivo en $ciudad.';

// Ambos producen el mismo resultado print(descripcion1); print(descripcion2);

StringBuffer para Concatenación Eficiente: Cuando se necesita concatenar muchos strings o hacerlo en un bucle, StringBuffer es más eficiente.

// Ineficiente para muchas concatenaciones String resultado = ''; for (int i = 0; i < 1000; i++) { resultado += 'Número $i '; // Crea un nuevo string en cada iteración }

// Eficiente con StringBuffer StringBuffer buffer = StringBuffer(); for (int i = 0; i < 1000; i++) { buffer.write('Número $i '); } String resultadoEficiente = buffer.toString();

// StringBuffer con múltiples operaciones StringBuffer html = StringBuffer(); html.write('<html>'); html.write('<head><title>Mi Página</title></head>'); html.write('<body>'); html.write('<h1>Bienvenido</h1>'); html.write('<p>Este contenido fue generado dinámicamente.</p>'); html.write('</body>'); html.write('</html>');

String paginaHTML = html.toString();

#### 5.7 Métodos útiles de string

La clase String en Dart proporciona una amplia gama de métodos que facilitan la manipulación y análisis de texto. Estos métodos cubren desde operaciones básicas como búsqueda y reemplazo hasta transformaciones más complejas como división y formateo.

Métodos de Consulta y Búsqueda: Estos métodos permiten examinar el contenido de un string sin modificarlo.

String texto = 'Dart es un lenguaje de programación moderno';

// Propiedades básicas print('Longitud: ${texto.length}'); // 41 print('¿Está vacío? ${texto.isEmpty}'); // false print('¿No está vacío? ${texto.isNotEmpty}'); // true

// Búsqueda de contenido print('¿Contiene "Dart"? ${texto.contains('Dart')}'); // true print('¿Empieza con "Dart"? ${texto.startsWith('Dart')}'); // true print('¿Termina con "moderno"? ${texto.endsWith('moderno')}'); // true

// Búsqueda de posiciones print('Posición de "lenguaje": ${texto.indexOf('lenguaje')}'); // 13 print('Última posición de "e": ${texto.lastIndexOf('e')}'); // 40 print('Posición de "Python": ${texto.indexOf('Python')}'); // -1 (no encontrado)

Métodos de Transformación: Estos métodos crean nuevos strings con transformaciones aplicadas.

String original = ' Hola Mundo ';

// Transformaciones de caso print('Mayúsculas: ${original.toUpperCase()}'); // " HOLA MUNDO " print('Minúsculas: ${original.toLowerCase()}'); // " hola mundo "

// Eliminación de espacios print('Sin espacios: "${original.trim()}"'); // "Hola Mundo" print('Sin espacios izq: "${original.trimLeft()}"'); // "Hola Mundo " print('Sin espacios der: "${original.trimRight()}"'); // " Hola Mundo"

// Reemplazo de contenido String frase = 'Me gusta Java y Java es genial'; print('Reemplazar uno: ${frase.replaceFirst('Java', 'Dart')}'); print('Reemplazar todos: ${frase.replaceAll('Java', 'Dart')}');

// Padding (relleno)

String numero = '42'; print('Relleno izq: "${numero.padLeft(5, '0')}"'); // "00042" print('Relleno der: "${numero.padRight(5, '*')}"'); // "42***"

Métodos de División y Extracción: Estos métodos permiten extraer partes específicas de un string.

String datos = 'nombre,edad,ciudad,país'; String frase = 'Dart es genial';

// División en listas List<String> campos = datos.split(','); print('Campos: $campos'); // [nombre, edad, ciudad, país]

List<String> palabras = frase.split(' '); print('Palabras: $palabras'); // [Dart, es, genial]

// Extracción de subcadenas String subcadena = frase.substring(5); // "es genial" String rango = frase.substring(0, 4); // "Dart" print('Desde posición 5: $subcadena'); print('Rango 0-4: $rango');

// Caracteres individuales String primerCaracter = frase[0]; // 'D' String ultimoCaracter = frase[frase.length - 1]; // 'l' print('Primer carácter: $primerCaracter'); print('Último carácter: $ultimoCaracter');

Métodos de Validación y Comparación: Estos métodos ayudan en la validación y comparación de

strings.

String email = 'usuario@ejemplo.com'; String numero = '12345'; String mixto = 'abc123';

// Comparación (sensible a mayúsculas/minúsculas) String str1 = 'Dart'; String str2 = 'dart'; print('¿Son iguales? ${str1 == str2}'); // false print('Comparación: ${str1.compareTo(str2)}'); // Negativo (str1 < str2)

// Verificaciones de contenido usando expresiones regulares bool esNumerico = RegExp(r'^\d+$').hasMatch(numero); bool esEmail = RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(email);

print('¿Es numérico "$numero"? $esNumerico'); // true print('¿Es email "$email"? $esEmail'); // true

// Métodos de utilidad para casos comunes String textoConEspacios = ' texto '; bool soloEspacios = textoConEspacios.trim().isEmpty; print('¿Solo espacios? $soloEspacios'); // false

Métodos Avanzados y Casos Especiales: Para casos más específicos, Dart proporciona métodos adicionales.

// Trabajo con códigos de caracteres String texto = 'Hola'; List<int> codigos = texto.codeUnits; // Códigos UTF-16 String desdecodigos = String.fromCharCodes(codigos); print('Códigos: $codigos'); print('Desde códigos: $desdecodigos');

// Repetición de strings String guion = '-'; String separador = guion * 20; // "--------------------" print('Separador: $separador');

// Interpolación con formateo personalizado double precio = 123.456; String precioFormateado = 'Precio: \$${precio.toStringAsFixed(2)}'; print(precioFormateado); // Precio: $123.46

// Escape de caracteres especiales para uso en expresiones regulares String textoConCaracteresEspeciales = 'Precio: $100.50'; String escapado = RegExp.escape(textoConCaracteresEspeciales); print('Escapado: $escapado'); // Precio: \$100\.50

Los strings en Dart proporcionan una base sólida para el manejo de texto en aplicaciones modernas. Su diseño inmutable, soporte completo para Unicode, y rica API de métodos los hacen ideales para una amplia gama de tareas de procesamiento de texto. En el siguiente capítulo, exploraremos los valores booleanos y su papel en la lógica de control de programas.

<a id="capitulo-6-valores-booleanos"></a>
### Capítulo 6: Valores booleanos

#### 6.1 Tipo bool

El tipo bool en Dart representa valores de verdad lógica y es fundamental para el control de flujo

y la toma de decisiones en programas. A diferencia de algunos lenguajes que permiten valores "truthy" y "falsy", Dart mantiene un sistema estricto donde solo existen dos valores booleanos válidos: true y false .

Naturaleza del Tipo Boolean: En Dart, el tipo bool es un tipo primitivo que puede contener

únicamente dos valores literales: true y false . Esta simplicidad elimina ambigüedades comunes

en otros lenguajes donde valores como 0, cadenas vacías, o null pueden interpretarse como falsos en contextos booleanos.

bool verdadero = true; bool falso = false; bool? nulo = null; // Solo con null safety - bool nullable

print(verdadero); // true print(falso); // false print(verdadero.runtimeType); // bool

// Verificación de tipo print(verdadero is bool); // true print(42 is bool); // false

Inmutabilidad y Valor: Los valores booleanos son inmutables y representan conceptos lógicos fundamentales. Una vez asignado, un valor booleano no puede cambiar, aunque la variable que lo contiene puede ser reasignada a un nuevo valor booleano.

bool estado = true; print('Estado inicial: $estado'); // true

estado = false; // Reasignación, no mutación print('Estado cambiado: $estado'); // false

// Los valores booleanos son objetos print(estado.toString()); // "false" print(estado.hashCode); // Código hash del valor false

#### 6.2 Literales true y false

Los literales booleanos true y false son palabras reservadas en Dart que representan los únicos

valores posibles del tipo bool . Estos literales son constantes en tiempo de compilación y forman

la base de toda lógica booleana en el lenguaje.

Uso Directo de Literales: Los literales booleanos pueden usarse directamente en cualquier contexto donde se espere un valor bool .

// Asignación directa bool activo = true; bool completado = false;

// En expresiones condicionales if (true) { print('Esto siempre se ejecuta'); }

if (false) { print('Esto nunca se ejecuta'); }

// Como argumentos de función void configurar({required bool habilitado}) { print('Configuración habilitada: $habilitado'); }

configurar(habilitado: true); configurar(habilitado: false);

Constantes Booleanas: Los literales booleanos son constantes en tiempo de compilación, lo que

permite su uso en contextos que requieren valores constantes.

// Constantes de clase class Configuracion {

static const bool DEBUG = true; static const bool PRODUCCION = false;

static const bool LOGGING_HABILITADO = DEBUG; // Basado en otra constante }

// Uso en switch (aunque poco común con booleanos) bool valor = true; switch (valor) {

case true: print('Valor verdadero'); break; case false: print('Valor falso'); break; }

#### 6.3 Operaciones lógicas

Dart proporciona un conjunto completo de operadores lógicos que permiten combinar y manipular valores booleanos para crear expresiones lógicas complejas. Estos operadores siguen las reglas estándar de la lógica booleana y incluyen optimizaciones de evaluación perezosa.

Operadores Lógicos Básicos: Los tres operadores lógicos fundamentales son AND ( && ), OR ( || ),

y NOT ( ! ).

bool a = true; bool b = false;

// Operador AND (&&) - verdadero solo si ambos operandos son verdaderos bool andResult = a && b; // false print('$a && $b = $andResult');

// Operador OR (||) - verdadero si al menos un operando es verdadero bool orResult = a || b; // true print('$a || $b = $orResult');

// Operador NOT (!) - invierte el valor booleano bool notA = !a; // false bool notB = !b; // true print('!$a = $notA'); print('!$b = $notB');

// Combinaciones más complejas bool complejo = (a && !b) || (!a && b); // XOR manual print('XOR de $a y $b: $complejo');

Evaluación Perezosa (Short-Circuit): Los operadores && y || utilizan evaluación perezosa, lo que

significa que el segundo operando solo se evalúa si es necesario.

bool funcionCostosa() { print('Función costosa ejecutada'); return true; }

bool condición = false;

// En este caso, funcionCostosa() NO se ejecuta if (condición && funcionCostosa()) { print('Ambas condiciones son verdaderas'); }

condición = true;

// Ahora funcionCostosa() SÍ se ejecuta if (condición && funcionCostosa()) { print('Ambas condiciones son verdaderas'); }

// Ejemplo con OR bool otroValor = true; if (otroValor || funcionCostosa()) {

// funcionCostosa() NO se ejecuta porque otroValor ya es true print('Al menos una condición es verdadera'); }

Precedencia de Operadores: Es importante entender la precedencia de los operadores lógicos para escribir expresiones correctas.

bool x = true; bool y = false; bool z = true;

// Sin paréntesis - precedencia natural bool resultado1 = x || y && z; // true (AND tiene mayor precedencia) // Equivale a: x || (y && z)

// Con paréntesis para claridad bool resultado2 = (x || y) && z; // true bool resultado3 = x || (y && z); // true (mismo que resultado1)

print('x || y && z = $resultado1'); print('(x || y) && z = $resultado2'); print('x || (y && z) = $resultado3');

// Ejemplo más complejo bool complejo = !x && y || z && !y; // Equivale a: ((!x) && y) || (z && (!y)) print('Expresión compleja: $complejo');

#### 6.4 Evaluación de condiciones

La evaluación de condiciones es el uso principal de los valores booleanos en Dart. Las estructuras de control como if , while , y operadores ternarios dependen de expresiones que evalúan a

valores booleanos para determinar el flujo de ejecución del programa.

Expresiones Condicionales Simples: Las expresiones más básicas involucran comparaciones directas que producen valores booleanos.

int edad = 18; String nombre = 'Ana'; double altura = 1.65;

// Comparaciones numéricas bool esMayorDeEdad = edad >= 18; bool esAlto = altura > 1.70; bool esExactamente18 = edad == 18;

print('¿Es mayor de edad? $esMayorDeEdad'); print('¿Es alto? $esAlto'); print('¿Tiene exactamente 18? $esExactamente18');

// Comparaciones de strings bool nombreEsAna = nombre == 'Ana'; bool nombreEsLargo = nombre.length > 5; bool nombreContienA = nombre.contains('A');

print('¿Se llama Ana? $nombreEsAna'); print('¿Nombre largo? $nombreEsLargo'); print('¿Contiene A? $nombreContienA');

Condiciones Compuestas: Las condiciones reales a menudo requieren combinar múltiples criterios usando operadores lógicos.

int puntuacion = 85; bool haCompletadoCurso = true; int experiencia = 2;

// Condición para promoción bool puedeSerPromovido = puntuacion >= 80 && haCompletadoCurso && experiencia >= 1;

// Condición para descuento bool tieneDescuento = puntuacion >= 90 || (experiencia >= 3 && haCompletadoCurso);

// Condición de exclusión bool noEsElegible = puntuacion < 60 || !haCompletadoCurso || experiencia < 0;

print('¿Puede ser promovido? $puedeSerPromovido'); print('¿Tiene descuento? $tieneDescuento'); print('¿No es elegible? $noEsElegible');

Uso en Estructuras de Control: Los valores booleanos controlan directamente el flujo de ejecución en estructuras condicionales.

bool usuarioAutenticado = true; bool tienePermisos = false; int intentosRestantes = 3;

// Estructura if-else básica if (usuarioAutenticado) { print('Usuario autenticado correctamente'); } else { print('Autenticación requerida'); }

// Condiciones múltiples if (usuarioAutenticado && tienePermisos) { print('Acceso completo concedido'); } else if (usuarioAutenticado && !tienePermisos) { print('Acceso limitado');

} else { print('Acceso denegado'); }

// Bucles con condiciones booleanas while (intentosRestantes > 0 && !usuarioAutenticado) { print('Intento de autenticación...'); // Lógica de autenticación aquí intentosRestantes--; }

// Operador ternario String mensaje = usuarioAutenticado ? 'Bienvenido' : 'Acceso denegado'; print(mensaje);

#### 6.5 Conversiones a boolean

Dart mantiene un sistema estricto de tipos booleanos que no permite conversiones implícitas desde otros tipos. Sin embargo, proporciona métodos y patrones para convertir explícitamente otros valores a booleanos cuando sea necesario.

Ausencia de Conversiones Implícitas: A diferencia de muchos otros lenguajes, Dart no convierte automáticamente valores como 0, cadenas vacías, o null a false.

// Esto NO funciona en Dart (causaría error de compilación) // if (0) { ... } // Error: int no es bool // if ('') { ... } // Error: String no es bool // if (null) { ... } // Error: null no es bool

// Debe ser explícito int numero = 0; String texto = '';

if (numero == 0) { print('El número es cero'); }

if (texto.isEmpty) { print('El texto está vacío'); }

Conversiones Explícitas Comunes: Para convertir otros tipos a booleanos, se deben usar comparaciones explícitas o métodos específicos.

// Conversión de números int valor = 42; bool esPositivo = valor > 0; bool esCero = valor == 0;

bool esNegativo = valor < 0;

// Conversión de strings String entrada = 'true'; bool desdeCadena = entrada.toLowerCase() == 'true';

// Función helper para conversión más flexible bool stringABool(String str) {

switch (str.toLowerCase()) {

case 'true': case '1': case 'yes': case 'on':

return true; case 'false': case '0': case 'no': case 'off':

return false; default:

throw ArgumentError('No se puede convertir "$str" a bool'); } }

// Uso de la función helper print(stringABool('true')); // true print(stringABool('1')); // true print(stringABool('false')); // false print(stringABool('no')); // false

Patrones de Validación Booleana: En aplicaciones reales, a menudo se necesita validar y convertir

entrada de usuario a valores booleanos.

// Validación de entrada de usuario String? validarEntradaBooleana(String entrada) {

final entradaLimpia = entrada.trim().toLowerCase();

if (['true', '1', 'yes', 'on', 'sí', 'verdadero'].contains(entradaLimpia)) {

return 'true'; } else if (['false', '0', 'no', 'off', 'falso'].contains(entradaLimpia)) {

return 'false'; } else {

return null; // Entrada inválida } }

// Función segura de conversión bool? entradaABool(String entrada) {

final validacion = validarEntradaBooleana(entrada); return validacion != null ? validacion == 'true' : null;

}

// Ejemplos de uso print(entradaABool('true')); // true print(entradaABool('sí')); // true print(entradaABool('false')); // false print(entradaABool('invalid')); // null

// Conversión con valor por defecto bool entradaABoolConDefault(String entrada, bool valorDefault) {

return entradaABool(entrada) ?? valorDefault; }

print(entradaABoolConDefault('maybe', false)); // false (usa default)

Uso con Null Safety: En el contexto de null safety, el manejo de valores booleanos nullable requiere consideraciones especiales.

bool? valorNullable = null;

// Verificación antes de uso if (valorNullable != null) {

if (valorNullable) { print('Valor es true'); } else { print('Valor es false'); } } else { print('Valor es null'); }

// Uso del operador ?? para valores por defecto bool valorSeguro = valorNullable ?? false; print('Valor seguro: $valorSeguro');

// Operador de acceso condicional bool? resultado = valorNullable?.toString().isNotEmpty; print('Resultado condicional: $resultado');

// Función que maneja nulls de manera elegante String describirBool(bool? valor) {

return switch (valor) {

true => 'Verdadero', false => 'Falso', null => 'No definido' }; }

print(describirBool(true)); // Verdadero print(describirBool(false)); // Falso

print(describirBool(null)); // No definido

Los valores booleanos en Dart proporcionan una base sólida y sin ambigüedades para la lógica de control en aplicaciones. Su naturaleza estricta previene errores comunes relacionados con conversiones implícitas, mientras que su simplicidad hace que el código sea más predecible y fácil

de entender. En el siguiente capítulo, exploraremos las colecciones, que permiten agrupar y organizar múltiples valores de manera eficiente.

<a id="capitulo-7-colecciones"></a>
### Capítulo 7: Colecciones

#### 7.1 Listas ( list )

Las listas representan la colección más fundamental y ampliamente utilizada en Dart. Una lista es una colección ordenada de elementos que permite duplicados y proporciona acceso indexado a sus elementos. En Dart, las listas son objetos de la clase List y ofrecen una rica API para

manipulación y consulta de datos.

Características Fundamentales: Las listas en Dart mantienen el orden de inserción de los elementos y permiten acceso aleatorio mediante índices basados en cero. Cada elemento en una lista tiene una posición específica que puede usarse para recuperar, modificar o eliminar el elemento.

// Declaración e inicialización básica List<int> numeros = [1, 2, 3, 4, 5]; List<String> nombres = ['Ana', 'Luis', 'Carmen']; List<bool> estados = [true, false, true];

// Lista vacía con tipo específico List<double> precios = []; List<String> ciudades = <String>[];

// Lista con elementos duplicados (permitido) List<String> colores = ['rojo', 'verde', 'rojo', 'azul', 'verde'];

print('Números: $numeros'); print('Nombres: $nombres'); print('Colores: $colores');

Acceso y Modificación de Elementos: Las listas proporcionan acceso directo a elementos mediante índices y permiten modificación in-situ de elementos existentes.

List<String> frutas = ['manzana', 'naranja', 'plátano'];

// Acceso por índice String primera = frutas[0]; // 'manzana'

String ultima = frutas[frutas.length - 1]; // 'plátano'

print('Primera fruta: $primera'); print('Última fruta: $ultima');

// Modificación de elementos frutas[1] = 'pera'; // Cambia 'naranja' por 'pera' print('Después de modificar: $frutas');

// Acceso seguro con verificación de límites if (frutas.length > 2) { print('Tercera fruta: ${frutas[2]}'); }

// Propiedades útiles print('Longitud: ${frutas.length}'); print('¿Está vacía? ${frutas.isEmpty}'); print('¿No está vacía? ${frutas.isNotEmpty}'); print('Primer elemento: ${frutas.first}'); print('Último elemento: ${frutas.last}');

Operaciones de Modificación: Las listas mutables soportan una amplia gama de operaciones para agregar, eliminar y reorganizar elementos.

List<int> numeros = [1, 2, 3];

// Agregar elementos numeros.add(4); // Agrega al final numeros.addAll([5, 6, 7]); // Agrega múltiples elementos numeros.insert(0, 0); // Inserta en posición específica numeros.insertAll(1, [-1, -2]); // Inserta múltiples en posición

print('Después de agregar: $numeros');

// Eliminar elementos numeros.remove(0); // Elimina primera ocurrencia del valor numeros.removeAt(0); // Elimina elemento en índice específico numeros.removeLast(); // Elimina último elemento numeros.removeWhere((n) => n < 0); // Elimina elementos que cumplen condición

print('Después de eliminar: $numeros');

// Limpiar y llenar List<String> palabras = ['uno', 'dos', 'tres']; palabras.clear(); // Elimina todos los elementos palabras.addAll(['nuevo', 'contenido']);

print('Lista limpia y rellenada: $palabras');

Listas Inmutables y de Longitud Fija: Dart permite crear listas con diferentes niveles de mutabilidad según las necesidades de la aplicación.

// Lista inmutable (const) const List<int> constantes = [1, 2, 3, 4, 5]; // constantes.add(6); // Error: no se puede modificar

// Lista de longitud fija List<int> fija = List.filled(5, 0); // [0, 0, 0, 0, 0] fija[0] = 10; // Modificar elementos está permitido fija[4] = 50; // fija.add(6); // Error: no se puede cambiar la longitud

print('Lista fija: $fija');

// Lista no modificable desde una existente List<int> original = [1, 2, 3]; List<int> inmutable = List.unmodifiable(original); // inmutable.add(4); // Error: lista no modificable

// Lista generada List<int> cuadrados = List.generate(5, (index) => index * index); print('Cuadrados: $cuadrados'); // [0, 1, 4, 9, 16]

#### 7.2 Conjuntos ( set )

Los conjuntos en Dart representan colecciones no ordenadas de elementos únicos. La característica principal de un Set es que no permite elementos duplicados, lo que los hace ideales

para operaciones que requieren unicidad y para realizar operaciones matemáticas de conjuntos

como unión, intersección y diferencia.

Características y Declaración: Los conjuntos mantienen automáticamente la unicidad de elementos y proporcionan operaciones eficientes para verificar membresía.

// Declaración básica con literales Set<String> colores = {'rojo', 'verde', 'azul'}; Set<int> numeros = {1, 2, 3, 4, 5};

// Set vacío (importante: usar tipo explícito) Set<String> vacio = <String>{}; Set<int> otroVacio = Set<int>();

// Intentar agregar duplicados (se ignoran) Set<String> frutas = {'manzana', 'naranja', 'manzana'}; print('Frutas: $frutas'); // Solo aparece 'manzana' una vez

// Conversión desde lista (elimina duplicados automáticamente) List<int> listaConDuplicados = [1, 2, 2, 3, 3, 3, 4];

Set<int> sinDuplicados = Set.from(listaConDuplicados); print('Sin duplicados: $sinDuplicados'); // {1, 2, 3, 4}

Operaciones Básicas: Los conjuntos proporcionan métodos eficientes para agregar, eliminar y consultar elementos.

Set<String> lenguajes = {'Dart', 'Java', 'Python'};

// Agregar elementos lenguajes.add('JavaScript'); lenguajes.addAll(['C++', 'Go', 'Rust']);

print('Lenguajes: $lenguajes');

// Verificar membresía (operación muy eficiente) bool tieneDart = lenguajes.contains('Dart'); bool tieneCobol = lenguajes.contains('COBOL');

print('¿Contiene Dart? $tieneDart'); // true print('¿Contiene COBOL? $tieneCobol'); // false

// Eliminar elementos lenguajes.remove('Java'); lenguajes.removeWhere((lang) => lang.startsWith('C'));

print('Después de eliminar: $lenguajes');

// Propiedades útiles print('Cantidad de lenguajes: ${lenguajes.length}'); print('¿Está vacío? ${lenguajes.isEmpty}'); print('Primer elemento: ${lenguajes.first}');

Operaciones de Conjuntos: Los sets soportan operaciones matemáticas clásicas de teoría de conjuntos.

Set<int> conjunto1 = {1, 2, 3, 4, 5}; Set<int> conjunto2 = {4, 5, 6, 7, 8};

// Unión - elementos que están en cualquiera de los conjuntos Set<int> union = conjunto1.union(conjunto2); print('Unión: $union'); // {1, 2, 3, 4, 5, 6, 7, 8}

// Intersección - elementos que están en ambos conjuntos Set<int> interseccion = conjunto1.intersection(conjunto2); print('Intersección: $interseccion'); // {4, 5}

// Diferencia - elementos en el primer conjunto pero no en el segundo Set<int> diferencia = conjunto1.difference(conjunto2);

print('Diferencia: $diferencia'); // {1, 2, 3}

// Verificar relaciones entre conjuntos bool sonDisjuntos = conjunto1.intersection(conjunto2).isEmpty; bool esSubconjunto = {1, 2}.difference(conjunto1).isEmpty;

print('¿Son disjuntos? $sonDisjuntos'); // false print('¿{1,2} es subconjunto de conjunto1? $esSubconjunto'); // true

Casos de Uso Prácticos: Los conjuntos son especialmente útiles para eliminar duplicados y realizar operaciones de filtrado.

// Eliminar duplicados de una lista List<String> nombresConDuplicados = [

'Ana', 'Luis', 'Carmen', 'Ana', 'Pedro', 'Carmen' ]; Set<String> nombresUnicos = Set.from(nombresConDuplicados); List<String> listaSinDuplicados = nombresUnicos.toList();

print('Nombres únicos: $listaSinDuplicados');

// Verificar permisos de usuario Set<String> permisosUsuario = {'leer', 'escribir'}; Set<String> permisosRequeridos = {'leer', 'escribir', 'ejecutar'};

bool tienePermisosCompletos = permisosRequeridos.difference(permisosUsuario).isEmpty; Set<String> permisosFaltantes = permisosRequeridos.difference(permisosUsuario);

print('¿Tiene permisos completos? $tienePermisosCompletos'); print('Permisos faltantes: $permisosFaltantes');

// Filtrar elementos únicos basados en criterios List<String> emails = [

'ana@gmail.com', 'luis@yahoo.com', 'carmen@gmail.com', 'pedro@outlook.com', 'maria@gmail.com' ];

Set<String> dominios = emails.map((email) => email.split('@')[1]).toSet(); print('Dominios únicos: $dominios');

#### 7.3 Mapas ( map )

Los mapas en Dart representan colecciones de pares clave-valor donde cada clave única está asociada con un valor. Los mapas son fundamentales para representar datos estructurados, implementar cachés, y establecer relaciones entre diferentes tipos de datos.

Estructura y Declaración: Un mapa asocia claves únicas con valores, permitiendo búsqueda eficiente de valores mediante sus claves correspondientes.

// Declaración con literales Map<String, int> edades = {

'Ana': 25, 'Luis': 30, 'Carmen': 28 };

Map<String, String> capitales = {

'España': 'Madrid', 'Francia': 'París', 'Italia': 'Roma' };

// Mapa vacío Map<String, double> precios = {}; Map<int, String> productos = <int, String>{};

// Usando constructor Map<String, bool> configuracion = Map<String, bool>(); configuracion['debug'] = true; configuracion['logging'] = false;

print('Edades: $edades'); print('Capitales: $capitales'); print('Configuración: $configuracion');

Acceso y Modificación: Los mapas proporcionan acceso directo a valores mediante claves y permiten modificación dinámica.

Map<String, String> usuario = {

'nombre': 'Ana García', 'email': 'ana@ejemplo.com', 'rol': 'administrador' };

// Acceso a valores String? nombre = usuario['nombre']; String? telefono = usuario['telefono']; // null si no existe

print('Nombre: $nombre'); print('Teléfono: $telefono'); // null

// Acceso seguro con valor por defecto String email = usuario['email'] ?? 'No especificado'; String ciudad = usuario['ciudad'] ?? 'No especificada';

print('Email: $email'); print('Ciudad: $ciudad');

// Modificación y adición usuario['telefono'] = '+34 123 456 789'; usuario['nombre'] = 'Ana García López'; // Modifica valor existente

print('Usuario actualizado: $usuario');

// Verificar existencia de claves bool tieneEmail = usuario.containsKey('email'); bool tieneEdad = usuario.containsKey('edad');

print('¿Tiene email? $tieneEmail'); print('¿Tiene edad? $tieneEdad');

Operaciones Avanzadas: Los mapas soportan operaciones complejas para manipulación y consulta

de datos.

Map<String, int> inventario = {

'manzanas': 50, 'naranjas': 30, 'plátanos': 25, 'peras': 15 };

// Propiedades útiles print('Claves: ${inventario.keys}'); print('Valores: ${inventario.values}'); print('Entradas: ${inventario.entries}'); print('Longitud: ${inventario.length}'); print('¿Está vacío? ${inventario.isEmpty}');

// Iteración sobre el mapa print('\nInventario completo:'); inventario.forEach((fruta, cantidad) { print('$fruta: $cantidad unidades'); });

// Transformaciones Map<String, String> estado = inventario.map((fruta, cantidad) { String estadoStock = cantidad > 20 ? 'Disponible' : 'Bajo stock'; return MapEntry(fruta, estadoStock); });

print('\nEstado del stock: $estado');

// Filtrado Map<String, int> stockBajo = Map.fromEntries( inventario.entries.where((entry) => entry.value < 30) );

print('Stock bajo: $stockBajo');

// Eliminar elementos inventario.remove('peras'); inventario.removeWhere((fruta, cantidad) => cantidad < 20);

print('Después de limpiar: $inventario');

Mapas Anidados y Estructuras Complejas: Los mapas pueden contener otros mapas o colecciones, permitiendo estructuras de datos complejas.

// Estructura de datos anidada Map<String, Map<String, dynamic>> empleados = {

'E001': {

'nombre': 'Ana García', 'departamento': 'Desarrollo', 'salario': 45000.0, 'habilidades': ['Dart', 'Flutter', 'JavaScript'] },

'E002': {

'nombre': 'Luis Martín', 'departamento': 'Diseño', 'salario': 40000.0, 'habilidades': ['Photoshop', 'Illustrator', 'Figma'] } };

// Acceso a datos anidados String? nombreEmpleado = empleados['E001']?['nombre']; List<String>? habilidades = empleados['E001']?['habilidades'];

print('Empleado E001: $nombreEmpleado'); print('Habilidades: $habilidades');

// Modificar datos anidados empleados['E001']?['salario'] = 47000.0; (empleados['E002']?['habilidades'] as List<String>?)?.add('Sketch');

print('Empleados actualizados:'); empleados.forEach((id, datos) { print('$id: ${datos['nombre']} - \$${datos['salario']}'); });

// Agregar nuevo empleado empleados['E003'] = {

'nombre': 'Carmen López', 'departamento': 'Marketing', 'salario': 38000.0, 'habilidades': ['SEO', 'Analytics', 'Content Marketing'] };

#### 7.4 Operaciones comunes en colecciones

Todas las colecciones en Dart comparten un conjunto de operaciones comunes que facilitan la manipulación y consulta de datos. Estas operaciones están disponibles a través de la interfaz

Iterable que implementan todas las colecciones.

Métodos de Consulta: Estos métodos permiten examinar el contenido de las colecciones sin modificarlas.

List<int> numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

// Verificar condiciones bool todosPares = numeros.every((n) => n % 2 == 0); // false bool algunPar = numeros.any((n) => n % 2 == 0); // true bool contieneCinco = numeros.contains(5); // true

print('¿Todos pares? $todosPares'); print('¿Algún par? $algunPar'); print('¿Contiene 5? $contieneCinco');

// Buscar elementos int? primerPar = numeros.firstWhere((n) => n % 2 == 0, orElse: () => -1); int? ultimoImpar = numeros.lastWhere((n) => n % 2 == 1, orElse: () => -1);

print('Primer par: $primerPar'); print('Último impar: $ultimoImpar');

// Contar elementos int cantidadPares = numeros.where((n) => n % 2 == 0).length; print('Cantidad de pares: $cantidadPares');

Métodos de Transformación: Estos métodos crean nuevas colecciones basadas en transformaciones de la colección original.

List<String> palabras = ['dart', 'flutter', 'programming'];

// Transformar elementos List<String> mayusculas = palabras.map((palabra) => palabra.toUpperCase()).toList(); List<int> longitudes = palabras.map((palabra) => palabra.length).toList();

print('Mayúsculas: $mayusculas'); print('Longitudes: $longitudes');

// Filtrar elementos List<String> palabrasLargas = palabras.where((palabra) => palabra.length > 4).toList(); List<String> conT = palabras.where((palabra) => palabra.contains('t')).toList();

print('Palabras largas: $palabrasLargas'); print('Con letra "t": $conT');

// Expandir colecciones anidadas List<List<int>> listas = [[1, 2], [3, 4], [5, 6]]; List<int> aplanada = listas.expand((lista) => lista).toList(); print('Lista aplanada: $aplanada');

// Tomar y saltar elementos List<int> primerosTres = numeros.take(3).toList(); // [1, 2, 3] List<int> saltarTres = numeros.skip(3).toList(); // [4, 5, 6, 7, 8, 9, 10] List<int> rango = numeros.skip(2).take(3).toList(); // [3, 4, 5]

print('Primeros tres: $primerosTres'); print('Saltar tres: $saltarTres'); print('Rango: $rango');

Métodos de Agregación: Estos métodos combinan todos los elementos de una colección en un solo valor.

List<int> valores = [1, 2, 3, 4, 5];

// Reducir a un solo valor int suma = valores.reduce((a, b) => a + b); int producto = valores.reduce((a, b) => a * b); int maximo = valores.reduce((a, b) => a > b ? a : b);

print('Suma: $suma'); // 15 print('Producto: $producto'); // 120 print('Máximo: $maximo'); // 5

// Fold con valor inicial int sumaConInicial = valores.fold(10, (prev, element) => prev + element); String concatenacion = valores.fold('', (prev, element) => prev + element.toString());

print('Suma con inicial: $sumaConInicial'); // 25 print('Concatenación: $concatenacion'); // "12345"

// Join para strings List<String> nombres = ['Ana', 'Luis', 'Carmen']; String unidos = nombres.join(', '); String conY = nombres.join(' y ');

print('Unidos: $unidos'); // "Ana, Luis, Carmen" print('Con y: $conY'); // "Ana y Luis y Carmen"

#### 7.5 Iteración sobre colecciones

La iteración es una operación fundamental para procesar elementos en colecciones. Dart proporciona múltiples formas de iterar sobre colecciones, cada una apropiada para diferentes

situaciones y estilos de programación.

Bucle for-in Tradicional: La forma más simple y legible de iterar sobre elementos.

List<String> frutas = ['manzana', 'naranja', 'plátano'];

// Iteración básica print('Frutas disponibles:'); for (String fruta in frutas) { print('- $fruta'); }

// Con índice usando enumerate for (int i = 0; i < frutas.length; i++) { print('${i + 1}. ${frutas[i]}'); }

// Iteración sobre mapas Map<String, int> edades = {'Ana': 25, 'Luis': 30, 'Carmen': 28};

print('\nEdades:'); for (MapEntry<String, int> entrada in edades.entries) { print('${entrada.key} tiene ${entrada.value} años'); }

// Iteración solo sobre claves o valores print('\nSolo nombres:'); for (String nombre in edades.keys) { print('- $nombre'); }

print('\nSolo edades:'); for (int edad in edades.values) { print('- $edad años'); }

Método forEach: Proporciona una forma funcional de iterar con funciones callback.

List<int> numeros = [1, 2, 3, 4, 5];

// forEach básico print('Números:'); numeros.forEach((numero) { print('Número: $numero'); });

// forEach con función nombrada void procesarNumero(int n) { print('Procesando: ${n * 2}');

}

numeros.forEach(procesarNumero);

// forEach en mapas Map<String, String> configuracion = {

'tema': 'oscuro', 'idioma': 'español', 'notificaciones': 'habilitadas' };

configuracion.forEach((clave, valor) { print('$clave: $valor'); });

Iteración con Transformación: Combinar iteración con transformación de datos.

List<String> palabras = ['hola', 'mundo', 'dart'];

// Transformar durante iteración print('Palabras en mayúsculas:'); palabras .map((palabra) => palabra.toUpperCase()) .forEach((palabra) => print('- $palabra'));

// Filtrar y procesar List<int> numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

print('\nNúmeros pares duplicados:'); numeros .where((n) => n % 2 == 0) .map((n) => n * 2) .forEach((n) => print('- $n'));

// Iteración con índice usando map con índice print('\nPalabras con índice:'); palabras.asMap().forEach((indice, palabra) { print('$indice: $palabra'); });

#### 7.6 Métodos de transformación

Los métodos de transformación permiten crear nuevas colecciones basadas en operaciones aplicadas a colecciones existentes. Estos métodos siguen el paradigma funcional y son fundamentales para el procesamiento de datos en Dart.

Map - Transformación Uno a Uno: El método map aplica una función a cada elemento y retorna

una nueva colección con los resultados.

List<int> numeros = [1, 2, 3, 4, 5];

// Transformaciones numéricas List<int> cuadrados = numeros.map((n) => n * n).toList(); List<double> raices = numeros.map((n) => n.sqrt()).toList(); List<String> textos = numeros.map((n) => 'Número $n').toList();

print('Originales: $numeros'); print('Cuadrados: $cuadrados'); print('Raíces: $raices'); print('Textos: $textos');

// Transformación de objetos List<Map<String, dynamic>> usuarios = [ {'nombre': 'Ana', 'edad': 25}, {'nombre': 'Luis', 'edad': 30}, {'nombre': 'Carmen', 'edad': 28} ];

List<String> nombres = usuarios.map((usuario) => usuario['nombre'] as String).toList(); List<String> presentaciones = usuarios.map((usuario) =>

'${usuario['nombre']} (${usuario['edad']} años)' ).toList();

print('Nombres: $nombres'); print('Presentaciones: $presentaciones');

Where - Filtrado de Elementos: El método where selecciona elementos que cumplen una

condición específica.

List<int> numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

// Filtros numéricos List<int> pares = numeros.where((n) => n % 2 == 0).toList(); List<int> mayoresQueCinco = numeros.where((n) => n > 5).toList(); List<int> rango = numeros.where((n) => n >= 3 && n <= 7).toList();

print('Pares: $pares'); print('Mayores que 5: $mayoresQueCinco'); print('Rango 3-7: $rango');

// Filtros de strings List<String> palabras = ['dart', 'flutter', 'programming', 'mobile', 'web'];

List<String> largas = palabras.where((p) => p.length > 5).toList(); List<String> conM = palabras.where((p) => p.contains('m')).toList(); List<String> empiezanConP = palabras.where((p) => p.startsWith('p')).toList();

print('Palabras largas: $largas');

print('Con "m": $conM'); print('Empiezan con "p": $empiezanConP');

Expand - Aplanamiento de Colecciones: El método expand transforma cada elemento en una

colección y luego aplana el resultado.

// Expandir listas anidadas List<List<int>> listasAnidadas = [[1, 2], [3, 4, 5], [6]]; List<int> aplanada = listasAnidadas.expand((lista) => lista).toList(); print('Aplanada: $aplanada'); // [1, 2, 3, 4, 5, 6]

// Expandir strings en caracteres List<String> palabras = ['hola', 'mundo']; List<String> caracteres = palabras.expand((palabra) => palabra.split('')).toList(); print('Caracteres: $caracteres'); // [h, o, l, a, m, u, n, d, o]

// Expandir con transformación List<int> numeros = [1, 2, 3]; List<int> repetidos = numeros.expand((n) => List.filled(n, n)).toList(); print('Repetidos: $repetidos'); // [1, 2, 2, 3, 3, 3]

// Caso práctico: expandir rangos List<String> rangos = ['1-3', '5-7', '9-10']; List<int> numerosExpandidos = rangos.expand((rango) { List<String> partes = rango.split('-'); int inicio = int.parse(partes[0]); int fin = int.parse(partes[1]); return List.generate(fin - inicio + 1, (i) => inicio + i); }).toList();

print('Números expandidos: $numerosExpandidos'); // [1, 2, 3, 5, 6, 7, 9, 10]

Combinación de Transformaciones: Los métodos de transformación pueden encadenarse para crear pipelines de procesamiento complejos.

List<String> textos = [

'Dart es genial', 'Flutter es increíble', 'Programming is fun', 'Mobile development rocks' ];

// Pipeline complejo de transformaciones List<String> resultado = textos .where((texto) => texto.contains('e')) // Filtrar textos con 'e' .map((texto) => texto.toLowerCase()) // Convertir a minúsculas .map((texto) => texto.split(' ')) // Dividir en palabras .expand((palabras) => palabras) // Aplanar lista de palabras

.where((palabra) => palabra.length > 3) // Palabras de más de 3 letras .map((palabra) => palabra.toUpperCase()) // Convertir a mayúsculas .toSet() // Eliminar duplicados .toList(); // Convertir de vuelta a lista

print('Resultado del pipeline: $resultado');

// Ejemplo práctico: procesamiento de datos de ventas List<Map<String, dynamic>> ventas = [ {'producto': 'Laptop', 'precio': 1200.0, 'cantidad': 2}, {'producto': 'Mouse', 'precio': 25.0, 'cantidad': 5}, {'producto': 'Teclado', 'precio': 80.0, 'cantidad': 3}, {'producto': 'Monitor', 'precio': 300.0, 'cantidad': 1}, ];

// Calcular ventas totales por producto List<Map<String, dynamic>> ventasTotales = ventas .map((venta) => {

'producto': venta['producto'], 'total': (venta['precio'] as double) * (venta['cantidad'] as int) }) .where((venta) => (venta['total'] as double) > 100) .toList();

print('Ventas totales > \$100:'); ventasTotales.forEach((venta) { print('${venta['producto']}: \$${venta['total']}'); });

Las colecciones en Dart proporcionan herramientas poderosas y flexibles para organizar y manipular datos. Su rica API y integración con características funcionales del lenguaje las hacen ideales para una amplia gama de aplicaciones, desde simples listas de elementos hasta estructuras de datos complejas y pipelines de procesamiento sofisticados. En el siguiente capítulo, exploraremos tipos especiales que complementan las colecciones básicas y proporcionan funcionalidad adicional para casos de uso específicos.

<a id="capitulo-8-tipos-especiales"></a>
### Capítulo 8: Tipos especiales

#### 8.1 Tipo dynamic

El tipo dynamic en Dart representa un tipo especial que desactiva la verificación de tipos estática,

permitiendo que una variable contenga valores de cualquier tipo y que se realicen operaciones sobre ella sin verificación en tiempo de compilación. Aunque proporciona flexibilidad máxima, debe usarse con precaución ya que sacrifica las garantías de seguridad de tipos que caracterizan a Dart.

Naturaleza y Comportamiento: Una variable de tipo dynamic puede contener cualquier valor y

permite cualquier operación, con la verificación de tipos diferida hasta el tiempo de ejecución. Esto

significa que errores de tipo que normalmente serían detectados durante la compilación solo se manifestarán cuando el código se ejecute.

dynamic variable = 42; print(variable); // 42 print(variable.runtimeType); // int

// Cambiar a un tipo completamente diferente variable = 'Hola mundo'; print(variable); // Hola mundo print(variable.runtimeType); // String

// Cambiar a una colección variable = [1, 2, 3, 4, 5]; print(variable); // [1, 2, 3, 4, 5] print(variable.runtimeType); // List<int>

// Cambiar a un mapa variable = {'nombre': 'Ana', 'edad': 25}; print(variable); // {nombre: Ana, edad: 25} print(variable.runtimeType); // _Map<String, Object>

Operaciones Sin Verificación: Con dynamic , cualquier operación es sintácticamente válida, pero

puede fallar en tiempo de ejecución si el tipo actual no soporta la operación.

dynamic valor = 'Hola';

// Estas operaciones son válidas sintácticamente print(valor.length); // 4 - funciona porque String tiene length print(valor.toUpperCase()); // HOLA - funciona porque String tiene toUpperCase

// Cambiar el tipo valor = 42;

// Estas operaciones fallarán en tiempo de ejecución try { print(valor.length); // Error: int no tiene propiedad length } catch (e) { print('Error: $e'); }

try { print(valor.toUpperCase()); // Error: int no tiene método toUpperCase } catch (e) { print('Error: $e'); }

// Pero operaciones numéricas funcionan print(valor + 8); // 50 - funciona porque valor es int

Casos de Uso Legítimos: Aunque generalmente se debe evitar, dynamic tiene casos de uso válidos

en situaciones específicas.

// Deserialización de JSON String jsonString = '{"nombre": "Ana", "edad": 25, "activo": true}'; Map<String, dynamic> datos = jsonDecode(jsonString);

// Los valores pueden ser de diferentes tipos String nombre = datos['nombre']; // String int edad = datos['edad']; // int bool activo = datos['activo']; // bool

print('Nombre: $nombre, Edad: $edad, Activo: $activo');

// Interoperabilidad con APIs externas dynamic resultadoAPI = llamarAPIExterna(); if (resultadoAPI is Map) {

// Tratar como mapa print('Resultado es un mapa: $resultadoAPI'); } else if (resultadoAPI is List) {

// Tratar como lista print('Resultado es una lista: $resultadoAPI'); } else {

// Otro tipo

print('Resultado de tipo: ${resultadoAPI.runtimeType}'); }

#### 8.2 Tipo object

El tipo Object es la clase base de todas las clases en Dart y representa el tipo más general posible

para valores no nulos. A diferencia de dynamic , Object mantiene la verificación de tipos estática,

pero solo permite operaciones que están disponibles en la clase Object base.

Jerarquía de Tipos: En Dart, todas las clases heredan directa o indirectamente de Object , lo que

lo convierte en el tipo más general para valores no nulos.

Object numero = 42; Object texto = 'Hola'; Object lista = [1, 2, 3]; Object mapa = {'clave': 'valor'};

// Todas estas variables son de tipo Object print(numero.runtimeType); // int print(texto.runtimeType); // String print(lista.runtimeType); // List<int> print(mapa.runtimeType); // _Map<String, String>

// Métodos disponibles en Object print(numero.toString()); // "42" print(texto.hashCode); // Código hash del string print(lista == [1, 2, 3]); // false (diferentes instancias)

Verificación de Tipos y Casting: Con Object , se requiere verificación explícita de tipos para

acceder a funcionalidad específica.

Object valor = 'Dart es genial';

// Verificación de tipo con is if (valor is String) {

// Dentro de este bloque, valor es promocionado a String print('Longitud: ${valor.length}'); print('Mayúsculas: ${valor.toUpperCase()}'); }

// Casting explícito (peligroso si el tipo es incorrecto) String textoForzado = valor as String; print('Texto forzado: $textoForzado');

// Casting seguro con verificación String? textoSeguro = valor is String ? valor as String : null; print('Texto seguro: $textoSeguro');

// Función que acepta cualquier objeto void procesarObjeto(Object obj) { print('Procesando objeto de tipo: ${obj.runtimeType}');

if (obj is String) { print('Es un string de longitud: ${obj.length}'); } else if (obj is int) { print('Es un entero con valor: $obj'); } else if (obj is List) { print('Es una lista con ${obj.length} elementos'); } else { print('Tipo no reconocido específicamente'); } }

procesarObjeto('Hola'); procesarObjeto(42); procesarObjeto([1, 2, 3]);

#### 8.3 Tipo void

El tipo void en Dart indica que una función no retorna un valor útil. Es un tipo especial que se usa

exclusivamente como tipo de retorno de funciones y métodos que realizan acciones pero no producen un resultado que deba ser utilizado por el código que los llama.

Uso en Funciones: void se utiliza para documentar claramente que una función no retorna un

valor significativo.

// Función que no retorna valor void saludar(String nombre) { print('Hola, $nombre!'); }

// Función que realiza una acción sin retornar resultado void configurarSistema() { print('Configurando sistema...'); // Lógica de configuración print('Sistema configurado correctamente'); }

// Método de clase que modifica estado interno class Contador { int _valor = 0;

void incrementar() { _valor++; }

void decrementar() { _valor--; }

void reiniciar() { _valor = 0; } int get valor => _valor; }

// Uso de funciones void saludar('Ana'); configurarSistema();

Contador contador = Contador(); contador.incrementar(); contador.incrementar(); print('Valor del contador: ${contador.valor}');

Diferencia con Funciones que No Especifican Tipo: Aunque técnicamente las funciones void

pueden retornar valores, hacerlo va contra la intención del tipo y debe evitarse.

// Función void que técnicamente puede retornar algo (no recomendado) void funcionProblematica() {

return 42; // Técnicamente válido pero va contra la semántica }

// Mejor práctica: usar tipo de retorno apropiado int funcionCorrecta() {

return 42; }

// Función void apropiada void registrarEvento(String evento) { print('Evento registrado: $evento');

// No retorna nada intencionalmente }

#### 8.4 Tipo never

El tipo Never representa el tipo de expresiones que nunca completan normalmente. Se introdujo

en Dart 2.12 junto con null safety y se usa para indicar que una función nunca retorna, ya sea porque lanza una excepción o porque entra en un bucle infinito.

Funciones que Nunca Retornan: Never se usa para funciones que siempre lanzan excepciones o

que nunca terminan.

// Función que siempre lanza una excepción Never lanzarError(String mensaje) {

throw Exception(mensaje); }

// Función que nunca termina Never bucleInfinito() {

while (true) {

// Bucle que nunca termina print('Ejecutando...'); } }

// Función que sale del programa Never salirDelPrograma(int código) { exit(código); }

// Uso en análisis de flujo void procesarValor(int? valor) {

if (valor == null) { lanzarError('Valor no puede ser null');

// El compilador sabe que esta línea nunca se ejecuta // porque lanzarError nunca retorna }

// Aquí el compilador sabe que valor no es null print('Valor procesado: ${valor + 1}'); }

Análisis de Flujo: Never ayuda al compilador a entender el flujo de control y realizar análisis más

precisos.

// Función helper para validación Never fallarValidacion(String razon) { throw ArgumentError('Validación falló: $razon'); }

// Uso en validación void validarEdad(int edad) {

if (edad < 0) { fallarValidacion('La edad no puede ser negativa'); }

if (edad > 150) { fallarValidacion('La edad no puede ser mayor a 150'); }

// El compilador sabe que aquí edad está en rango válido

print('Edad válida: $edad'); }

// Función que maneja casos imposibles Never casoImposible() { throw StateError('Este código nunca debería ejecutarse'); }

// Uso en switch exhaustivo String procesarEstado(String estado) { switch (estado) { case 'activo': return 'El sistema está activo'; case 'inactivo': return 'El sistema está inactivo'; case 'mantenimiento': return 'El sistema está en mantenimiento'; default: casoImposible(); // Indica que este caso no debería ocurrir } }

<a id="capitulo-9-variables-final-y-const"></a>
### Capítulo 9: Variables final y const

#### 9.1 Palabra clave final

La palabra clave final en Dart crea variables de solo lectura que pueden ser asignadas solo una

vez. A diferencia de las variables regulares, una variable final no puede ser reasignada después

de su inicialización, proporcionando inmutabilidad a nivel de referencia y ayudando a prevenir errores de modificación accidental.

Características de Variables Final: Las variables final deben ser inicializadas antes de su primer

uso, pero esta inicialización puede ocurrir en tiempo de ejecución, lo que las distingue de las constantes en tiempo de compilación.

// Inicialización inmediata final String nombre = 'Ana García'; final int edad = 25; final DateTime fechaNacimiento = DateTime(1998, 5, 15);

// Inicialización con cálculo en tiempo de ejecución final String saludo = 'Hola, ' + nombre; final int añoActual = DateTime.now().year; final int añosVividos = añoActual - fechaNacimiento.year;

print('$saludo, tienes $añosVividos años');

// Error: no se puede reasignar

// nombre = 'Luis Martín'; // Error de compilación // edad = 30; // Error de compilación

Inicialización Tardía: Las variables final pueden declararse sin inicialización inmediata, pero

deben ser asignadas antes de su primer uso.

final String configuracion; final List<int> datos;

// Inicialización condicional bool esProduccion = true; if (esProduccion) { configuracion = 'config-produccion.json'; datos = [1, 2, 3, 4, 5]; } else { configuracion = 'config-desarrollo.json'; datos = [10, 20, 30]; }

print('Usando configuración: $configuracion'); print('Datos: $datos');

// Ahora las variables están inicializadas y pueden usarse // pero no pueden ser reasignadas

Final vs Inmutabilidad Profunda: Es importante entender que final solo hace inmutable la

referencia, no necesariamente el objeto al que apunta.

// La referencia es final, pero el contenido puede cambiar final List<String> frutas = ['manzana', 'naranja']; frutas.add('plátano'); // Válido: modificamos el contenido frutas.remove('manzana'); // Válido: modificamos el contenido

print('Frutas: $frutas'); // [naranja, plátano]

// Pero no podemos reasignar la referencia // frutas = ['nueva', 'lista']; // Error de compilación

// Para inmutabilidad profunda, usar listas inmutables final List<String> frutasInmutables = List.unmodifiable(['manzana', 'naranja']); // frutasInmutables.add('plátano'); // Error en tiempo de ejecución

#### 9.2 Palabra clave const

La palabra clave const crea constantes en tiempo de compilación, valores que deben ser

conocidos y calculables durante la compilación del programa. Las constantes const proporcionan

el nivel más alto de inmutabilidad y permiten optimizaciones significativas del compilador.

Constantes en Tiempo de Compilación: Los valores const deben ser determinables

completamente durante la compilación, sin depender de cálculos en tiempo de ejecución.

// Constantes básicas const String appName = 'Mi Aplicación'; const int versión = 1; const double pi = 3.14159; const bool debugMode = true;

// Constantes calculadas con otras constantes const String versionCompleta = '$appName v$versión'; const double radio = 5.0; const double area = pi * radio * radio;

print('$versionCompleta'); print('Área del círculo: $area');

// Error: no se puede usar valores de tiempo de ejecución // const DateTime ahora = DateTime.now(); // Error de compilación // const String entrada = stdin.readLineSync(); // Error de compilación

Constructores Const: Las clases pueden tener constructores const que crean instancias

inmutables en tiempo de compilación.

class Punto {

final double x; final double y;

const Punto(this.x, this.y);

// Constructor nombrado const const Punto.origen() : x = 0, y = 0; @override String toString() => 'Punto($x, $y)'; }

// Instancias const const Punto origen = Punto.origen(); const Punto esquina = Punto(10, 10);

// Las instancias const son idénticas si tienen los mismos valores const Punto p1 = Punto(5, 5); const Punto p2 = Punto(5, 5); print('¿Son idénticos? ${identical(p1, p2)}'); // true

// Comparación con instancias no const final Punto p3 = Punto(5, 5); final Punto p4 = Punto(5, 5);

print('¿Son idénticos? ${identical(p3, p4)}'); // false

Colecciones Const: Las colecciones pueden ser declaradas como const , creando colecciones

inmutables en tiempo de compilación.

// Listas const const List<int> numeros = [1, 2, 3, 4, 5]; const List<String> colores = ['rojo', 'verde', 'azul'];

// Sets const const Set<String> lenguajes = {'Dart', 'Java', 'Python'};

// Maps const const Map<String, int> edades = {

'Ana': 25, 'Luis': 30, 'Carmen': 28 };

// Estas colecciones son completamente inmutables // numeros.add(6); // Error en tiempo de ejecución // colores[0] = 'amarillo'; // Error en tiempo de ejecución

print('Números: $numeros'); print('Colores: $colores'); print('Lenguajes: $lenguajes'); print('Edades: $edades');

// Colecciones const anidadas const List<List<int>> matriz = [ [1, 2, 3], [4, 5, 6], [7, 8, 9] ];

const Map<String, List<String>> categorias = {

'frutas': ['manzana', 'naranja', 'plátano'], 'verduras': ['lechuga', 'tomate', 'zanahoria'], 'carnes': ['pollo', 'res', 'cerdo'] };

#### 9.3 Diferencias entre final y const

Aunque tanto final como const crean variables que no pueden ser reasignadas, tienen

diferencias fundamentales en cuanto a cuándo se evalúan sus valores y qué tipos de valores pueden contener.

Tiempo de Evaluación: La diferencia más importante es cuándo se determina el valor de la

variable.

// const: valor conocido en tiempo de compilación const int constanteCompilacion = 42; const String mensaje = 'Hola mundo';

// final: valor determinado en tiempo de ejecución final DateTime ahora = DateTime.now(); final String saludoPersonalizado = 'Hola, usuario ${DateTime.now().millisecond}';

print('Constante: $constanteCompilacion'); print('Mensaje: $mensaje'); print('Ahora: $ahora'); print('Saludo: $saludoPersonalizado');

// Error: const no puede usar valores de tiempo de ejecución // const DateTime tiempoConst = DateTime.now(); // Error de compilación

// Válido: final puede usar valores de tiempo de ejecución final DateTime tiempoFinal = DateTime.now();

Optimizaciones del Compilador: Las constantes const permiten optimizaciones que final no

puede proporcionar.

// Instancias const son reutilizadas const String texto1 = 'Hola'; const String texto2 = 'Hola'; print('¿Misma instancia? ${identical(texto1, texto2)}'); // true

// Instancias final son diferentes final String texto3 = 'Hola'; final String texto4 = 'Hola'; print('¿Misma instancia? ${identical(texto3, texto4)}'); // false

// Listas const vs final const List<int> listaConst = [1, 2, 3]; final List<int> listaFinal = [1, 2, 3];

// Múltiples referencias a la misma lista const const List<int> otraListaConst = [1, 2, 3]; print('¿Listas const idénticas? ${identical(listaConst, otraListaConst)}'); // true

// Listas final son siempre diferentes instancias final List<int> otraListaFinal = [1, 2, 3]; print('¿Listas final idénticas? ${identical(listaFinal, otraListaFinal)}'); // false

Casos de Uso Apropiados: Cada tipo de inmutabilidad tiene sus casos de uso ideales.

class Configuracion {

// Valores que nunca cambian - usar const static const String nombreApp = 'Mi App'; static const int versionMayor = 1; static const int versionMenor = 0;

// Valores calculados una vez al inicio - usar final final String versionCompleta; final DateTime fechaInicio; final String directorioTrabajo; Configuracion() : versionCompleta = '$versionMayor.$versionMenor', fechaInicio = DateTime.now(), directorioTrabajo = Directory.current.path;

// Método que usa tanto const como final void mostrarInfo() { print('Aplicación: $nombreApp'); print('Versión: $versionCompleta'); print('Iniciada: $fechaInicio'); print('Directorio: $directorioTrabajo'); } }

// Uso de la configuración final config = Configuracion(); config.mostrarInfo();

<a id="capitulo-10-variables-late"></a>
### Capítulo 10: Variables late

#### 10.1 Modificador late

El modificador late fue introducido en Dart 2.12 junto con null safety para manejar situaciones

donde una variable non-nullable no puede ser inicializada inmediatamente en su declaración, pero se garantiza que será inicializada antes de su primer uso. Este modificador proporciona flexibilidad manteniendo las garantías de null safety.

Propósito y Funcionamiento: late permite declarar variables non-nullable sin inicialización

inmediata, con la promesa de que serán inicializadas antes de ser accedidas. El compilador confía en esta promesa, pero si se viola, se produce un error en tiempo de ejecución.

// Variable late que se inicializa después late String configuracion; late List<int> datos;

void inicializar() {

configuracion = 'config-produccion.json'; datos = [1, 2, 3, 4, 5]; }

void usar() {

// Estas líneas funcionarán solo si inicializar() se llamó antes print('Configuración: $configuracion'); print('Datos: $datos'); }

// Uso correcto inicializar(); usar();

// Si intentáramos usar() sin inicializar(), obtendríamos un error en tiempo de ejecución

Late con Inicialización Perezosa: Una característica poderosa de late es la inicialización perezosa,

donde el valor se calcula solo cuando se accede por primera vez.

// Inicialización perezosa - se calcula solo cuando se necesita late String saludoComplejo = _generarSaludo(); late List<int> numerosPrimos = _calcularPrimos(100);

String _generarSaludo() { print('Generando saludo...'); return 'Hola, usuario ${DateTime.now().millisecond}'; }

List<int> _calcularPrimos(int limite) { print('Calculando números primos hasta $limite...'); List<int> primos = []; for (int i = 2; i <= limite; i++) { bool esPrimo = true; for (int j = 2; j * j <= i; j++) {

if (i % j == 0) { esPrimo = false;

break; } }

if (esPrimo) primos.add(i); }

return primos; }

// El cálculo solo ocurre cuando se accede por primera vez print('Programa iniciado'); print('Accediendo al saludo: $saludoComplejo'); // Aquí se genera print('Accediendo nuevamente: $saludoComplejo'); // No se regenera

print('Accediendo a primos: ${numerosPrimos.length}'); // Aquí se calculan

#### 10.2 Casos de uso de late

El modificador late es especialmente útil en varios escenarios específicos donde la inicialización

inmediata no es posible o deseable.

Inicialización en Constructores: late es útil cuando las variables de instancia dependen de

parámetros del constructor o de lógica compleja de inicialización.

class ServicioRed { late String baseUrl; late Map<String, String> headers; late Duration timeout; ServicioRed(String entorno) { _configurarPorEntorno(entorno); }

void _configurarPorEntorno(String entorno) {

switch (entorno) {

case 'desarrollo': baseUrl = 'http://localhost:3000'; timeout = Duration(seconds: 30);

break; case 'produccion': baseUrl = 'https://api.miapp.com'; timeout = Duration(seconds: 10);

break; default:

throw ArgumentError('Entorno no válido: $entorno'); } headers = {

'Content-Type': 'application/json', 'User-Agent': 'MiApp/1.0', 'X-Environment': entorno, }; }

void realizarPeticion() { print('Realizando petición a: $baseUrl'); print('Headers: $headers'); print('Timeout: $timeout'); } }

// Uso del servicio ServicioRed servicio = ServicioRed('desarrollo'); servicio.realizarPeticion();

Variables Globales y Singletons: late es ideal para variables globales que requieren inicialización

compleja o singletons perezosos.

// Singleton perezoso con late late BaseDatos _instanciaBaseDatos = BaseDatos._();

class BaseDatos {

static BaseDatos get instancia => _instanciaBaseDatos; BaseDatos._() { print('Inicializando conexión a base de datos...'); // Lógica de inicialización compleja }

void consultar(String sql) { print('Ejecutando: $sql'); } }

// Configuración global perezosa late Map<String, dynamic> configuracionGlobal = _cargarConfiguracion();

Map<String, dynamic> _cargarConfiguracion() { print('Cargando configuración desde archivo...'); // Simular carga de archivo return {

'tema': 'oscuro', 'idioma': 'español', 'notificaciones': true, }; }

// Uso de variables globales late void usarRecursos() {

// La base de datos se inicializa solo cuando se accede BaseDatos.instancia.consultar('SELECT * FROM usuarios');

// La configuración se carga solo cuando se necesita print('Tema actual: ${configuracionGlobal['tema']}'); }

usarRecursos();

Dependencias Circulares: late puede ayudar a resolver dependencias circulares entre objetos.

class Padre { late Hijo hijo; String nombre; Padre(this.nombre) { hijo = Hijo('Hijo de $nombre', this); }

void saludar() { print('Hola, soy $nombre'); hijo.responder(); } }

class Hijo { String nombre; Padre padre; Hijo(this.nombre, this.padre);

void responder() { print('Hola, soy $nombre, hijo de ${padre.nombre}'); }

}

// Uso de clases con dependencias circulares Padre padre = Padre('Juan'); padre.saludar();

#### 10.3 Consideraciones de rendimiento

El uso de late tiene implicaciones de rendimiento que deben considerarse, especialmente en

código que se ejecuta frecuentemente o en aplicaciones sensibles al rendimiento.

Overhead de Verificación: Las variables late requieren verificación en tiempo de ejecución para

determinar si han sido inicializadas, lo que introduce un pequeño overhead.

// Variable normal - acceso directo String variableNormal = 'valor';

// Variable late - requiere verificación late String variableLate = 'valor';

// En bucles intensivos, el overhead puede ser notable void procesamientoIntenso() { for (int i = 0; i < 1000000; i++) {

// Acceso a variable normal - más rápido String valor1 = variableNormal;

// Acceso a variable late - ligeramente más lento String valor2 = variableLate; } }

Inicialización Perezosa Costosa: La inicialización perezosa puede causar pausas inesperadas cuando se accede por primera vez a la variable.

// Inicialización costosa que se ejecuta en el primer acceso late List<String> datosGrandes = _cargarDatosGrandes();

List<String> _cargarDatosGrandes() { print('Cargando datos grandes...'); // Simular operación costosa List<String> datos = []; for (int i = 0; i < 100000; i++) { datos.add('Elemento $i'); }

return datos; }

void usarDatos() {

print('Antes de acceder a datos');

// Esta línea puede causar una pausa notable int cantidad = datosGrandes.length; print('Datos cargados: $cantidad elementos'); }

// Estrategia alternativa: pre-cargar en momento apropiado void precargarDatos() {

// Forzar inicialización en momento controlado var _ = datosGrandes; print('Datos precargados'); }

Mejores Prácticas de Rendimiento: Para optimizar el uso de late , considerar estas estrategias.

class GestorRecursos {

// Para recursos que se usan frecuentemente, considerar inicialización inmediata final String recursoFrecuente = 'valor';

// Para recursos costosos que pueden no usarse, usar late late String recursoRaro = _calcularRecursoRaro();

// Para recursos que se usan en bucles, considerar cache String? _cacheRecurso; String get recursoOptimizado {

return _cacheRecurso ??= _calcularRecursoRaro(); } String _calcularRecursoRaro() {

// Cálculo costoso return 'recurso calculado'; }

// Método para pre-inicializar recursos críticos void precalentarRecursos() {

// Forzar inicialización de recursos late críticos var _ = recursoRaro; } }

<a id="capitulo-11-alcance-y-visibilidad"></a>
### Capítulo 11: Alcance y visibilidad

#### 11.1 Alcance de variables

El alcance (scope) de una variable determina en qué partes del código la variable es accesible y puede ser utilizada. Dart utiliza alcance léxico, lo que significa que el alcance de una variable se

determina por dónde está declarada en el código fuente, no por dónde se llama.

Alcance Local: Las variables declaradas dentro de funciones, métodos o bloques tienen alcance local y solo son accesibles dentro de ese contexto específico.

void funcionEjemplo() {

// Variable local a la función String variableLocal = 'Solo visible en esta función'; int contador = 0; print(variableLocal); // Válido

// Bloque anidado if (contador == 0) {

// Variable local al bloque if String mensajeBloque = 'Solo visible en este bloque'; print(mensajeBloque); // Válido print(variableLocal); // Válido - puede acceder a variables del alcance superior }

// print(mensajeBloque); // Error - no accesible fuera del bloque if

// Bucle con variable local for (int i = 0; i < 3; i++) {

// 'i' solo existe dentro del bucle String mensajeBucle = 'Iteración $i'; print(mensajeBucle); }

// print(i); // Error - 'i' no existe fuera del bucle }

// print(variableLocal); // Error - no accesible fuera de la función

Alcance de Clase: Las variables declaradas a nivel de clase (variables de instancia y variables estáticas) tienen diferentes niveles de alcance.

class EjemploAlcance {

// Variable de instancia - accesible en toda la clase String variableInstancia = 'Variable de instancia';

// Variable estática - accesible sin crear instancia static String variableEstatica = 'Variable estática';

// Variable privada (comienza con _) String _variablePrivada = 'Variable privada';

void metodoInstancia() {

// Puede acceder a todas las variables de la clase

print(variableInstancia); print(variableEstatica); print(_variablePrivada);

// Variable local que oculta variable de instancia String variableInstancia = 'Variable local'; print(variableInstancia); // Imprime la variable local print(this.variableInstancia); // Accede a la variable de instancia }

static void metodoEstatico() {

// Solo puede acceder a variables estáticas print(variableEstatica); // Válido // print(variableInstancia); // Error - no puede acceder a variables de instancia // print(_variablePrivada); // Error - no puede acceder a variables de instancia } }

// Uso de variables de clase EjemploAlcance objeto = EjemploAlcance(); print(objeto.variableInstancia); // Acceso a variable de instancia print(EjemploAlcance.variableEstatica); // Acceso a variable estática // print(objeto._variablePrivada); // Error si está en otra biblioteca

Alcance Global: Las variables declaradas a nivel de biblioteca (fuera de cualquier clase o función) tienen alcance global dentro de esa biblioteca.

// Variables globales String configuracionGlobal = 'Configuración por defecto'; int contadorGlobal = 0;

void incrementarContador() { contadorGlobal++; // Acceso a variable global

print('Contador: $contadorGlobal'); }

void mostrarConfiguracion() { print('Configuración: $configuracionGlobal'); }

class UsuarioGlobales {

void usarGlobales() {

// Las clases pueden acceder a variables globales print('Accediendo a: $configuracionGlobal'); incrementarContador(); } }

#### 11.2 Variables de instancia VS variables de clase

La distinción entre variables de instancia y variables de clase (estáticas) es fundamental para entender cómo se organiza y comparte el estado en aplicaciones Dart.

Variables de Instancia: Cada instancia de una clase tiene su propia copia de las variables de instancia, permitiendo que diferentes objetos mantengan estados independientes.

class Persona {

// Variables de instancia String nombre; int edad; String email;

// Variable de instancia con inicialización DateTime fechaCreacion = DateTime.now();

// Variable de instancia late late String nombreCompleto; Persona(this.nombre, this.edad, this.email) { nombreCompleto = '$nombre (${edad} años)'; }

void mostrarInfo() { print('Nombre: $nombre'); print('Edad: $edad'); print('Email: $email'); print('Creado: $fechaCreacion'); print('Nombre completo: $nombreCompleto'); }

void cumplirAños() { edad++; // Modifica solo esta instancia nombreCompleto = '$nombre (${edad} años)'; // Actualizar nombre completo } }

// Cada instancia tiene su propio estado Persona persona1 = Persona('Ana', 25, 'ana@ejemplo.com'); Persona persona2 = Persona('Luis', 30, 'luis@ejemplo.com');

persona1.mostrarInfo(); persona2.mostrarInfo();

// Modificar una instancia no afecta a la otra persona1.cumplirAños(); print('\nDespués del cumpleaños de Ana:'); persona1.mostrarInfo(); persona2.mostrarInfo(); // Sin cambios

Variables de Clase (Estáticas): Las variables estáticas pertenecen a la clase en sí, no a instancias específicas, y son compartidas entre todas las instancias.

class Contador {

// Variable estática - compartida entre todas las instancias static int totalInstancias = 0; static int totalIncrementos = 0;

// Variable de instancia - única para cada objeto int valorInstancia = 0; String nombre; Contador(this.nombre) { totalInstancias++; // Incrementar contador global }

void incrementar() { valorInstancia++; // Incrementar valor de esta instancia totalIncrementos++; // Incrementar contador global }

void mostrarEstado() { print('Contador $nombre:'); print(' Valor instancia: $valorInstancia'); print(' Total instancias: $totalInstancias'); print(' Total incrementos: $totalIncrementos'); }

// Método estático - puede acceder solo a variables estáticas static void mostrarEstadisticasGlobales() { print('Estadísticas globales:'); print(' Total instancias creadas: $totalInstancias'); print(' Total incrementos realizados: $totalIncrementos'); } }

// Crear múltiples instancias Contador contador1 = Contador('Contador1'); Contador contador2 = Contador('Contador2');

// Cada instancia mantiene su propio valor contador1.incrementar(); contador1.incrementar(); contador2.incrementar();

contador1.mostrarEstado(); contador2.mostrarEstado();

// Acceder a información estática Contador.mostrarEstadisticasGlobales();

#### 11.3 Visibilidad pública VS privada

Dart utiliza un sistema de visibilidad basado en convenciones de nomenclatura para controlar el acceso a variables y métodos desde fuera de la biblioteca donde se definen.

Visibilidad Pública: Por defecto, todas las variables y métodos son públicos y accesibles desde cualquier parte del código que importe la biblioteca.

// archivo: persona.dart class Persona {

// Variables públicas - accesibles desde cualquier lugar String nombre; int edad; String email; Persona(this.nombre, this.edad, this.email);

// Método público void saludar() { print('Hola, soy $nombre'); }

// Getter público String get descripcion => '$nombre, $edad años';

// Setter público set nuevaEdad(int edad) {

if (edad >= 0) {

this.edad = edad; } } }

// Variable global pública String configuracionPublica = 'Configuración accesible';

// Función pública void funcionPublica() { print('Función accesible desde otras bibliotecas'); }

Visibilidad Privada: Los identificadores que comienzan con guión bajo (_) son privados a la biblioteca donde se definen.

// archivo: servicio_interno.dart class ServicioInterno {

// Variables privadas - solo accesibles dentro de esta biblioteca String _token; int _intentosConexion = 0;

// Variable pública que expone información controlada String get estado => _intentosConexion > 3 ? 'Error' : 'OK'; ServicioInterno(this._token);

// Método privado void _validarToken() {

if (_token.isEmpty) {

throw ArgumentError('Token no puede estar vacío'); } }

// Método público que usa métodos privados bool conectar() { _validarToken(); _intentosConexion++;

// Lógica de conexión bool exito = _token.length > 5; // Simulación simple

if (exito) { _intentosConexion = 0; // Resetear en caso de éxito }

return exito; }

// Método privado para limpieza interna void _limpiarRecursos() { _intentosConexion = 0; print('Recursos limpiados'); }

// Método público que expone funcionalidad controlada void reiniciar() { _limpiarRecursos(); print('Servicio reiniciado'); } }

// Variables globales privadas String _configuracionInterna = 'Solo para uso interno'; int _contadorInterno = 0;

// Función privada void _funcionInterna() { _contadorInterno++; print('Función interna ejecutada $_contadorInterno veces'); }

// Función pública que usa recursos privados

void ejecutarOperacion() { _funcionInterna(); print('Operación completada'); }

Uso desde Otra Biblioteca: Cuando se importa una biblioteca, solo los elementos públicos son accesibles.

// archivo: main.dart import 'persona.dart'; import 'servicio_interno.dart';

void main() {

// Acceso a elementos públicos Persona persona = Persona('Ana', 25, 'ana@ejemplo.com'); persona.saludar(); // Método público accesible

print(persona.nombre); // Variable pública accesible ServicioInterno servicio = ServicioInterno('mi-token-secreto'); print('Estado del servicio: ${servicio.estado}'); // Getter público bool conectado = servicio.conectar(); // Método público print('¿Conectado? $conectado');

// Acceso a variables y funciones globales públicas print(configuracionPublica); funcionPublica();

// Estos accesos causarían errores de compilación: // print(servicio._token); // Error: variable privada // servicio._validarToken(); // Error: método privado // print(_configuracionInterna); // Error: variable global privada // _funcionInterna(); // Error: función privada }

El sistema de alcance y visibilidad de Dart proporciona herramientas poderosas para organizar código de manera que sea tanto flexible como seguro. El alcance léxico asegura que las variables sean accesibles donde se necesitan, mientras que el sistema de visibilidad permite crear APIs limpias que ocultan detalles de implementación internos. Estas características son fundamentales para escribir código mantenible y reutilizable en aplicaciones Dart de cualquier tamaño.

<a id="parte-iii-ejemplos-practicos-y-casos-de-uso"></a>
## Parte III: Ejemplos prácticos y casos de uso

<a id="capitulo-12-patrones-de-uso-comun"></a>
### Capítulo 12: Patrones de uso común

#### 12.1 Gestión de estado en aplicaciones

La gestión efectiva del estado es crucial en cualquier aplicación, y las variables en Dart proporcionan las herramientas fundamentales para implementar patrones de estado robustos y mantenibles. Este capítulo explora patrones comunes para organizar y manipular el estado de aplicaciones.

Patrón Singleton para Estado Global: El patrón Singleton es útil para mantener estado global que debe ser accesible desde múltiples partes de la aplicación.

class EstadoAplicacion {

// Instancia única del singleton static final EstadoAplicacion _instancia = EstadoAplicacion._interno();

// Constructor privado EstadoAplicacion._interno();

// Factory constructor que retorna la instancia única factory EstadoAplicacion() => _instancia;

// Estado de la aplicación String _temaActual = 'claro'; String _idiomaActual = 'español'; bool _notificacionesHabilitadas = true; Map<String, dynamic> _configuracionUsuario = {};

// Getters para acceso controlado String get tema => _temaActual; String get idioma => _idiomaActual; bool get notificacionesHabilitadas => _notificacionesHabilitadas; Map<String, dynamic> get configuracionUsuario => Map.unmodifiable(_configuracionUsuario);

// Métodos para modificar estado void cambiarTema(String nuevoTema) {

if (['claro', 'oscuro', 'auto'].contains(nuevoTema)) { _temaActual = nuevoTema; _notificarCambio('tema', nuevoTema); } }

void cambiarIdioma(String nuevoIdioma) {

if (['español', 'inglés', 'francés'].contains(nuevoIdioma)) { _idiomaActual = nuevoIdioma; _notificarCambio('idioma', nuevoIdioma); } }

void toggleNotificaciones() { _notificacionesHabilitadas = !_notificacionesHabilitadas; _notificarCambio('notificaciones', _notificacionesHabilitadas); }

void actualizarConfiguracion(String clave, dynamic valor) { _configuracionUsuario[clave] = valor; _notificarCambio('configuracion', {clave: valor}); }

// Sistema simple de notificaciones final List<Function(String, dynamic)> _observadores = [];

void agregarObservador(Function(String, dynamic) callback) { _observadores.add(callback); }

void removerObservador(Function(String, dynamic) callback) { _observadores.remove(callback); }

void _notificarCambio(String propiedad, dynamic valor) {

for (var observador in _observadores) { observador(propiedad, valor); } }

// Método para resetear estado void resetear() { _temaActual = 'claro'; _idiomaActual = 'español'; _notificacionesHabilitadas = true; _configuracionUsuario.clear(); _notificarCambio('reset', null); } }

// Uso del singleton de estado void ejemploSingleton() {

// Obtener instancia del estado final estado = EstadoAplicacion();

// Agregar observador para cambios estado.agregarObservador((propiedad, valor) { print('Cambio detectado - $propiedad: $valor'); });

// Modificar estado estado.cambiarTema('oscuro'); estado.cambiarIdioma('inglés'); estado.toggleNotificaciones(); estado.actualizarConfiguracion('fontSize', 16);

// Verificar que es la misma instancia final otroEstado = EstadoAplicacion(); print('¿Misma instancia? ${identical(estado, otroEstado)}'); // true }

Patrón Observer para Reactividad: El patrón Observer permite que múltiples componentes reaccionen a cambios de estado de manera desacoplada.

// Clase base para objetos observables abstract class Observable<T> {

final List<Observer<T>> _observadores = [];

void agregarObservador(Observer<T> observador) { _observadores.add(observador); }

void removerObservador(Observer<T> observador) { _observadores.remove(observador); }

void notificarObservadores(T evento) {

for (var observador in _observadores) { observador.actualizar(evento); } } }

// Interfaz para observadores abstract class Observer<T> {

void actualizar(T evento); }

// Modelo de datos observable class ModeloUsuario extends Observable<String> { String _nombre = ''; String _email = ''; int _edad = 0;

// Getters String get nombre => _nombre; String get email => _email; int get edad => _edad;

// Setters que notifican cambios set nombre(String valor) {

if (_nombre != valor) { _nombre = valor; notificarObservadores('nombre'); } }

set email(String valor) {

if (_email != valor) { _email = valor;

notificarObservadores('email'); } }

set edad(int valor) {

if (_edad != valor) { _edad = valor; notificarObservadores('edad'); } }

// Método para actualizar múltiples propiedades void actualizarDatos({String? nombre, String? email, int? edad}) { bool hubocambios = false;

if (nombre != null && _nombre != nombre) { _nombre = nombre; huboChangios = true; }

if (email != null && _email != email) { _email = email; huboChangios = true; }

if (edad != null && _edad != edad) { _edad = edad; huboChangios = true; }

if (huboChangios) { notificarObservadores('multiple'); } } }

// Observadores específicos class ValidadorEmail implements Observer<String> {

@override void actualizar(String propiedad) {

if (propiedad == 'email' || propiedad == 'multiple') {

// Lógica de validación print('Validando email...'); } } }

class ActualizadorUI implements Observer<String> {

@override void actualizar(String propiedad) { print('Actualizando UI para propiedad: $propiedad'); }

}

class GuardadorDatos implements Observer<String> {

@override void actualizar(String propiedad) { print('Guardando cambios en base de datos...'); } }

// Uso del patrón Observer void ejemploObserver() {

final usuario = ModeloUsuario();

// Crear observadores final validador = ValidadorEmail(); final actualizadorUI = ActualizadorUI(); final guardador = GuardadorDatos();

// Registrar observadores usuario.agregarObservador(validador); usuario.agregarObservador(actualizadorUI); usuario.agregarObservador(guardador);

// Realizar cambios - todos los observadores serán notificados usuario.nombre = 'Ana García'; usuario.email = 'ana@ejemplo.com'; usuario.edad = 25;

// Actualización múltiple usuario.actualizarDatos( nombre: 'Ana García López', edad: 26 ); }

#### 12.2 Validación de datos

La validación de datos es esencial para mantener la integridad y seguridad de las aplicaciones. Este patrón muestra cómo usar variables y tipos de Dart para implementar validación robusta.

Sistema de Validación Flexible: Un sistema que permite definir reglas de validación reutilizables y componibles.

// Resultado de validación class ResultadoValidacion {

final bool esValido; final List<String> errores;

const ResultadoValidacion.valido() : esValido = true, errores = const [];

const ResultadoValidacion.invalido(this.errores) : esValido = false; ResultadoValidacion combinar(ResultadoValidacion otro) {

if (esValido && otro.esValido) {

return const ResultadoValidacion.valido(); } List<String> todosErrores = [...errores, ...otro.errores]; return ResultadoValidacion.invalido(todosErrores); }

@override String toString() {

if (esValido) return 'Válido'; return 'Inválido: ${errores.join(', ')}'; } }

// Tipo de función para validadores typedef Validador<T> = ResultadoValidacion Function(T valor);

// Validadores comunes class Validadores {

// Validador para strings no vacíos static Validador<String> requerido(String mensaje) {

return (String valor) {

if (valor.trim().isEmpty) {

return ResultadoValidacion.invalido([mensaje]); }

return const ResultadoValidacion.valido(); }; }

// Validador de longitud mínima static Validador<String> longitudMinima(int minimo, String mensaje) {

return (String valor) {

if (valor.length < minimo) {

return ResultadoValidacion.invalido([mensaje]); }

return const ResultadoValidacion.valido(); }; }

// Validador de email static Validador<String> email(String mensaje) {

return (String valor) {

final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+$'); if (!regex.hasMatch(valor)) {

return ResultadoValidacion.invalido([mensaje]); }

return const ResultadoValidacion.valido(); };

}

// Validador de rango numérico static Validador<int> rango(int min, int max, String mensaje) {

return (int valor) {

if (valor < min || valor > max) {

return ResultadoValidacion.invalido([mensaje]); }

return const ResultadoValidacion.valido(); }; }

// Validador personalizado con función static Validador<T> personalizado<T>( bool Function(T) condición, String mensaje ) {

return (T valor) {

if (!condición(valor)) {

return ResultadoValidacion.invalido([mensaje]); }

return const ResultadoValidacion.valido(); }; } }

// Campo validable class CampoValidable<T> { T _valor;

final List<Validador<T>> _validadores = []; ResultadoValidacion _ultimaValidacion = const ResultadoValidacion.valido(); CampoValidable(this._valor);

// Getter para el valor T get valor => _valor;

// Getter para el estado de validación bool get esValido => _ultimaValidacion.esValido; List<String> get errores => _ultimaValidacion.errores;

// Agregar validador void agregarValidador(Validador<T> validador) { _validadores.add(validador); }

// Establecer valor y validar void establecerValor(T nuevoValor) { _valor = nuevoValor; validar(); }

// Validar valor actual ResultadoValidacion validar() { ResultadoValidacion resultado = const ResultadoValidacion.valido();

for (var validador in _validadores) { resultado = resultado.combinar(validador(_valor)); } _ultimaValidacion = resultado;

return resultado; } }

// Formulario con múltiples campos class FormularioUsuario { late final CampoValidable<String> nombre; late final CampoValidable<String> email; late final CampoValidable<String> contraseña; late final CampoValidable<int> edad; FormularioUsuario() { _inicializarCampos(); }

void _inicializarCampos() {

// Campo nombre nombre = CampoValidable<String>(''); nombre.agregarValidador(Validadores.requerido('El nombre es requerido')); nombre.agregarValidador(Validadores.longitudMinima(2, 'El nombre debe tener al menos 2 c

// Campo email email = CampoValidable<String>(''); email.agregarValidador(Validadores.requerido('El email es requerido')); email.agregarValidador(Validadores.email('Formato de email inválido'));

// Campo contraseña contraseña = CampoValidable<String>(''); contraseña.agregarValidador(Validadores.requerido('La contraseña es requerida')); contraseña.agregarValidador(Validadores.longitudMinima(8, 'La contraseña debe tener al m contraseña.agregarValidador(Validadores.personalizado<String>( (valor) => RegExp(r'[A-Z]').hasMatch(valor),

'La contraseña debe contener al menos una mayúscula' )); contraseña.agregarValidador(Validadores.personalizado<String>( (valor) => RegExp(r'[0-9]').hasMatch(valor),

'La contraseña debe contener al menos un número' ));

// Campo edad edad = CampoValidable<int>(0); edad.agregarValidador(Validadores.rango(18, 120, 'La edad debe estar entre 18 y 120 años }

// Validar todo el formulario bool validarFormulario() { bool nombreValido = nombre.validar().esValido; bool emailValido = email.validar().esValido; bool contraseñaValida = contraseña.validar().esValido; bool edadValida = edad.validar().esValido;

return nombreValido && emailValido && contraseñaValida && edadValida; }

// Obtener todos los errores List<String> obtenerErrores() { List<String> todosErrores = []; todosErrores.addAll(nombre.errores); todosErrores.addAll(email.errores); todosErrores.addAll(contraseña.errores); todosErrores.addAll(edad.errores);

return todosErrores; }

// Mostrar estado del formulario void mostrarEstado() { print('Estado del formulario:'); print(' Nombre: ${nombre.esValido ? "✓" : "✗"} "${nombre.valor}"'); if (!nombre.esValido) print(' Errores: ${nombre.errores}'); print(' Email: ${email.esValido ? "✓" : "✗"} "${email.valor}"'); if (!email.esValido) print(' Errores: ${email.errores}'); print(' Contraseña: ${contraseña.esValido ? "✓" : "✗"} [oculta]'); if (!contraseña.esValido) print(' Errores: ${contraseña.errores}'); print(' Edad: ${edad.esValido ? "✓" : "✗"} ${edad.valor}'); if (!edad.esValido) print(' Errores: ${edad.errores}'); print(' Formulario válido: ${validarFormulario()}'); } }

// Uso del sistema de validación void ejemploValidacion() {

final formulario = FormularioUsuario(); print('=== Formulario inicial ==='); formulario.mostrarEstado(); print('\n=== Llenando formulario con datos inválidos ==='); formulario.nombre.establecerValor('A'); // Muy corto formulario.email.establecerValor('email-invalido'); // Formato incorrecto formulario.contraseña.establecerValor('123'); // Muy corta, sin mayúscula formulario.edad.establecerValor(15); // Menor de edad

formulario.mostrarEstado(); print('\n=== Corrigiendo datos ==='); formulario.nombre.establecerValor('Ana García'); formulario.email.establecerValor('ana@ejemplo.com'); formulario.contraseña.establecerValor('MiContraseña123'); formulario.edad.establecerValor(25); formulario.mostrarEstado(); }

#### 12.3 Configuración de aplicaciones

La gestión de configuración es crucial para aplicaciones que deben adaptarse a diferentes entornos y preferencias de usuario. Este patrón muestra cómo estructurar y manejar configuraciones de manera flexible.

Sistema de Configuración Jerárquica: Un sistema que permite configuraciones por defecto, por entorno y por usuario con precedencia clara.

// Enumeración para entornos enum Entorno { desarrollo, pruebas, produccion }

// Clase base para configuraciones abstract class ConfiguracionBase { Map<String, dynamic> toMap(); void fromMap(Map<String, dynamic> mapa); }

// Configuración de base de datos class ConfiguracionBaseDatos extends ConfiguracionBase { String host = 'localhost'; int puerto = 5432; String nombreBaseDatos = 'miapp'; String usuario = 'usuario'; String contraseña = ''; int maxConexiones = 10; Duration timeout = const Duration(seconds: 30);

@override Map<String, dynamic> toMap() {

return {

'host': host, 'puerto': puerto, 'nombreBaseDatos': nombreBaseDatos, 'usuario': usuario, 'contraseña': contraseña, 'maxConexiones': maxConexiones,

'timeout': timeout.inSeconds, }; }

@override void fromMap(Map<String, dynamic> mapa) { host = mapa['host'] ?? host; puerto = mapa['puerto'] ?? puerto; nombreBaseDatos = mapa['nombreBaseDatos'] ?? nombreBaseDatos; usuario = mapa['usuario'] ?? usuario; contraseña = mapa['contraseña'] ?? contraseña; maxConexiones = mapa['maxConexiones'] ?? maxConexiones; timeout = Duration(seconds: mapa['timeout'] ?? timeout.inSeconds); } String get cadenaConexion => 'postgresql://$usuario:$contraseña@$host:$puerto/$nombreBaseD }

// Configuración de API class ConfiguracionAPI extends ConfiguracionBase { String baseUrl = 'http://localhost:3000'; String version = 'v1'; Duration timeout = const Duration(seconds: 10); int reintentos = 3; Map<String, String> headers = {}; bool habilitarLogs = false;

@override Map<String, dynamic> toMap() {

return {

'baseUrl': baseUrl, 'versión': versión, 'timeout': timeout.inSeconds, 'reintentos': reintentos, 'headers': headers, 'habilitarLogs': habilitarLogs, }; }

@override void fromMap(Map<String, dynamic> mapa) { baseUrl = mapa['baseUrl'] ?? baseUrl; versión = mapa['versión'] ?? versión; timeout = Duration(seconds: mapa['timeout'] ?? timeout.inSeconds); reintentos = mapa['reintentos'] ?? reintentos; headers = Map<String, String>.from(mapa['headers'] ?? headers); habilitarLogs = mapa['habilitarLogs'] ?? habilitarLogs; } String get urlCompleta => '$baseUrl/$versión'; }

// Configuración de aplicación class ConfiguracionApp extends ConfiguracionBase { String nombre = 'Mi Aplicación'; String versión = '1.0.0'; String idioma = 'español'; String tema = 'claro'; bool notificacionesHabilitadas = true; int nivelLog = 2; // 0=error, 1=warning, 2=info, 3=debug

@override Map<String, dynamic> toMap() {

return {

'nombre': nombre, 'versión': versión, 'idioma': idioma, 'tema': tema, 'notificacionesHabilitadas': notificacionesHabilitadas, 'nivelLog': nivelLog, }; }

@override void fromMap(Map<String, dynamic> mapa) { nombre = mapa['nombre'] ?? nombre; versión = mapa['versión'] ?? versión; idioma = mapa['idioma'] ?? idioma; tema = mapa['tema'] ?? tema; notificacionesHabilitadas = mapa['notificacionesHabilitadas'] ?? notificacionesHabilitad nivelLog = mapa['nivelLog'] ?? nivelLog; } }

// Gestor principal de configuración class GestorConfiguracion {

static final GestorConfiguracion _instancia = GestorConfiguracion._interno(); factory GestorConfiguracion() => _instancia; GestorConfiguracion._interno(); Entorno _entornoActual = Entorno.desarrollo;

// Configuraciones por entorno final Map<Entorno, Map<String, ConfiguracionBase>> _configuracionesPorEntorno = { Entorno.desarrollo: {}, Entorno.pruebas: {}, Entorno.produccion: {}, };

// Configuraciones por defecto final Map<String, ConfiguracionBase> _configuracionesDefault = {};

// Configuraciones de usuario (sobrescriben todo) final Map<String, ConfiguracionBase> _configuracionesUsuario = {};

Entorno get entornoActual => _entornoActual;

void establecerEntorno(Entorno entorno) { _entornoActual = entorno; print('Entorno cambiado a: ${entorno.name}'); }

// Registrar configuración por defecto void registrarDefault<T extends ConfiguracionBase>(String clave, T configuracion) { _configuracionesDefault[clave] = configuracion; }

// Registrar configuración por entorno void registrarPorEntorno<T extends ConfiguracionBase>( Entorno entorno, String clave, T configuracion ) { _configuracionesPorEntorno[entorno]![clave] = configuracion; }

// Establecer configuración de usuario void establecerConfiguracionUsuario<T extends ConfiguracionBase>( String clave, T configuracion ) { _configuracionesUsuario[clave] = configuracion; }

// Obtener configuración con precedencia T obtener<T extends ConfiguracionBase>(String clave) { ConfiguracionBase? configuracion;

// 1. Buscar en configuraciones de usuario (máxima precedencia) configuracion = _configuracionesUsuario[clave];

if (configuracion != null) {

return configuracion as T; }

// 2. Buscar en configuraciones del entorno actual configuracion = _configuracionesPorEntorno[_entornoActual]![clave];

if (configuracion != null) {

return configuracion as T; }

// 3. Buscar en configuraciones por defecto configuracion = _configuracionesDefault[clave];

if (configuracion != null) {

return configuracion as T; }

throw ArgumentError('Configuración no encontrada: $clave'); }

// Cargar configuraciones desde mapa (ej: JSON) void cargarDesdeMap(Map<String, dynamic> datos) {

// Cargar configuraciones por entorno if (datos.containsKey('entornos')) { Map<String, dynamic> entornos = datos['entornos'];

for (String nombreEntorno in entornos.keys) { Entorno? entorno = Entorno.values.firstWhere( (e) => e.name == nombreEntorno, orElse: () => throw ArgumentError('Entorno desconocido: $nombreEntorno') ); Map<String, dynamic> configEntorno = entornos[nombreEntorno]; _cargarConfiguracionesEnMapa(_configuracionesPorEntorno[entorno]!, configEntorno); } }

// Cargar configuraciones por defecto if (datos.containsKey('default')) { _cargarConfiguracionesEnMapa(_configuracionesDefault, datos['default']); }

// Cargar configuraciones de usuario if (datos.containsKey('usuario')) { _cargarConfiguracionesEnMapa(_configuracionesUsuario, datos['usuario']); } }

void _cargarConfiguracionesEnMapa( Map<String, ConfiguracionBase> destino, Map<String, dynamic> origen ) {

for (String clave in origen.keys) {

if (destino.containsKey(clave)) { destino[clave]!.fromMap(origen[clave]); } } }

// Exportar configuraciones actuales Map<String, dynamic> exportar() {

return {

'entorno': _entornoActual.name, 'configuraciones': {

for (String clave in _configuracionesDefault.keys) clave: obtener(clave).toMap() } }; }

// Mostrar configuración actual void mostrarConfiguracion() { print('=== Configuración Actual ==='); print('Entorno: ${_entornoActual.name}');

for (String clave in _configuracionesDefault.keys) { print('\n$clave:'); var config = obtener(clave); var mapa = config.toMap(); for (String prop in mapa.keys) { print(' $prop: ${mapa[prop]}'); } } } }

// Uso del sistema de configuración void ejemploConfiguracion() {

final gestor = GestorConfiguracion();

// Registrar configuraciones por defecto gestor.registrarDefault('baseDatos', ConfiguracionBaseDatos()); gestor.registrarDefault('api', ConfiguracionAPI()); gestor.registrarDefault('app', ConfiguracionApp());

// Configurar para desarrollo var dbDev = ConfiguracionBaseDatos(); dbDev.host = 'localhost'; dbDev.nombreBaseDatos = 'miapp_dev'; dbDev.contraseña = 'dev123'; gestor.registrarPorEntorno(Entorno.desarrollo, 'baseDatos', dbDev);

var apiDev = ConfiguracionAPI(); apiDev.baseUrl = 'http://localhost:3000'; apiDev.habilitarLogs = true; gestor.registrarPorEntorno(Entorno.desarrollo, 'api', apiDev);

// Configurar para producción var dbProd = ConfiguracionBaseDatos(); dbProd.host = 'prod-db.miapp.com'; dbProd.nombreBaseDatos = 'miapp_prod'; dbProd.contraseña = 'prod-secret-password'; dbProd.maxConexiones = 50; gestor.registrarPorEntorno(Entorno.produccion, 'baseDatos', dbProd);

var apiProd = ConfiguracionAPI(); apiProd.baseUrl = 'https://api.miapp.com'; apiProd.timeout = const Duration(seconds: 5); gestor.registrarPorEntorno(Entorno.produccion, 'api', apiProd);

// Mostrar configuración en desarrollo

gestor.establecerEntorno(Entorno.desarrollo); print('=== ENTORNO DESARROLLO ==='); gestor.mostrarConfiguracion();

// Cambiar a producción gestor.establecerEntorno(Entorno.produccion); print('\n=== ENTORNO PRODUCCIÓN ==='); gestor.mostrarConfiguracion();

// Configuración de usuario que sobrescribe todo var appUsuario = ConfiguracionApp(); appUsuario.tema = 'oscuro'; appUsuario.idioma = 'inglés'; gestor.establecerConfiguracionUsuario('app', appUsuario); print('\n=== CON CONFIGURACIÓN DE USUARIO ==='); final configApp = gestor.obtener<ConfiguracionApp>('app'); print('Tema: ${configApp.tema}'); // oscuro (de usuario) print('Idioma: ${configApp.idioma}'); // inglés (de usuario) print('Notificaciones: ${configApp.notificacionesHabilitadas}'); // true (por defecto) }

Los patrones presentados en este capítulo proporcionan fundamentos sólidos para estructurar aplicaciones Dart robustas y mantenibles. La gestión efectiva del estado, la validación de datos y la configuración flexible son pilares fundamentales que permiten crear aplicaciones que pueden crecer y adaptarse a diferentes necesidades y entornos. En el siguiente capítulo, exploraremos cómo estos patrones se integran específicamente con Flutter para el desarrollo de aplicaciones móviles.

<a id="capitulo-13-integracion-con-flutter"></a>
### Capítulo 13: Integración con Flutter

#### 13.1 Variables en widgets de Flutter

Flutter, el framework de UI de Google, hace uso extensivo de las variables de Dart para gestionar el estado de la interfaz de usuario y la lógica de la aplicación. La comprensión profunda de cómo las variables interactúan con el ciclo de vida de los widgets es fundamental para desarrollar aplicaciones Flutter eficientes y mantenibles.

Variables en StatelessWidget: Los widgets sin estado utilizan variables inmutables para representar datos que no cambian durante la vida del widget.

import 'package:flutter/material.dart';

class TarjetaUsuario extends StatelessWidget {

// Variables finales - inmutables después de la construcción final String nombre; final String email;

final String? avatarUrl; final VoidCallback? onTap;

// Variables con valores por defecto final Color colorFondo; final double elevation;

const TarjetaUsuario({ Key? key, required this.nombre, required this.email,

this.avatarUrl, this.onTap, this.colorFondo = Colors.white, this.elevation = 2.0, }) : super(key: key);

@override Widget build(BuildContext context) {

// Variables locales para cálculos en build final bool tieneAvatar = avatarUrl != null && avatarUrl!.isNotEmpty; final ThemeData tema = Theme.of(context); final TextStyle estiloNombre = tema.textTheme.titleMedium ?? const TextStyle(); final TextStyle estiloEmail = tema.textTheme.bodyMedium?.copyWith( color: Colors.grey[600] ) ?? const TextStyle();

return Card( color: colorFondo, elevation: elevation, child: InkWell( onTap: onTap, child: Padding( padding: const EdgeInsets.all(16.0), child: Row( children: [

// Avatar condicional if (tieneAvatar) CircleAvatar( backgroundImage: NetworkImage(avatarUrl!), radius: 24, )

else CircleAvatar( backgroundColor: tema.primaryColor, radius: 24, child: Text( nombre.isNotEmpty ? nombre[0].toUpperCase() : '?', style: const TextStyle(color: Colors.white, fontSize: 18), ), ),

const SizedBox(width: 16),

// Información del usuario Expanded( child: Column( crossAxisAlignment: CrossAxisAlignment.start, children: [ Text(nombre, style: estiloNombre),

const SizedBox(height: 4), Text(email, style: estiloEmail), ], ), ),

// Icono de acción si hay callback if (onTap != null) Icon(Icons.arrow_forward_ios, color: Colors.grey[400]), ], ), ), ), ); } }

// Widget que usa TarjetaUsuario class ListaUsuarios extends StatelessWidget {

final List<Map<String, String>> usuarios = [ {'nombre': 'Ana García', 'email': 'ana@ejemplo.com'}, {'nombre': 'Luis Martín', 'email': 'luis@ejemplo.com', 'avatar': 'https://ejemplo.com/av {'nombre': 'Carmen López', 'email': 'carmen@ejemplo.com'}, ]; ListaUsuarios({Key? key}) : super(key: key);

@override Widget build(BuildContext context) {

return ListView.builder( itemCount: usuarios.length, itemBuilder: (context, index) {

final usuario = usuarios[index]; return TarjetaUsuario( nombre: usuario['nombre']!, email: usuario['email']!, avatarUrl: usuario['avatar'], onTap: () => _mostrarDetalleUsuario(context, usuario), ); }, ); }

void _mostrarDetalleUsuario(BuildContext context, Map<String, String> usuario) {

showDialog( context: context, builder: (context) => AlertDialog( title: Text(usuario['nombre']!), content: Text('Email: ${usuario['email']!}'), actions: [ TextButton( onPressed: () => Navigator.of(context).pop(), child: const Text('Cerrar'), ), ], ), ); } }

Variables en StatefulWidget: Los widgets con estado utilizan variables mutables que pueden cambiar durante el ciclo de vida del widget, provocando reconstrucciones de la UI.

class ContadorAvanzado extends StatefulWidget {

// Variables inmutables del widget final int valorInicial; final int incremento; final int? valorMaximo; final ValueChanged<int>? onCambio;

const ContadorAvanzado({ Key? key,

this.valorInicial = 0, this.incremento = 1, this.valorMaximo, this.onCambio, }) : super(key: key); @override State<ContadorAvanzado> createState() => _ContadorAvanzadoState(); }

class _ContadorAvanzadoState extends State<ContadorAvanzado>

with TickerProviderStateMixin {

// Variables de estado mutables late int _contador; bool _animandoIncremento = false; bool _animandoDecremento = false;

// Controladores de animación late AnimationController _controladorAnimacion; late Animation<double> _animacionEscala; late Animation<Color?> _animacionColor;

// Variables para historial final List<int> _historial = []; static const int _maxHistorial = 10; @override

void initState() {

super.initState();

// Inicializar variables de estado _contador = widget.valorInicial; _historial.add(_contador);

// Configurar animaciones _controladorAnimacion = AnimationController( duration: const Duration(milliseconds: 200), vsync: this, ); _animacionEscala = Tween<double>( begin: 1.0, end: 1.2, ).animate(CurvedAnimation( parent: _controladorAnimacion, curve: Curves.elasticOut, )); _animacionColor = ColorTween( begin: Colors.blue, end: Colors.green, ).animate(_controladorAnimacion); } @override

void dispose() { _controladorAnimacion.dispose();

super.dispose(); }

// Métodos para modificar estado void _incrementar() { setState(() {

final nuevoValor = _contador + widget.incremento;

// Verificar límite máximo if (widget.valorMaximo == null || nuevoValor <= widget.valorMaximo!) { _contador = nuevoValor; _agregarAlHistorial(_contador); _animandoIncremento = true;

// Notificar cambio widget.onCambio?.call(_contador);

// Animar _controladorAnimacion.forward().then((_) { _controladorAnimacion.reverse().then((_) {

if (mounted) { setState(() { _animandoIncremento = false; }); } }); }); } }); } void _decrementar() { setState(() {

final nuevoValor = _contador - widget.incremento;

// No permitir valores negativos if (nuevoValor >= 0) { _contador = nuevoValor; _agregarAlHistorial(_contador); _animandoDecremento = true; widget.onCambio?.call(_contador); _controladorAnimacion.forward().then((_) { _controladorAnimacion.reverse().then((_) {

if (mounted) { setState(() { _animandoDecremento = false; }); } }); }); } }); } void _reiniciar() { setState(() { _contador = widget.valorInicial; _historial.clear(); _historial.add(_contador); widget.onCambio?.call(_contador); }); } void _agregarAlHistorial(int valor) { _historial.add(valor);

if (_historial.length > _maxHistorial) {

_historial.removeAt(0); } }

// Getters computados bool get puedeIncrementar => widget.valorMaximo == null || _contador < widget.valorMaximo!; bool get puedeDecrementar => _contador > 0; String get estadoContador {

if (_contador == 0) return 'Inicial'; if (widget.valorMaximo != null && _contador == widget.valorMaximo) return 'Máximo'; return 'Normal'; } @override Widget build(BuildContext context) {

return Card( margin: const EdgeInsets.all(16), child: Padding( padding: const EdgeInsets.all(16), child: Column( mainAxisSize: MainAxisSize.min, children: [

// Título con estado Text(

'Contador Avanzado', style: Theme.of(context).textTheme.headlineSmall, ), Text(

'Estado: $estadoContador', style: Theme.of(context).textTheme.bodySmall, ),

const SizedBox(height: 20),

// Valor del contador con animación AnimatedBuilder( animation: _controladorAnimacion, builder: (context, child) {

return Transform.scale( scale: _animacionEscala.value, child: Container( padding: const EdgeInsets.all(20), decoration: BoxDecoration( color: _animacionColor.value ?? Colors.blue, borderRadius: BorderRadius.circular(50), ), child: Text(

'$_contador', style: const TextStyle(

fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white, ), ), ), ); }, ),

const SizedBox(height: 20),

// Botones de control Row( mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [ ElevatedButton( onPressed: puedeDecrementar ? _decrementar : null, child: const Icon(Icons.remove), ), ElevatedButton( onPressed: _reiniciar, child: const Icon(Icons.refresh), ), ElevatedButton( onPressed: puedeIncrementar ? _incrementar : null, child: const Icon(Icons.add), ), ], ),

const SizedBox(height: 16),

// Historial if (_historial.length > 1) ...[

const Divider(), Text(

'Historial:', style: Theme.of(context).textTheme.titleSmall, ),

const SizedBox(height: 8), Wrap( spacing: 8, children: _historial.map((valor) => Chip( label: Text('$valor'), backgroundColor: valor == _contador ? Theme.of(context).primaryColor.withOpacity(0.2) : null, )).toList(), ), ], ],

), ), ); } }

#### 13.2 Gestión de estado con variables

La gestión de estado es uno de los aspectos más importantes en el desarrollo de aplicaciones Flutter. Las variables juegan un papel central en diferentes patrones de gestión de estado, desde el estado local simple hasta soluciones complejas como Provider, Bloc, o Riverpod.

Estado Local con setState: Para estado simple que solo afecta a un widget específico.

class FormularioContacto extends StatefulWidget { final Function(Map<String, String>) onEnviar; const FormularioContacto({Key? key, required this.onEnviar}) : super(key: key); @override State<FormularioContacto> createState() => _FormularioContactoState(); }

class _FormularioContactoState extends State<FormularioContacto> {

// Controladores para campos de texto final TextEditingController _controladorNombre = TextEditingController(); final TextEditingController _controladorEmail = TextEditingController(); final TextEditingController _controladorMensaje = TextEditingController();

// Variables de estado del formulario bool _enviando = false; bool _formularioValido = false; Map<String, String> _errores = {};

// Variables para validación final RegExp _regexEmail = RegExp(r'^[^@]+@[^@]+\.[^@]+$'); @override void initState() { super.initState();

// Escuchar cambios en los campos para validación en tiempo real _controladorNombre.addListener(_validarFormulario); _controladorEmail.addListener(_validarFormulario); _controladorMensaje.addListener(_validarFormulario); } @override void dispose() {

_controladorNombre.dispose(); _controladorEmail.dispose(); _controladorMensaje.dispose(); super.dispose(); } void _validarFormulario() { setState(() {

_errores.clear();

// Validar nombre if (_controladorNombre.text.trim().isEmpty) {

_errores['nombre'] = 'El nombre es requerido'; } else if (_controladorNombre.text.trim().length < 2) {

_errores['nombre'] = 'El nombre debe tener al menos 2 caracteres'; }

// Validar email if (_controladorEmail.text.trim().isEmpty) {

_errores['email'] = 'El email es requerido'; } else if (!_regexEmail.hasMatch(_controladorEmail.text.trim())) {

_errores['email'] = 'Formato de email inválido'; }

// Validar mensaje if (_controladorMensaje.text.trim().isEmpty) {

_errores['mensaje'] = 'El mensaje es requerido'; } else if (_controladorMensaje.text.trim().length < 10) {

_errores['mensaje'] = 'El mensaje debe tener al menos 10 caracteres'; }

_formularioValido = _errores.isEmpty; }); } Future<void> _enviarFormulario() async {

if (!_formularioValido) return; setState(() {

_enviando = true; });

try {

// Simular envío await Future.delayed(const Duration(seconds: 2)); final datos = {

'nombre': _controladorNombre.text.trim(), 'email': _controladorEmail.text.trim(), 'mensaje': _controladorMensaje.text.trim(), };

widget.onEnviar(datos);

// Limpiar formulario después del envío exitoso _controladorNombre.clear(); _controladorEmail.clear(); _controladorMensaje.clear();

if (mounted) { ScaffoldMessenger.of(context).showSnackBar( const SnackBar(content: Text('Mensaje enviado correctamente')), ); } } catch (e) {

if (mounted) { ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text('Error al enviar: $e')), ); } } finally {

if (mounted) { setState(() {

_enviando = false; }); } } } @override Widget build(BuildContext context) { return Card( margin: const EdgeInsets.all(16), child: Padding( padding: const EdgeInsets.all(16), child: Column( crossAxisAlignment: CrossAxisAlignment.stretch, children: [ Text(

'Formulario de Contacto', style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center, ), const SizedBox(height: 20),

// Campo nombre TextField( controller: _controladorNombre, decoration: InputDecoration( labelText: 'Nombre', errorText: _errores['nombre'], border: const OutlineInputBorder(), ),

enabled: !_enviando, ), const SizedBox(height: 16),

// Campo email TextField( controller: _controladorEmail, decoration: InputDecoration( labelText: 'Email', errorText: _errores['email'], border: const OutlineInputBorder(), ), keyboardType: TextInputType.emailAddress, enabled: !_enviando, ), const SizedBox(height: 16),

// Campo mensaje TextField( controller: _controladorMensaje, decoration: InputDecoration( labelText: 'Mensaje', errorText: _errores['mensaje'], border: const OutlineInputBorder(), ), maxLines: 4, enabled: !_enviando, ), const SizedBox(height: 20),

// Botón enviar ElevatedButton( onPressed: _formularioValido && !_enviando ? _enviarFormulario : null, child: _enviando ? const SizedBox( height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2), ) : const Text('Enviar Mensaje'), ),

// Indicador de estado if (_errores.isNotEmpty) Padding( padding: const EdgeInsets.only(top: 16), child: Text(

'${_errores.length} error(es) encontrado(s)', style: TextStyle(color: Theme.of(context).colorScheme.error),

textAlign: TextAlign.center, ), ), ], ), ), ); } }

Estado Global con Provider: Para estado que necesita ser compartido entre múltiples widgets.

import 'package:flutter/foundation.dart'; import 'package:provider/provider.dart';

// Modelo de datos para un producto class Producto {

final String id; final String nombre; final double precio; final String descripcion; final String? imagenUrl;

const Producto({ required this.id, required this.nombre, required this.precio, required this.descripcion,

this.imagenUrl, });

@override bool operator ==(Object other) => identical(this, other) || other is Producto && runtimeType == other.runtimeType && id == other.id;

@override int get hashCode => id.hashCode; }

// Elemento del carrito class ElementoCarrito {

final Producto producto; int cantidad; ElementoCarrito({required this.producto, this.cantidad = 1}); double get subtotal => producto.precio * cantidad; }

// Provider para gestión del carrito de compras class CarritoProvider extends ChangeNotifier {

// Variables privadas del estado final Map<String, ElementoCarrito> _elementos = {}; bool _cargando = false; String? _error;

// Getters para acceso controlado al estado List<ElementoCarrito> get elementos => _elementos.values.toList(); bool get estaVacio => _elementos.isEmpty; int get cantidadTotal => _elementos.values.fold(0, (sum, item) => sum + item.cantidad); double get total => _elementos.values.fold(0.0, (sum, item) => sum + item.subtotal); bool get cargando => _cargando; String? get error => _error;

// Métodos para modificar el estado void agregarProducto(Producto producto, {int cantidad = 1}) { _limpiarError();

if (_elementos.containsKey(producto.id)) { _elementos[producto.id]!.cantidad += cantidad; } else { _elementos[producto.id] = ElementoCarrito(producto: producto, cantidad: cantidad); } notifyListeners(); }

void removerProducto(String productoId) { _limpiarError();

if (_elementos.containsKey(productoId)) { _elementos.remove(productoId); notifyListeners(); } }

void actualizarCantidad(String productoId, int nuevaCantidad) { _limpiarError();

if (nuevaCantidad <= 0) { removerProducto(productoId);

return; }

if (_elementos.containsKey(productoId)) { _elementos[productoId]!.cantidad = nuevaCantidad; notifyListeners(); } }

void limpiarCarrito() {

_limpiarError(); _elementos.clear(); notifyListeners(); } Future<bool> procesarCompra() async {

if (estaVacio) { _establecerError('El carrito está vacío');

return false; } _establecerCargando(true);

try {

// Simular procesamiento de compra await Future.delayed(const Duration(seconds: 3));

// Simular posible error (10% de probabilidad) if (DateTime.now().millisecond % 10 == 0) {

throw Exception('Error de procesamiento de pago'); }

// Compra exitosa - limpiar carrito _elementos.clear(); _establecerCargando(false); notifyListeners();

return true; } catch (e) { _establecerError('Error al procesar la compra: $e'); _establecerCargando(false);

return false; } }

// Métodos privados para gestión de estado interno void _establecerCargando(bool valor) { _cargando = valor; notifyListeners(); }

void _establecerError(String mensaje) { _error = mensaje; _cargando = false; notifyListeners(); }

void _limpiarError() {

if (_error != null) { _error = null; notifyListeners(); }

}

// Método para debugging void mostrarEstado() { print('=== Estado del Carrito ==='); print('Elementos: ${_elementos.length}'); print('Cantidad total: $cantidadTotal'); print('Total: \$${total.toStringAsFixed(2)}'); print('Cargando: $_cargando'); print('Error: $_error');

for (var elemento in elementos) { print(' ${elemento.producto.nombre}: ${elemento.cantidad} x \$${elemento.producto.pre } } }

// Widget que consume el estado del carrito class VistaCarrito extends StatelessWidget {

const VistaCarrito({Key? key}) : super(key: key);

@override Widget build(BuildContext context) {

return Scaffold( appBar: AppBar( title: const Text('Carrito de Compras'), actions: [ Consumer<CarritoProvider>( builder: (context, carrito, child) {

return IconButton( icon: Stack( children: [

const Icon(Icons.shopping_cart), if (!carrito.estaVacio) Positioned( right: 0, top: 0, child: Container( padding: const EdgeInsets.all(2), decoration: BoxDecoration( color: Colors.red, borderRadius: BorderRadius.circular(10), ), constraints: const BoxConstraints( minWidth: 16, minHeight: 16, ), child: Text(

'${carrito.cantidadTotal}', style: const TextStyle( color: Colors.white, fontSize: 12,

), textAlign: TextAlign.center, ), ), ), ], ), onPressed: () { carrito.mostrarEstado(); }, ); }, ), ], ), body: Consumer<CarritoProvider>( builder: (context, carrito, child) {

if (carrito.cargando) {

return const Center( child: Column( mainAxisAlignment: MainAxisAlignment.center, children: [ CircularProgressIndicator(), SizedBox(height: 16), Text('Procesando compra...'), ], ), ); }

if (carrito.error != null) {

return Center( child: Column( mainAxisAlignment: MainAxisAlignment.center, children: [ Icon(Icons.error, size: 64, color: Colors.red), SizedBox(height: 16), Text( carrito.error!, style: TextStyle(color: Colors.red), textAlign: TextAlign.center, ), SizedBox(height: 16), ElevatedButton( onPressed: () => carrito._limpiarError(), child: Text('Reintentar'), ), ], ), ); }

if (carrito.estaVacio) {

return const Center( child: Column( mainAxisAlignment: MainAxisAlignment.center, children: [ Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey), SizedBox(height: 16), Text('Tu carrito está vacío'), ], ), ); }

return Column( children: [ Expanded( child: ListView.builder( itemCount: carrito.elementos.length, itemBuilder: (context, index) {

final elemento = carrito.elementos[index]; return Card( margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), child: ListTile( leading: elemento.producto.imagenUrl != null ? Image.network(elemento.producto.imagenUrl!, width: 50, height: 5 : const Icon(Icons.image, size: 50), title: Text(elemento.producto.nombre), subtitle: Text('\$${elemento.producto.precio.toStringAsFixed(2)}'), trailing: Row( mainAxisSize: MainAxisSize.min, children: [ IconButton( icon: const Icon(Icons.remove), onPressed: () => carrito.actualizarCantidad( elemento.producto.id, elemento.cantidad - 1, ), ), Text('${elemento.cantidad}'), IconButton( icon: const Icon(Icons.add), onPressed: () => carrito.actualizarCantidad( elemento.producto.id, elemento.cantidad + 1, ), ), IconButton( icon: const Icon(Icons.delete),

onPressed: () => carrito.removerProducto(elemento.producto.id ), ], ),

), ); }, ), ),

// Resumen del carrito Container( padding: const EdgeInsets.all(16), decoration: BoxDecoration( color: Theme.of(context).colorScheme.surface, boxShadow: [ BoxShadow( color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, -2), ), ], ), child: Column( children: [ Row( mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [ Text(

'Total: \$${carrito.total.toStringAsFixed(2)}', style: Theme.of(context).textTheme.headlineSmall, ), Text(

'${carrito.cantidadTotal} artículo(s)', style: Theme.of(context).textTheme.bodyMedium, ), ], ),

const SizedBox(height: 16), Row( children: [ Expanded( child: OutlinedButton( onPressed: carrito.limpiarCarrito, child: const Text('Limpiar Carrito'), ), ),

const SizedBox(width: 16), Expanded( child: ElevatedButton( onPressed: () async {

final exito = await carrito.procesarCompra(); if (exito && context.mounted) { ScaffoldMessenger.of(context).showSnackBar(

const SnackBar(content: Text('¡Compra procesada exitosamen );

} }, child: const Text('Comprar'), ), ), ], ), ], ), ), ], ); }, ), ); } }

#### 13.3 Optimización de rendimiento

El uso eficiente de variables en Flutter es crucial para mantener un rendimiento óptimo, especialmente en aplicaciones complejas con muchos widgets y actualizaciones frecuentes de estado.

Optimización de Reconstrucciones: Minimizar las reconstrucciones innecesarias de widgets es fundamental para el rendimiento.

// Widget optimizado que evita reconstrucciones innecesarias class ListaProductosOptimizada extends StatefulWidget {

final List<Producto> productos; final Function(Producto) onProductoSeleccionado;

const ListaProductosOptimizada({ Key? key, required this.productos, required this.onProductoSeleccionado, }) : super(key: key);

@override State<ListaProductosOptimizada> createState() => _ListaProductosOptimizadaState(); }

class _ListaProductosOptimizadaState extends State<ListaProductosOptimizada> {

// Variables para filtrado y búsqueda String _filtroTexto = ''; String _categoriaSeleccionada = 'Todas'; double _precioMinimo = 0; double _precioMaximo = 1000;

// Variables computadas que se recalculan solo cuando es necesario late List<Producto> _productosFiltrados; late Set<String> _categoriasDisponibles;

// Variables para optimización bool _necesitaRecalcular = true;

@override void initState() {

super.initState(); _recalcularDatos(); }

@override void didUpdateWidget(ListaProductosOptimizada oldWidget) {

super.didUpdateWidget(oldWidget);

// Solo recalcular si la lista de productos cambió if (widget.productos != oldWidget.productos) { _necesitaRecalcular = true; _recalcularDatos(); } }

void _recalcularDatos() {

if (!_necesitaRecalcular) return;

// Calcular categorías disponibles _categoriasDisponibles = widget.productos .map((p) => p.categoria) .toSet() ..add('Todas');

// Aplicar filtros _productosFiltrados = widget.productos.where((producto) {

// Filtro por texto final coincideTexto = _filtroTexto.isEmpty || producto.nombre.toLowerCase().contains(_filtroTexto.toLowerCase()) || producto.descripcion.toLowerCase().contains(_filtroTexto.toLowerCase());

// Filtro por categoría final coincideCategoria = _categoriaSeleccionada == 'Todas' || producto.categoria == _categoriaSeleccionada;

// Filtro por precio final coincidePrecio = producto.precio >= _precioMinimo && producto.precio <= _precioMaximo;

return coincideTexto && coincideCategoria && coincidePrecio; }).toList(); _necesitaRecalcular = false;

}

void _actualizarFiltroTexto(String texto) {

if (_filtroTexto != texto) { setState(() { _filtroTexto = texto; _necesitaRecalcular = true; _recalcularDatos(); }); } }

void _actualizarCategoria(String categoria) {

if (_categoriaSeleccionada != categoria) { setState(() { _categoriaSeleccionada = categoria; _necesitaRecalcular = true; _recalcularDatos(); }); } }

void _actualizarRangoPrecio(double min, double max) {

if (_precioMinimo != min || _precioMaximo != max) { setState(() { _precioMinimo = min; _precioMaximo = max; _necesitaRecalcular = true; _recalcularDatos(); }); } }

@override Widget build(BuildContext context) {

return Column( children: [

// Panel de filtros - widget separado para evitar reconstrucciones _PanelFiltros( filtroTexto: _filtroTexto, categoriaSeleccionada: _categoriaSeleccionada, categoriasDisponibles: _categoriasDisponibles.toList(), precioMinimo: _precioMinimo, precioMaximo: _precioMaximo, onFiltroTextoChanged: _actualizarFiltroTexto, onCategoriaChanged: _actualizarCategoria, onRangoPrecioChanged: _actualizarRangoPrecio, ),

// Lista de productos Expanded( child: _productosFiltrados.isEmpty

? const Center( child: Text('No se encontraron productos'), ) : ListView.builder( itemCount: _productosFiltrados.length, itemBuilder: (context, index) {

final producto = _productosFiltrados[index];

// Usar widget separado con key para optimización return _TarjetaProducto( key: ValueKey(producto.id), producto: producto, onTap: () => widget.onProductoSeleccionado(producto), ); }, ), ), ], ); } }

// Widget separado para el panel de filtros class _PanelFiltros extends StatelessWidget {

final String filtroTexto; final String categoriaSeleccionada; final List<String> categoriasDisponibles; final double precioMinimo; final double precioMaximo; final ValueChanged<String> onFiltroTextoChanged; final ValueChanged<String> onCategoriaChanged; final ValueChanged<RangeValues> onRangoPrecioChanged;

const _PanelFiltros({ Key? key, required this.filtroTexto, required this.categoriaSeleccionada, required this.categoriasDisponibles, required this.precioMinimo, required this.precioMaximo, required this.onFiltroTextoChanged, required this.onCategoriaChanged, required this.onRangoPrecioChanged, }) : super(key: key);

@override Widget build(BuildContext context) {

return Card( margin: const EdgeInsets.all(8), child: Padding( padding: const EdgeInsets.all(16), child: Column(

children: [

// Campo de búsqueda TextField( decoration: const InputDecoration( labelText: 'Buscar productos', prefixIcon: Icon(Icons.search), border: OutlineInputBorder(), ), onChanged: onFiltroTextoChanged, ),

const SizedBox(height: 16),

// Selector de categoría DropdownButtonFormField<String>( value: categoriaSeleccionada, decoration: const InputDecoration( labelText: 'Categoría', border: OutlineInputBorder(), ), items: categoriasDisponibles.map((categoria) {

return DropdownMenuItem( value: categoria, child: Text(categoria), ); }).toList(), onChanged: (valor) {

if (valor != null) onCategoriaChanged(valor); }, ),

const SizedBox(height: 16),

// Rango de precios Text('Rango de precios: \$${precioMinimo.toInt()} - \$${precioMaximo.toInt()}'), RangeSlider( values: RangeValues(precioMinimo, precioMaximo), min: 0, max: 1000, divisions: 20, labels: RangeLabels(

'\$${precioMinimo.toInt()}', '\$${precioMaximo.toInt()}', ), onChanged: onRangoPrecioChanged, ), ], ), ), ); } }

// Widget separado para cada producto con optimizaciones class _TarjetaProducto extends StatelessWidget {

final Producto producto; final VoidCallback onTap;

const _TarjetaProducto({ Key? key, required this.producto, required this.onTap, }) : super(key: key);

@override Widget build(BuildContext context) {

return Card( margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), child: InkWell( onTap: onTap, child: Padding( padding: const EdgeInsets.all(12), child: Row( children: [

// Imagen del producto con placeholder Container( width: 60, height: 60, decoration: BoxDecoration( borderRadius: BorderRadius.circular(8), color: Colors.grey[200], ), child: producto.imagenUrl != null ? ClipRRect( borderRadius: BorderRadius.circular(8), child: Image.network( producto.imagenUrl!, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) {

return const Icon(Icons.image_not_supported); }, ), ) : const Icon(Icons.image), ),

const SizedBox(width: 12),

// Información del producto Expanded( child: Column( crossAxisAlignment: CrossAxisAlignment.start, children: [ Text(

producto.nombre, style: Theme.of(context).textTheme.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis, ),

const SizedBox(height: 4), Text( producto.descripcion, style: Theme.of(context).textTheme.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis, ),

const SizedBox(height: 4), Text( producto.categoria, style: Theme.of(context).textTheme.bodySmall?.copyWith( color: Theme.of(context).primaryColor, ), ), ], ), ),

// Precio Column( crossAxisAlignment: CrossAxisAlignment.end, children: [ Text(

'\$${producto.precio.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge?.copyWith( fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor, ), ),

const SizedBox(height: 8), const Icon(Icons.arrow_forward_ios, size: 16), ], ), ], ), ), ), ); } }

La integración efectiva de variables con Flutter requiere comprensión tanto de los principios de gestión de estado como de las optimizaciones de rendimiento específicas del framework. Los patrones mostrados en este capítulo proporcionan una base sólida para desarrollar aplicaciones Flutter robustas y eficientes que escalen bien con el crecimiento de la complejidad y los datos. En

el siguiente capítulo, exploraremos técnicas avanzadas de optimización y rendimiento específicamente relacionadas con el uso de variables en aplicaciones Dart.

<a id="parte-iv-ejercicios-y-soluciones"></a>
## Parte IV: Ejercicios y soluciones

<a id="capitulo-15-ejercicios-basicos"></a>
### Capítulo 15: Ejercicios básicos

#### 15.1 Ejercicios de declaración y tipos

Los siguientes ejercicios están diseñados para reforzar los conceptos fundamentales de declaración de variables y tipos en Dart. Cada ejercicio incluye una descripción clara del problema, pistas para la solución, y la solución completa con explicaciones detalladas.

Ejercicio 1: Declaración Básica de Variables

Problema: Declara variables para almacenar la información personal de un estudiante: nombre (String), edad (int), promedio de calificaciones (double), y si está inscrito actualmente (bool). Inicializa cada variable con valores apropiados y muestra la información en la consola.

Pistas:

• Usa tipos explícitos para mayor claridad

• Considera qué valores serían realistas para cada campo

• Usa interpolación de strings para mostrar la información de manera legible

Solución:

void ejercicio1() {

// Declaración de variables con tipos explícitos String nombre = 'María González'; int edad = 20; double promedio = 8.75; bool estaInscrito = true;

// Mostrar información usando interpolación print('=== Información del Estudiante ==='); print('Nombre: $nombre'); print('Edad: $edad años'); print('Promedio: $promedio'); print('Estado: ${estaInscrito ? 'Inscrito' : 'No inscrito'}');

// Información adicional usando getters computados String categoria = promedio >= 9.0 ? 'Excelente' : promedio >= 8.0 ? 'Muy bueno' : promedio >= 7.0 ? 'Bueno' : 'Regular';

print('Categoría académica: $categoria'); }

Explicación: Este ejercicio introduce los tipos básicos de Dart y demuestra cómo usar interpolación de strings. La solución incluye lógica condicional para mostrar el estado de inscripción y categorizar el rendimiento académico.

Ejercicio 2: Inferencia de Tipos con **** var

Problema: Reescribe el ejercicio anterior usando var en lugar de tipos explícitos. Luego, verifica

los tipos inferidos usando runtimeType y explica por qué Dart infirió cada tipo específico.

Pistas:

• Dart infiere el tipo más específico posible basándose en el valor inicial

• runtimeType te permite verificar el tipo en tiempo de ejecución

• Considera cómo los literales afectan la inferencia de tipos

Solución:

void ejercicio2() {

// Declaración usando var - Dart infiere los tipos var nombre = 'María González'; // Inferido como String var edad = 20; // Inferido como int var promedio = 8.75; // Inferido como double var estaInscrito = true; // Inferido como bool

// Verificar tipos inferidos print('=== Verificación de Tipos Inferidos ==='); print('nombre es de tipo: ${nombre.runtimeType}'); print('edad es de tipo: ${edad.runtimeType}'); print('promedio es de tipo: ${promedio.runtimeType}'); print('estaInscrito es de tipo: ${estaInscrito.runtimeType}');

// Demostrar que los tipos son fijos después de la inferencia print('\n=== Información del Estudiante ==='); print('Nombre: $nombre'); print('Edad: $edad años'); print('Promedio: $promedio'); print('Estado: ${estaInscrito ? 'Inscrito' : 'No inscrito'}');

// Intentar reasignar con tipo diferente causaría error // nombre = 123; // Error: A value of type 'int' can't be assigned to a variable of type

// Pero podemos reasignar con el mismo tipo nombre = 'Ana Rodríguez'; edad = 21;

promedio = 9.25; estaInscrito = false; print('\n=== Información Actualizada ==='); print('Nombre: $nombre'); print('Edad: $edad años'); print('Promedio: $promedio'); print('Estado: ${estaInscrito ? 'Inscrito' : 'No inscrito'}'); }

Explicación: Este ejercicio demuestra cómo Dart infiere tipos automáticamente. Los tipos se fijan después de la primera asignación, proporcionando seguridad de tipos sin verbosidad. La inferencia se basa en el valor literal: comillas simples/dobles → String, números enteros → int, números con decimales → double, true/false → bool.

Ejercicio 3: Null Safety Básico

Problema: Crea un programa que maneje información opcional de un usuario. Algunos campos pueden ser null (teléfono, dirección), mientras que otros son obligatorios (nombre, email). Implementa funciones para mostrar la información completa y validar que los campos obligatorios no sean null.

Pistas:

• Usa ? para tipos nullable

• Implementa verificaciones null antes de usar valores nullable

• Usa operadores como ?? para valores por defecto

Solución:

class Usuario {

// Campos obligatorios (non-nullable) String nombre; String email;

// Campos opcionales (nullable) String? telefono; String? direccion; int? edad; Usuario({ required this.nombre, required this.email,

this.telefono, this.direccion, this.edad, });

// Método para mostrar información completa void mostrarInformacion() { print('=== Información del Usuario ==='); print('Nombre: $nombre'); print('Email: $email');

// Manejo seguro de valores nullable print('Teléfono: ${telefono ?? 'No especificado'}'); print('Dirección: ${direccion ?? 'No especificada'}'); print('Edad: ${edad?.toString() ?? 'No especificada'}');

// Información adicional basada en campos opcionales if (telefono != null && telefono!.isNotEmpty) { print('✓ Teléfono de contacto disponible'); }

if (direccion != null && direccion!.isNotEmpty) { print('✓ Dirección registrada'); }

if (edad != null) { String categoria = edad! < 18 ? 'Menor de edad' : edad! < 65 ? 'Adulto' : 'Adulto mayor'; print('Categoría: $categoria'); } }

// Método para validar campos obligatorios bool validarCamposObligatorios() { List<String> errores = [];

if (nombre.trim().isEmpty) { errores.add('El nombre es requerido'); }

if (email.trim().isEmpty) { errores.add('El email es requerido'); } else if (!_validarEmail(email)) { errores.add('El formato del email es inválido'); }

if (errores.isNotEmpty) { print('Errores de validación:'); for (String error in errores) { print('- $error'); }

return false; }

return true; }

// Método privado para validar email bool _validarEmail(String email) {

return RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(email); }

// Método para actualizar información opcional de manera segura void actualizarInformacionOpcional({ String? nuevoTelefono, String? nuevaDireccion, int? nuevaEdad, }) {

// Solo actualizar si se proporciona un valor no null if (nuevoTelefono != null) { telefono = nuevoTelefono.trim().isEmpty ? null : nuevoTelefono; }

if (nuevaDireccion != null) { direccion = nuevaDireccion.trim().isEmpty ? null : nuevaDireccion; }

if (nuevaEdad != null && nuevaEdad >= 0) { edad = nuevaEdad; } } }

void ejercicio3() {

// Crear usuario con información completa Usuario usuario1 = Usuario( nombre: 'Carlos Mendoza', email: 'carlos@ejemplo.com', telefono: '+34 123 456 789', direccion: 'Calle Principal 123, Madrid', edad: 28, ); print('=== Usuario 1 ==='); if (usuario1.validarCamposObligatorios()) { usuario1.mostrarInformacion(); }

// Crear usuario con información mínima Usuario usuario2 = Usuario( nombre: 'Ana López', email: 'ana@ejemplo.com', ); print('\n=== Usuario 2 ==='); if (usuario2.validarCamposObligatorios()) { usuario2.mostrarInformacion(); }

// Actualizar información opcional print('\n=== Actualizando Usuario 2 ==='); usuario2.actualizarInformacionOpcional( nuevoTelefono: '+34 987 654 321', nuevaEdad: 32, ); usuario2.mostrarInformacion();

// Intentar crear usuario con datos inválidos print('\n=== Usuario con Datos Inválidos ==='); Usuario usuario3 = Usuario( nombre: '', email: 'email-invalido', );

if (!usuario3.validarCamposObligatorios()) { print('No se puede procesar el usuario debido a errores de validación'); } }

Explicación: Este ejercicio introduce null safety de manera práctica. Demuestra la diferencia entre tipos nullable y non-nullable, el uso de operadores como ?? y ?. , y cómo manejar valores

opcionales de manera segura. La clase Usuario encapsula la lógica de validación y manejo de null.

#### 15.2 Ejercicios de operaciones con variables

Ejercicio 4: Calculadora de Operaciones Básicas

Problema: Implementa una calculadora que realice operaciones básicas (suma, resta, multiplicación, división) con números enteros y decimales. La calculadora debe manejar casos especiales como división por cero y mostrar resultados apropiados para cada tipo de operación.

Pistas:

• Usa el tipo num para aceptar tanto int como double

• Maneja la división por cero apropiadamente

• Considera cuándo usar división entera vs división decimal

Solución:

class Calculadora {

// Método para suma num sumar(num a, num b) { num resultado = a + b; print('$a + $b = $resultado'); return resultado;

}

// Método para resta num restar(num a, num b) { num resultado = a - b; print('$a - $b = $resultado'); return resultado; }

// Método para multiplicación num multiplicar(num a, num b) { num resultado = a * b; print('$a × $b = $resultado'); return resultado; }

// Método para división con manejo de errores double? dividir(num a, num b) {

if (b == 0) { print('Error: No se puede dividir por cero'); return null; } double resultado = a / b; print('$a ÷ $b = $resultado'); return resultado; }

// Método para división entera int? divisionEntera(int a, int b) {

if (b == 0) { print('Error: No se puede dividir por cero'); return null; } int resultado = a ~/ b; int resto = a % b; print('$a ÷ $b = $resultado (resto: $resto)'); return resultado; }

// Método para potenciación double potencia(num base, num exponente) { double resultado = math.pow(base, exponente).toDouble(); print('$base^$exponente = $resultado'); return resultado; }

// Método para raíz cuadrada double? raizCuadrada(num numero) {

if (numero < 0) { print('Error: No se puede calcular la raíz cuadrada de un número negativo');

return null; } double resultado = math.sqrt(numero); print('√$numero = $resultado'); return resultado; }

// Método para operaciones múltiples void operacionesMultiples(List<num> numeros, String operacion) {

if (numeros.isEmpty) { print('Error: Lista de números vacía'); return; } num resultado = numeros.first; String expresion = '${numeros.first}';

for (int i = 1; i < numeros.length; i++) { expresion += ' $operacion ${numeros[i]}';

switch (operacion) {

case '+': resultado += numeros[i];

break; case '-': resultado -= numeros[i];

break; case '*': resultado *= numeros[i];

break; case '/':

if (numeros[i] == 0) { print('Error: División por cero en la operación'); return; } resultado /= numeros[i];

break; default: print('Error: Operación no soportada: $operacion'); return; } } print('$expresion = $resultado'); }

// Método para estadísticas básicas void estadisticas(List<num> numeros) {

if (numeros.isEmpty) { print('Error: Lista de números vacía'); return;

} print('=== Estadísticas ==='); print('Números: $numeros');

// Suma total num suma = numeros.reduce((a, b) => a + b); print('Suma total: $suma');

// Promedio double promedio = suma / numeros.length; print('Promedio: ${promedio.toStringAsFixed(2)}');

// Máximo y mínimo num maximo = numeros.reduce((a, b) => a > b ? a : b); num minimo = numeros.reduce((a, b) => a < b ? a : b); print('Máximo: $maximo'); print('Mínimo: $minimo');

// Rango num rango = maximo - minimo; print('Rango: $rango');

// Contar tipos int enteros = numeros.where((n) => n is int).length; int decimales = numeros.where((n) => n is double).length; print('Enteros: $enteros, Decimales: $decimales'); } }

void ejercicio4() { Calculadora calc = Calculadora(); print('=== Operaciones Básicas ==='); calc.sumar(15, 25); calc.sumar(10.5, 20.3); calc.restar(50, 30); calc.multiplicar(7, 8); calc.dividir(100, 4); calc.dividir(10, 3); calc.dividir(5, 0); // Caso de error print('\n=== División Entera ==='); calc.divisionEntera(17, 5); calc.divisionEntera(20, 4); calc.divisionEntera(10, 0); // Caso de error print('\n=== Operaciones Avanzadas ==='); calc.potencia(2, 8); calc.potencia(5, 0.5); calc.raizCuadrada(16); calc.raizCuadrada(2);

calc.raizCuadrada(-4); // Caso de error print('\n=== Operaciones Múltiples ==='); calc.operacionesMultiples([1, 2, 3, 4, 5], '+'); calc.operacionesMultiples([100, 10, 2], '/'); calc.operacionesMultiples([2, 3, 4], '*'); print('\n=== Estadísticas ==='); List<num> datos = [10, 15.5, 20, 8.2, 30, 12, 25.7]; calc.estadisticas(datos); }

Explicación: Este ejercicio demuestra operaciones aritméticas con diferentes tipos numéricos, manejo de errores, y el uso del tipo num para flexibilidad. Incluye validaciones para casos

especiales y métodos para operaciones más complejas.

Ejercicio 5: Manipulación de Strings

Problema: Crea un programa que analice y manipule texto. Debe incluir funciones para contar palabras, encontrar palabras más largas/cortas, convertir entre diferentes formatos de capitalización, y generar estadísticas del texto.

Pistas:

• Usa métodos de String como split() , trim() , toLowerCase()

• Considera diferentes tipos de espacios en blanco

• Implementa diferentes estilos de capitalización (camelCase, snake_case, etc.)

Solución:

class AnalizadorTexto {

// Método para limpiar y normalizar texto String limpiarTexto(String texto) {

return texto.trim().replaceAll(RegExp(r'\s+'), ' '); }

// Método para contar palabras int contarPalabras(String texto) {

if (texto.trim().isEmpty) return 0; String textoLimpio = limpiarTexto(texto); List<String> palabras = textoLimpio.split(' '); return palabras.where((palabra) => palabra.isNotEmpty).length; }

// Método para obtener estadísticas básicas Map<String, dynamic> obtenerEstadisticas(String texto) {

String textoLimpio = limpiarTexto(texto); List<String> palabras = textoLimpio.split(' ') .where((palabra) => palabra.isNotEmpty) .toList();

if (palabras.isEmpty) {

return {

'caracteres': 0, 'caracteresConEspacios': 0, 'palabras': 0, 'oraciones': 0, 'palabraMasLarga': '', 'palabraMasCorta': '', 'longitudPromedio': 0.0, }; }

// Contar oraciones (aproximado) int oraciones = texto.split(RegExp(r'[.!?]+')).length - 1;

// Encontrar palabra más larga y más corta String palabraMasLarga = palabras.reduce((a, b) => a.length > b.length ? a : b); String palabraMasCorta = palabras.reduce((a, b) => a.length < b.length ? a : b);

// Calcular longitud promedio double longitudPromedio = palabras.fold(0, (sum, palabra) => sum + palabra.length) / pal

return {

'caracteres': textoLimpio.replaceAll(' ', '').length, 'caracteresConEspacios': textoLimpio.length, 'palabras': palabras.length, 'oraciones': oraciones, 'palabraMasLarga': palabraMasLarga, 'palabraMasCorta': palabraMasCorta, 'longitudPromedio': longitudPromedio, }; }

// Método para convertir a diferentes formatos Map<String, String> convertirFormatos(String texto) { String textoLimpio = limpiarTexto(texto.toLowerCase()); List<String> palabras = textoLimpio.split(' ');

return {

'original': texto, 'minusculas': textoLimpio, 'mayusculas': textoLimpio.toUpperCase(), 'tituloCase': palabras.map((palabra) => palabra.isEmpty ? '' : palabra[0].toUpperCase() + palabra.substring(1) ).join(' '),

'camelCase': _toCamelCase(palabras), 'pascalCase': _toPascalCase(palabras),

'snakeCase': palabras.join('_'), 'kebabCase': palabras.join('-'), }; } String _toCamelCase(List<String> palabras) {

if (palabras.isEmpty) return ''; String resultado = palabras.first; for (int i = 1; i < palabras.length; i++) {

if (palabras[i].isNotEmpty) { resultado += palabras[i][0].toUpperCase() + palabras[i].substring(1); } }

return resultado; } String _toPascalCase(List<String> palabras) {

return palabras.map((palabra) => palabra.isEmpty ? '' : palabra[0].toUpperCase() + palabra.substring(1) ).join(''); }

// Método para encontrar palabras frecuentes Map<String, int> contarFrecuenciaPalabras(String texto) { String textoLimpio = limpiarTexto(texto.toLowerCase()); List<String> palabras = textoLimpio.split(' ') .where((palabra) => palabra.isNotEmpty) .toList(); Map<String, int> frecuencias = {};

for (String palabra in palabras) {

// Remover puntuación básica String palabraLimpia = palabra.replaceAll(RegExp(r'[^\w]'), ''); if (palabraLimpia.isNotEmpty) { frecuencias[palabraLimpia] = (frecuencias[palabraLimpia] ?? 0) + 1; } }

return frecuencias; }

// Método para generar resumen void generarResumen(String texto) { print('=== Análisis de Texto ==='); print('Texto original:'); print('"$texto"'); print('');

// Estadísticas básicas Map<String, dynamic> stats = obtenerEstadisticas(texto);

print('Estadísticas:'); print('- Caracteres (sin espacios): ${stats['caracteres']}'); print('- Caracteres (con espacios): ${stats['caracteresConEspacios']}'); print('- Palabras: ${stats['palabras']}'); print('- Oraciones aproximadas: ${stats['oraciones']}'); print('- Palabra más larga: "${stats['palabraMasLarga']}" (${stats['palabraMasLarga'].le print('- Palabra más corta: "${stats['palabraMasCorta']}" (${stats['palabraMasCorta'].le print('- Longitud promedio de palabra: ${stats['longitudPromedio'].toStringAsFixed(1)} c print('');

// Formatos Map<String, String> formatos = convertirFormatos(texto); print('Diferentes formatos:'); formatos.forEach((formato, valor) {

if (formato != 'original') { print('- $formato: "$valor"'); } }); print('');

// Frecuencia de palabras Map<String, int> frecuencias = contarFrecuenciaPalabras(texto); if (frecuencias.isNotEmpty) { print('Palabras más frecuentes:'); List<MapEntry<String, int>> palabrasOrdenadas = frecuencias.entries.toList() ..sort((a, b) => b.value.compareTo(a.value)); int mostrar = math.min(5, palabrasOrdenadas.length); for (int i = 0; i < mostrar; i++) { print('- "${palabrasOrdenadas[i].key}": ${palabrasOrdenadas[i].value} veces'); } } }

// Método para validar y corregir texto String corregirTexto(String texto) {

// Limpiar espacios múltiples String corregido = texto.replaceAll(RegExp(r'\s+'), ' ').trim();

// Capitalizar después de puntos corregido = corregido.replaceAllMapped( RegExp(r'([.!?]\s*)([a-z])'), (match) => '${match.group(1)}${match.group(2)!.toUpperCase()}' );

// Capitalizar primera letra if (corregido.isNotEmpty) { corregido = corregido[0].toUpperCase() + corregido.substring(1); }

return corregido; }

}

void ejercicio5() { AnalizadorTexto analizador = AnalizadorTexto(); String texto1 = " Dart es un lenguaje de programación moderno. Es fácil de aprender y muy String texto2 = "flutter dart programming mobile development"; String texto3 = "El desarrollo de aplicaciones móviles con Flutter y Dart es una experienc print('=== Análisis de Texto 1 ==='); analizador.generarResumen(texto1); print('\n=== Análisis de Texto 2 ==='); analizador.generarResumen(texto2); print('\n=== Análisis de Texto 3 ==='); analizador.generarResumen(texto3); print('\n=== Corrección de Texto ==='); String textoIncorrecto = " hola mundo. este es un texto mal formateado. ¿funciona la String textoCorregido = analizador.corregirTexto(textoIncorrecto); print('Original: "$textoIncorrecto"'); print('Corregido: "$textoCorregido"'); }

Explicación: Este ejercicio demuestra manipulación avanzada de strings, incluyendo análisis de texto, conversión de formatos, y estadísticas. Muestra el uso de expresiones regulares, métodos de String, y algoritmos de procesamiento de texto.

#### 15.3 Ejercicios de colecciones

Ejercicio 6: Gestión de Inventario

Problema: Implementa un sistema de gestión de inventario que use diferentes tipos de colecciones (List, Set, Map) para almacenar productos, categorías, y proveedores. El sistema debe permitir agregar, buscar, actualizar y eliminar elementos, así como generar reportes.

Pistas:

• Usa Map para asociar IDs con productos

• Usa Set para categorías únicas

• Usa List para mantener orden de operaciones

• Implementa búsquedas eficientes

Solución:

class Producto {

final String id; String nombre; String categoria; double precio; int stock; String proveedor; DateTime fechaIngreso; Producto({ required this.id, required this.nombre, required this.categoria, required this.precio, required this.stock, required this.proveedor, DateTime? fechaIngreso, }) : fechaIngreso = fechaIngreso ?? DateTime.now(); double get valorTotal => precio * stock; bool get stockBajo => stock < 10;

@override String toString() {

return 'Producto{id: $id, nombre: $nombre, categoria: $categoria, precio: \$${precio.toS } Map<String, dynamic> toMap() {

return {

'id': id, 'nombre': nombre, 'categoria': categoria, 'precio': precio, 'stock': stock, 'proveedor': proveedor, 'fechaIngreso': fechaIngreso.toIso8601String(), 'valorTotal': valorTotal, 'stockBajo': stockBajo, }; } }

class GestorInventario {

// Almacenamiento principal de productos final Map<String, Producto> _productos = {};

// Conjunto de categorías únicas final Set<String> _categorias = {};

// Conjunto de proveedores únicos

final Set<String> _proveedores = {};

// Historial de operaciones final List<String> _historialOperaciones = [];

// Getters para acceso controlado List<Producto> get productos => _productos.values.toList(); Set<String> get categorias => Set.unmodifiable(_categorias); Set<String> get proveedores => Set.unmodifiable(_proveedores); List<String> get historial => List.unmodifiable(_historialOperaciones);

// Agregar producto bool agregarProducto(Producto producto) {

if (_productos.containsKey(producto.id)) { _registrarOperacion('Error: Producto con ID ${producto.id} ya existe');

return false; } _productos[producto.id] = producto; _categorias.add(producto.categoria); _proveedores.add(producto.proveedor); _registrarOperacion('Agregado: ${producto.nombre} (ID: ${producto.id})');

return true; }

// Buscar producto por ID Producto? buscarPorId(String id) {

return _productos[id]; }

// Buscar productos por nombre (búsqueda parcial) List<Producto> buscarPorNombre(String nombre) { String nombreBusqueda = nombre.toLowerCase(); return _productos.values .where((producto) => producto.nombre.toLowerCase().contains(nombreBusqueda)) .toList(); }

// Buscar productos por categoría List<Producto> buscarPorCategoria(String categoria) {

return _productos.values .where((producto) => producto.categoria == categoria) .toList(); }

// Buscar productos por proveedor List<Producto> buscarPorProveedor(String proveedor) {

return _productos.values .where((producto) => producto.proveedor == proveedor) .toList(); }

// Actualizar stock bool actualizarStock(String id, int nuevoStock) { Producto? producto = _productos[id];

if (producto == null) { _registrarOperacion('Error: Producto con ID $id no encontrado');

return false; } int stockAnterior = producto.stock; producto.stock = nuevoStock; _registrarOperacion('Stock actualizado: ${producto.nombre} de $stockAnterior a $nuevoSto

return true; }

// Actualizar precio bool actualizarPrecio(String id, double nuevoPrecio) { Producto? producto = _productos[id];

if (producto == null) { _registrarOperacion('Error: Producto con ID $id no encontrado');

return false; }

double precioAnterior = producto.precio; producto.precio = nuevoPrecio; _registrarOperacion('Precio actualizado: ${producto.nombre} de \$${precioAnterior.toStri

return true; }

// Eliminar producto bool eliminarProducto(String id) { Producto? producto = _productos.remove(id);

if (producto == null) { _registrarOperacion('Error: Producto con ID $id no encontrado');

return false; } _registrarOperacion('Eliminado: ${producto.nombre} (ID: $id)');

// Limpiar categorías y proveedores si no hay más productos _limpiarCategoriasYProveedores();

return true; }

// Limpiar categorías y proveedores sin productos void _limpiarCategoriasYProveedores() { Set<String> categoriasEnUso = _productos.values.map((p) => p.categoria).toSet(); Set<String> proveedoresEnUso = _productos.values.map((p) => p.proveedor).toSet();

_categorias.retainAll(categoriasEnUso); _proveedores.retainAll(proveedoresEnUso); }

// Registrar operación en historial void _registrarOperacion(String operacion) { String timestamp = DateTime.now().toString().substring(0, 19); _historialOperaciones.add('[$timestamp] $operacion');

// Mantener solo las últimas 100 operaciones if (_historialOperaciones.length > 100) { _historialOperaciones.removeAt(0); } }

// Generar reporte de inventario void generarReporteInventario() { print('=== REPORTE DE INVENTARIO ==='); print('Fecha: ${DateTime.now().toString().substring(0, 19)}'); print('Total de productos: ${_productos.length}'); print('Categorías: ${_categorias.length}'); print('Proveedores: ${_proveedores.length}'); print('');

if (_productos.isEmpty) { print('No hay productos en el inventario.'); return; }

// Estadísticas generales double valorTotalInventario = _productos.values.fold(0.0, (sum, p) => sum + p.valorTotal int stockTotal = _productos.values.fold(0, (sum, p) => sum + p.stock); List<Producto> stockBajo = _productos.values.where((p) => p.stockBajo).toList(); print('Valor total del inventario: \$${valorTotalInventario.toStringAsFixed(2)}'); print('Stock total: $stockTotal unidades'); print('Productos con stock bajo: ${stockBajo.length}'); print('');

// Productos con stock bajo if (stockBajo.isNotEmpty) { print('

PRODUCTOS CON STOCK BAJO:'); for (Producto producto in stockBajo) { print('- ${producto.nombre}: ${producto.stock} unidades'); } print(''); }

// Reporte por categorías print('REPORTE POR CATEGORÍAS:'); for (String categoria in _categorias) { List<Producto> productosCategoria = buscarPorCategoria(categoria);

double valorCategoria = productosCategoria.fold(0.0, (sum, p) => sum + p.valorTotal); int stockCategoria = productosCategoria.fold(0, (sum, p) => sum + p.stock); print('$categoria:'); print(' - Productos: ${productosCategoria.length}'); print(' - Valor: \$${valorCategoria.toStringAsFixed(2)}'); print(' - Stock: $stockCategoria unidades'); } print('');

// Top 5 productos más valiosos List<Producto> productosOrdenados = _productos.values.toList() ..sort((a, b) => b.valorTotal.compareTo(a.valorTotal)); print('TOP 5 PRODUCTOS MÁS VALIOSOS:'); int mostrar = math.min(5, productosOrdenados.length); for (int i = 0; i < mostrar; i++) { Producto p = productosOrdenados[i]; print('${i + 1}. ${p.nombre}: \$${p.valorTotal.toStringAsFixed(2)} (${p.stock} × \$${p } }

// Generar reporte de proveedores void generarReporteProveedores() { print('=== REPORTE DE PROVEEDORES ===');

for (String proveedor in _proveedores) { List<Producto> productosProveedor = buscarPorProveedor(proveedor); double valorProveedor = productosProveedor.fold(0.0, (sum, p) => sum + p.valorTotal); int stockProveedor = productosProveedor.fold(0, (sum, p) => sum + p.stock); print('$proveedor:'); print(' - Productos: ${productosProveedor.length}'); print(' - Valor total: \$${valorProveedor.toStringAsFixed(2)}'); print(' - Stock total: $stockProveedor unidades'); print(' - Productos:');

for (Producto producto in productosProveedor) { print(' • ${producto.nombre} (${producto.categoria})'); } print(''); } }

// Mostrar historial reciente void mostrarHistorial({int ultimas = 10}) { print('=== HISTORIAL DE OPERACIONES ==='); int inicio = math.max(0, _historialOperaciones.length - ultimas); List<String> operacionesRecientes = _historialOperaciones.sublist(inicio);

if (operacionesRecientes.isEmpty) {

print('No hay operaciones registradas.'); return; } print('Últimas $ultimas operaciones:'); for (String operacion in operacionesRecientes) { print(operacion); } } }

void ejercicio6() { GestorInventario inventario = GestorInventario();

// Agregar productos de ejemplo List<Producto> productosEjemplo = [ Producto(id: 'P001', nombre: 'Laptop Dell XPS', categoria: 'Electrónicos', precio: 1200 Producto(id: 'P002', nombre: 'Mouse Inalámbrico', categoria: 'Electrónicos', precio: 25 Producto(id: 'P003', nombre: 'Escritorio de Oficina', categoria: 'Muebles', precio: 299 Producto(id: 'P004', nombre: 'Silla Ergonómica', categoria: 'Muebles', precio: 199.99, s Producto(id: 'P005', nombre: 'Monitor 4K', categoria: 'Electrónicos', precio: 399.99, st Producto(id: 'P006', nombre: 'Teclado Mecánico', categoria: 'Electrónicos', precio: 89.9 Producto(id: 'P007', nombre: 'Lámpara LED', categoria: 'Iluminación', precio: 45.99, sto ];

// Agregar productos al inventario print('=== AGREGANDO PRODUCTOS ==='); for (Producto producto in productosEjemplo) { bool agregado = inventario.agregarProducto(producto); print('${agregado ? "✓" : "✗"} ${producto.nombre}'); } print('\n=== BÚSQUEDAS ===');

// Buscar por nombre print('Búsqueda por "mouse":'); List<Producto> resultadosMouse = inventario.buscarPorNombre('mouse'); for (Producto p in resultadosMouse) { print('- ${p.nombre} (\$${p.precio})'); }

// Buscar por categoría print('\nProductos en categoría "Electrónicos":'); List<Producto> electronicos = inventario.buscarPorCategoria('Electrónicos'); for (Producto p in electronicos) { print('- ${p.nombre} - Stock: ${p.stock}'); } print('\n=== ACTUALIZACIONES ===');

// Actualizar stock inventario.actualizarStock('P005', 1); // Monitor 4K a stock bajo

inventario.actualizarStock('P001', 2); // Laptop a stock bajo

// Actualizar precios inventario.actualizarPrecio('P002', 22.99); // Descuento en mouse print('\n=== REPORTES ==='); inventario.generarReporteInventario(); print('\n'); inventario.generarReporteProveedores(); print('\n'); inventario.mostrarHistorial();

// Demostrar eliminación print('\n=== ELIMINACIÓN ==='); inventario.eliminarProducto('P007'); // Eliminar lámpara print('\nCategorías después de eliminación:'); print(inventario.categorias); print('\nProveedores después de eliminación:'); print(inventario.proveedores); }

Explicación: Este ejercicio demuestra el uso práctico de diferentes tipos de colecciones en un sistema real. Map para almacenamiento eficiente por clave, Set para mantener unicidad, y List para orden e historial. Incluye operaciones CRUD completas y generación de reportes.

Los ejercicios básicos proporcionan una base sólida para comprender y aplicar los conceptos

fundamentales de variables en Dart. Cada ejercicio está diseñado para reforzar aspectos específicos mientras construye hacia aplicaciones más complejas. En el siguiente capítulo, exploraremos ejercicios de nivel intermedio que combinan múltiples conceptos y introducen patrones más avanzados.

<a id="capitulo-16-ejercicios-intermedios"></a>
### Capítulo 16: Ejercicios intermedios

#### 16.1 Ejercicios de programación orientada a objetos

Los ejercicios intermedios se enfocan en la aplicación de conceptos más avanzados de variables en contextos de programación orientada a objetos, patrones de diseño, y sistemas más complejos.

Ejercicio 7: Sistema de Gestión de Biblioteca

Problema: Diseña e implementa un sistema completo de gestión de biblioteca que incluya libros, usuarios, préstamos, y reservas. El sistema debe manejar diferentes tipos de usuarios (estudiantes, profesores, personal), diferentes tipos de materiales (libros, revistas, DVDs), y operaciones complejas como renovaciones, multas, y reportes estadísticos.

Pistas:

• Usa herencia para diferentes tipos de usuarios y materiales

• Implementa interfaces para comportamientos comunes

• Usa enums para estados y categorías

• Maneja fechas y duraciones para préstamos

Solución:

import 'dart:math' as math;

// Enumeraciones para el sistema enum TipoUsuario { estudiante, profesor, personal, administrador } enum TipoMaterial { libro, revista, dvd, audioLibro } enum EstadoMaterial { disponible, prestado, reservado, mantenimiento } enum EstadoPrestamo { activo, devuelto, vencido, renovado }

// Clase abstracta base para materiales abstract class Material {

final String id; final String titulo; final String autor; final TipoMaterial tipo; final DateTime fechaAdquisicion; EstadoMaterial estado; String? ubicacion; Material({ required this.id, required this.titulo, required this.autor, required this.tipo, DateTime? fechaAdquisicion, this.estado = EstadoMaterial.disponible, this.ubicacion, }) : fechaAdquisicion = fechaAdquisicion ?? DateTime.now();

// Métodos abstractos que deben implementar las subclases int get diasPrestamo; double get multaDiaria; bool get esRenovable;

// Métodos comunes bool get estaDisponible => estado == EstadoMaterial.disponible; bool get estaPrestado => estado == EstadoMaterial.prestado;

void cambiarEstado(EstadoMaterial nuevoEstado) { estado = nuevoEstado;

} Map<String, dynamic> toMap() {

return {

'id': id, 'titulo': titulo, 'autor': autor, 'tipo': tipo.name, 'estado': estado.name, 'fechaAdquisicion': fechaAdquisicion.toIso8601String(), 'ubicacion': ubicacion, 'diasPrestamo': diasPrestamo, 'multaDiaria': multaDiaria, 'esRenovable': esRenovable, }; } }

// Implementaciones específicas de materiales class Libro extends Material {

final String isbn; final String editorial; final int numeroPaginas; final String categoria; Libro({ required String id, required String titulo, required String autor, required this.isbn, required this.editorial, required this.numeroPaginas, required this.categoria, DateTime? fechaAdquisicion, String? ubicacion, }) : super( id: id, titulo: titulo, autor: autor, tipo: TipoMaterial.libro, fechaAdquisicion: fechaAdquisicion, ubicacion: ubicacion, );

@override int get diasPrestamo => 14; // 2 semanas

@override double get multaDiaria => 0.50;

@override bool get esRenovable => true;

}

class Revista extends Material {

final int numeroEdicion; final DateTime fechaPublicacion; final String periodicidad; Revista({ required String id, required String titulo, required String autor, required this.numeroEdicion, required this.fechaPublicacion, required this.periodicidad, DateTime? fechaAdquisicion, String? ubicacion, }) : super( id: id, titulo: titulo, autor: autor, tipo: TipoMaterial.revista, fechaAdquisicion: fechaAdquisicion, ubicacion: ubicacion, );

@override int get diasPrestamo => 7; // 1 semana

@override double get multaDiaria => 0.25;

@override bool get esRenovable => false; // Las revistas no se renuevan }

class DVD extends Material {

final int duracionMinutos; final String genero; final String clasificacion; DVD({ required String id, required String titulo, required String autor, // Director required this.duracionMinutos, required this.genero, required this.clasificacion, DateTime? fechaAdquisicion, String? ubicacion, }) : super( id: id, titulo: titulo,

autor: autor, tipo: TipoMaterial.dvd, fechaAdquisicion: fechaAdquisicion, ubicacion: ubicacion, );

@override int get diasPrestamo => 3; // 3 días

@override double get multaDiaria => 1.00;

@override bool get esRenovable => true; }

// Clase abstracta base para usuarios abstract class Usuario {

final String id; final String nombre; final String email; final TipoUsuario tipo; final DateTime fechaRegistro; bool activo; double multas; Usuario({ required this.id, required this.nombre, required this.email, required this.tipo, DateTime? fechaRegistro, this.activo = true, this.multas = 0.0, }) : fechaRegistro = fechaRegistro ?? DateTime.now();

// Métodos abstractos int get limitePrestamos; int get diasRenovacion; double get limiteMultas;

// Métodos comunes bool get puedePrestar => activo && multas < limiteMultas;

void agregarMulta(double cantidad) { multas += cantidad;

if (multas >= limiteMultas) { activo = false; } }

void pagarMulta(double cantidad) {

multas = math.max(0, multas - cantidad);

if (multas < limiteMultas) { activo = true; } } Map<String, dynamic> toMap() {

return {

'id': id, 'nombre': nombre, 'email': email, 'tipo': tipo.name, 'fechaRegistro': fechaRegistro.toIso8601String(), 'activo': activo, 'multas': multas, 'limitePrestamos': limitePrestamos, 'limiteMultas': limiteMultas, }; } }

// Implementaciones específicas de usuarios class Estudiante extends Usuario {

final String carrera; final int semestre; Estudiante({ required String id, required String nombre, required String email, required this.carrera, required this.semestre, DateTime? fechaRegistro, }) : super( id: id, nombre: nombre, email: email, tipo: TipoUsuario.estudiante, fechaRegistro: fechaRegistro, );

@override int get limitePrestamos => 3;

@override int get diasRenovacion => 7;

@override double get limiteMultas => 20.0; }

class Profesor extends Usuario {

final String departamento; final String especialidad; Profesor({ required String id, required String nombre, required String email, required this.departamento, required this.especialidad, DateTime? fechaRegistro, }) : super( id: id, nombre: nombre, email: email, tipo: TipoUsuario.profesor, fechaRegistro: fechaRegistro, );

@override int get limitePrestamos => 10;

@override int get diasRenovacion => 14;

@override double get limiteMultas => 50.0; }

// Clase para representar préstamos class Prestamo {

final String id; final String usuarioId; final String materialId; final DateTime fechaPrestamo; final DateTime fechaVencimiento; EstadoPrestamo estado; DateTime? fechaDevolucion; int renovaciones; double multa; Prestamo({ required this.id, required this.usuarioId, required this.materialId, required this.fechaPrestamo, required this.fechaVencimiento,

this.estado = EstadoPrestamo.activo, this.fechaDevolucion, this.renovaciones = 0, this.multa = 0.0, });

bool get estaVencido => DateTime.now().isAfter(fechaVencimiento) && estado == EstadoPresta int get diasRetraso {

if (!estaVencido) return 0; return DateTime.now().difference(fechaVencimiento).inDays; }

void marcarDevuelto() { estado = EstadoPrestamo.devuelto; fechaDevolucion = DateTime.now(); }

void renovar(int diasAdicionales) {

if (estado == EstadoPrestamo.activo) { renovaciones++; estado = EstadoPrestamo.renovado;

// Extender fecha de vencimiento DateTime nuevaFecha = fechaVencimiento.add(Duration(days: diasAdicionales)); // Nota: En una implementación real, crearías un nuevo objeto inmutable } } Map<String, dynamic> toMap() {

return {

'id': id, 'usuarioId': usuarioId, 'materialId': materialId, 'fechaPrestamo': fechaPrestamo.toIso8601String(), 'fechaVencimiento': fechaVencimiento.toIso8601String(), 'estado': estado.name, 'fechaDevolucion': fechaDevolucion?.toIso8601String(), 'renovaciones': renovaciones, 'multa': multa, 'estaVencido': estaVencido, 'diasRetraso': diasRetraso, }; } }

// Sistema principal de gestión de biblioteca class SistemaBiblioteca {

final Map<String, Material> _materiales = {}; final Map<String, Usuario> _usuarios = {}; final Map<String, Prestamo> _prestamos = {}; final List<String> _historialOperaciones = [];

// Contadores para generar IDs únicos int _contadorMateriales = 1; int _contadorUsuarios = 1; int _contadorPrestamos = 1;

// Getters para acceso controlado

List<Material> get materiales => _materiales.values.toList(); List<Usuario> get usuarios => _usuarios.values.toList(); List<Prestamo> get prestamos => _prestamos.values.toList();

// Registrar material String registrarMaterial(Material material) { _materiales[material.id] = material; _registrarOperacion('Material registrado: ${material.titulo} (${material.id})');

return material.id; }

// Registrar usuario String registrarUsuario(Usuario usuario) { _usuarios[usuario.id] = usuario; _registrarOperacion('Usuario registrado: ${usuario.nombre} (${usuario.id})');

return usuario.id; }

// Realizar préstamo String? realizarPrestamo(String usuarioId, String materialId) { Usuario? usuario = _usuarios[usuarioId]; Material? material = _materiales[materialId];

if (usuario == null) { _registrarOperacion('Error: Usuario $usuarioId no encontrado');

return null; }

if (material == null) { _registrarOperacion('Error: Material $materialId no encontrado');

return null; }

// Verificar si el usuario puede prestar if (!usuario.puedePrestar) { _registrarOperacion('Error: Usuario ${usuario.nombre} no puede realizar préstamos (mul

return null; }

// Verificar límite de préstamos List<Prestamo> prestamosActivos = _prestamos.values .where((p) => p.usuarioId == usuarioId && p.estado == EstadoPrestamo.activo) .toList();

if (prestamosActivos.length >= usuario.limitePrestamos) { _registrarOperacion('Error: Usuario ${usuario.nombre} ha alcanzado el límite de présta

return null; }

// Verificar disponibilidad del material if (!material.estaDisponible) { _registrarOperacion('Error: Material ${material.titulo} no está disponible');

return null; }

// Crear préstamo String prestamoId = 'PREST${_contadorPrestamos.toString().padLeft(4, '0')}'; _contadorPrestamos++; DateTime fechaPrestamo = DateTime.now(); DateTime fechaVencimiento = fechaPrestamo.add(Duration(days: material.diasPrestamo)); Prestamo prestamo = Prestamo( id: prestamoId, usuarioId: usuarioId, materialId: materialId, fechaPrestamo: fechaPrestamo, fechaVencimiento: fechaVencimiento, ); _prestamos[prestamoId] = prestamo; material.cambiarEstado(EstadoMaterial.prestado); _registrarOperacion('Préstamo realizado: ${material.titulo} a ${usuario.nombre} (${prest

return prestamoId; }

// Devolver material bool devolverMaterial(String prestamoId) { Prestamo? prestamo = _prestamos[prestamoId];

if (prestamo == null) { _registrarOperacion('Error: Préstamo $prestamoId no encontrado');

return false; }

if (prestamo.estado != EstadoPrestamo.activo && prestamo.estado != EstadoPrestamo.renova _registrarOperacion('Error: Préstamo $prestamoId no está activo');

return false; } Usuario? usuario = _usuarios[prestamo.usuarioId]; Material? material = _materiales[prestamo.materialId];

if (usuario == null || material == null) { _registrarOperacion('Error: Usuario o material no encontrado para préstamo $prestamoId

return false; }

// Calcular multa si está vencido if (prestamo.estaVencido) { double multa = prestamo.diasRetraso * material.multaDiaria; prestamo.multa = multa; usuario.agregarMulta(multa);

_registrarOperacion('Multa aplicada: \$${multa.toStringAsFixed(2)} a ${usuario.nombre} }

// Marcar como devuelto prestamo.marcarDevuelto(); material.cambiarEstado(EstadoMaterial.disponible); _registrarOperacion('Material devuelto: ${material.titulo} por ${usuario.nombre} (${pres

return true; }

// Renovar préstamo bool renovarPrestamo(String prestamoId) { Prestamo? prestamo = _prestamos[prestamoId];

if (prestamo == null) { _registrarOperacion('Error: Préstamo $prestamoId no encontrado');

return false; } Usuario? usuario = _usuarios[prestamo.usuarioId]; Material? material = _materiales[prestamo.materialId];

if (usuario == null || material == null) { _registrarOperacion('Error: Usuario o material no encontrado para préstamo $prestamoId

return false; }

// Verificar si se puede renovar if (!material.esRenovable) { _registrarOperacion('Error: Material ${material.titulo} no es renovable');

return false; }

if (prestamo.renovaciones >= 2) { _registrarOperacion('Error: Préstamo $prestamoId ya ha sido renovado el máximo de vece

return false; }

if (prestamo.estaVencido) { _registrarOperacion('Error: No se puede renovar un préstamo vencido');

return false; }

// Renovar prestamo.renovar(usuario.diasRenovacion); _registrarOperacion('Préstamo renovado: ${material.titulo} para ${usuario.nombre} (${pre

return true; }

// Buscar materiales

List<Material> buscarMateriales({ String? titulo, String? autor, TipoMaterial? tipo, EstadoMaterial? estado, }) {

return _materiales.values.where((material) { bool coincide = true;

if (titulo != null) { coincide = coincide && material.titulo.toLowerCase().contains(titulo.toLowerCase()) }

if (autor != null) { coincide = coincide && material.autor.toLowerCase().contains(autor.toLowerCase()); }

if (tipo != null) { coincide = coincide && material.tipo == tipo; }

if (estado != null) { coincide = coincide && material.estado == estado; }

return coincide; }).toList(); }

// Buscar usuarios List<Usuario> buscarUsuarios({ String? nombre, TipoUsuario? tipo, bool? activo, }) {

return _usuarios.values.where((usuario) { bool coincide = true;

if (nombre != null) { coincide = coincide && usuario.nombre.toLowerCase().contains(nombre.toLowerCase()); }

if (tipo != null) { coincide = coincide && usuario.tipo == tipo; }

if (activo != null) { coincide = coincide && usuario.activo == activo; }

return coincide; }).toList();

}

// Obtener préstamos de un usuario List<Prestamo> obtenerPrestamosUsuario(String usuarioId, {EstadoPrestamo? estado}) {

return _prestamos.values.where((prestamo) { bool coincide = prestamo.usuarioId == usuarioId;

if (estado != null) { coincide = coincide && prestamo.estado == estado; }

return coincide; }).toList(); }

// Obtener préstamos vencidos List<Prestamo> obtenerPrestamosVencidos() {

return _prestamos.values.where((prestamo) => prestamo.estaVencido).toList(); }

// Generar reporte de biblioteca void generarReporteBiblioteca() { print('=== REPORTE DE BIBLIOTECA ==='); print('Fecha: ${DateTime.now().toString().substring(0, 19)}'); print('');

// Estadísticas generales print('ESTADÍSTICAS GENERALES:'); print('- Total de materiales: ${_materiales.length}'); print('- Total de usuarios: ${_usuarios.length}'); print('- Total de préstamos: ${_prestamos.length}'); print('');

// Materiales por tipo Map<TipoMaterial, int> materialesPorTipo = {}; for (Material material in _materiales.values) { materialesPorTipo[material.tipo] = (materialesPorTipo[material.tipo] ?? 0) + 1; } print('MATERIALES POR TIPO:'); for (TipoMaterial tipo in TipoMaterial.values) { int cantidad = materialesPorTipo[tipo] ?? 0; print('- ${tipo.name}: $cantidad'); } print('');

// Usuarios por tipo Map<TipoUsuario, int> usuariosPorTipo = {}; for (Usuario usuario in _usuarios.values) { usuariosPorTipo[usuario.tipo] = (usuariosPorTipo[usuario.tipo] ?? 0) + 1; }

print('USUARIOS POR TIPO:'); for (TipoUsuario tipo in TipoUsuario.values) { int cantidad = usuariosPorTipo[tipo] ?? 0; print('- ${tipo.name}: $cantidad'); } print('');

// Préstamos activos List<Prestamo> prestamosActivos = _prestamos.values .where((p) => p.estado == EstadoPrestamo.activo || p.estado == EstadoPrestamo.renova .toList(); print('PRÉSTAMOS ACTIVOS: ${prestamosActivos.length}');

// Préstamos vencidos List<Prestamo> prestamosVencidos = obtenerPrestamosVencidos(); print('PRÉSTAMOS VENCIDOS: ${prestamosVencidos.length}');

if (prestamosVencidos.isNotEmpty) { print('

PRÉSTAMOS VENCIDOS:'); for (Prestamo prestamo in prestamosVencidos) { Usuario? usuario = _usuarios[prestamo.usuarioId]; Material? material = _materiales[prestamo.materialId]; print('- ${usuario?.nombre}: ${material?.titulo} (${prestamo.diasRetraso} días)'); } } print('');

// Usuarios con multas List<Usuario> usuariosConMultas = _usuarios.values.where((u) => u.multas > 0).toList(); if (usuariosConMultas.isNotEmpty) { print('USUARIOS CON MULTAS:'); for (Usuario usuario in usuariosConMultas) { print('- ${usuario.nombre}: \$${usuario.multas.toStringAsFixed(2)}'); } } }

// Registrar operación en historial void _registrarOperacion(String operacion) { String timestamp = DateTime.now().toString().substring(0, 19); _historialOperaciones.add('[$timestamp] $operacion');

// Mantener solo las últimas 100 operaciones if (_historialOperaciones.length > 100) { _historialOperaciones.removeAt(0); } }

// Mostrar historial void mostrarHistorial({int ultimas = 10}) { print('=== HISTORIAL DE OPERACIONES ===');

int inicio = math.max(0, _historialOperaciones.length - ultimas); List<String> operacionesRecientes = _historialOperaciones.sublist(inicio);

for (String operacion in operacionesRecientes) { print(operacion); } } }

void ejercicio7() { SistemaBiblioteca biblioteca = SistemaBiblioteca(); print('=== CONFIGURACIÓN INICIAL DE LA BIBLIOTECA ===');

// Registrar materiales biblioteca.registrarMaterial(Libro( id: 'LIB001', titulo: 'Dart Programming Language', autor: 'Gilad Bracha', isbn: '978-0321927705', editorial: 'Addison-Wesley', numeroPaginas: 240, categoria: 'Programación', )); biblioteca.registrarMaterial(Libro( id: 'LIB002', titulo: 'Flutter in Action', autor: 'Eric Windmill', isbn: '978-1617296147', editorial: 'Manning', numeroPaginas: 368, categoria: 'Desarrollo Móvil', )); biblioteca.registrarMaterial(Revista( id: 'REV001', titulo: 'IEEE Computer', autor: 'IEEE', numeroEdicion: 202401, fechaPublicacion: DateTime(2024, 1, 1), periodicidad: 'Mensual', )); biblioteca.registrarMaterial(DVD( id: 'DVD001', titulo: 'The Social Network', autor: 'David Fincher', duracionMinutos: 120, genero: 'Drama', clasificacion: 'PG-13',

));

// Registrar usuarios biblioteca.registrarUsuario(Estudiante( id: 'EST001', nombre: 'Ana García', email: 'ana.garcia@universidad.edu', carrera: 'Ingeniería en Sistemas', semestre: 6, )); biblioteca.registrarUsuario(Profesor( id: 'PROF001', nombre: 'Dr. Carlos Mendoza', email: 'carlos.mendoza@universidad.edu', departamento: 'Ciencias de la Computación', especialidad: 'Ingeniería de Software', )); print('\n=== OPERACIONES DE PRÉSTAMO ===');

// Realizar préstamos String? prestamo1 = biblioteca.realizarPrestamo('EST001', 'LIB001'); String? prestamo2 = biblioteca.realizarPrestamo('EST001', 'REV001'); String? prestamo3 = biblioteca.realizarPrestamo('PROF001', 'LIB002'); String? prestamo4 = biblioteca.realizarPrestamo('PROF001', 'DVD001'); print('\n=== BÚSQUEDAS ===');

// Buscar materiales print('Libros disponibles:'); List<Material> librosDisponibles = biblioteca.buscarMateriales( tipo: TipoMaterial.libro, estado: EstadoMaterial.disponible, );

for (Material material in librosDisponibles) { print('- ${material.titulo} por ${material.autor}'); }

// Buscar préstamos de usuario print('\nPréstamos activos de Ana García:'); List<Prestamo> prestamosAna = biblioteca.obtenerPrestamosUsuario(

'EST001', estado: EstadoPrestamo.activo, );

for (Prestamo prestamo in prestamosAna) { Material? material = biblioteca._materiales[prestamo.materialId]; print('- ${material?.titulo} (vence: ${prestamo.fechaVencimiento.toString().substring(0, } print('\n=== RENOVACIONES ===');

// Intentar renovar préstamos if (prestamo1 != null) { bool renovado = biblioteca.renovarPrestamo(prestamo1); print('Renovación de préstamo $prestamo1: ${renovado ? "exitosa" : "fallida"}'); }

if (prestamo2 != null) { bool renovado = biblioteca.renovarPrestamo(prestamo2); print('Renovación de préstamo $prestamo2: ${renovado ? "exitosa" : "fallida"}'); } print('\n=== DEVOLUCIONES ===');

// Devolver algunos materiales if (prestamo2 != null) { bool devuelto = biblioteca.devolverMaterial(prestamo2); print('Devolución de préstamo $prestamo2: ${devuelto ? "exitosa" : "fallida"}'); } print('\n=== REPORTES ==='); biblioteca.generarReporteBiblioteca(); print('\n'); biblioteca.mostrarHistorial(); }

Explicación: Este ejercicio demuestra un sistema complejo que utiliza herencia, polimorfismo, enums, y manejo avanzado de colecciones. Incluye validaciones de negocio, cálculo de multas, y generación de reportes. Es un ejemplo práctico de cómo las variables y tipos de Dart se combinan en aplicaciones del mundo real.

#### 16.2 Ejercicios de patrones de diseño

Ejercicio 8: Sistema de Notificaciones con Observer Pattern

Problema: Implementa un sistema de notificaciones que permita a diferentes componentes suscribirse a eventos específicos. El sistema debe soportar múltiples tipos de eventos, filtrado de notificaciones, y diferentes canales de entrega (email, SMS, push notifications).

Pistas:

• Implementa el patrón Observer de manera genérica

• Usa enums para tipos de eventos y canales

• Implementa filtros usando funciones como variables

• Maneja prioridades y configuraciones de usuario

Solución:

// Enumeraciones para el sistema de notificaciones enum TipoEvento { usuarioRegistrado, pedidoCreado, pedidoEnviado, pedidoEntregado, pagoRecibido, errorSistema, mantenimientoProgramado }

enum CanalNotificacion { email, sms, push, inApp }

enum PrioridadNotificacion { baja, media, alta, critica }

// Clase base para eventos abstract class Evento {

final String id; final TipoEvento tipo; final DateTime timestamp; final PrioridadNotificacion prioridad; final Map<String, dynamic> datos; Evento({ required this.id, required this.tipo, DateTime? timestamp, this.prioridad = PrioridadNotificacion.media, Map<String, dynamic>? datos, }) : timestamp = timestamp ?? DateTime.now(), datos = datos ?? {}; Map<String, dynamic> toMap() {

return {

'id': id, 'tipo': tipo.name, 'timestamp': timestamp.toIso8601String(), 'prioridad': prioridad.name, 'datos': datos, }; } }

// Implementaciones específicas de eventos class EventoUsuario extends Evento {

final String usuarioId; final String nombreUsuario; final String email;

EventoUsuario({ required String id, required TipoEvento tipo, required this.usuarioId, required this.nombreUsuario, required this.email, DateTime? timestamp, PrioridadNotificacion prioridad = PrioridadNotificacion.media, Map<String, dynamic>? datosAdicionales, }) : super( id: id, tipo: tipo, timestamp: timestamp, prioridad: prioridad, datos: {

'usuarioId': usuarioId, 'nombreUsuario': nombreUsuario, 'email': email, ...?datosAdicionales, }, ); }

class EventoPedido extends Evento {

final String pedidoId; final String usuarioId; final double monto; final String estado; EventoPedido({ required String id, required TipoEvento tipo, required this.pedidoId, required this.usuarioId, required this.monto, required this.estado, DateTime? timestamp, PrioridadNotificacion prioridad = PrioridadNotificacion.media, Map<String, dynamic>? datosAdicionales, }) : super( id: id, tipo: tipo, timestamp: timestamp, prioridad: prioridad, datos: {

'pedidoId': pedidoId, 'usuarioId': usuarioId, 'monto': monto, 'estado': estado, ...?datosAdicionales, }, );

}

class EventoSistema extends Evento {

final String modulo; final String descripcion; final String? stackTrace; EventoSistema({ required String id, required TipoEvento tipo, required this.modulo, required this.descripcion,

this.stackTrace, DateTime? timestamp, PrioridadNotificacion prioridad = PrioridadNotificacion.alta, Map<String, dynamic>? datosAdicionales, }) : super( id: id, tipo: tipo, timestamp: timestamp, prioridad: prioridad, datos: {

'modulo': modulo, 'descripcion': descripcion, 'stackTrace': stackTrace, ...?datosAdicionales, }, ); }

// Interfaz para observadores de eventos abstract class ObservadorEvento { String get id; String get nombre; Set<TipoEvento> get tiposInteres; Set<CanalNotificacion> get canalesPreferidos; PrioridadNotificacion get prioridadMinima;

void recibirNotificacion(Evento evento, String mensaje, CanalNotificacion canal); bool debeRecibirEvento(Evento evento); }

// Configuración de notificaciones para usuarios class ConfiguracionNotificacion {

final String usuarioId; final Map<TipoEvento, bool> eventosHabilitados; final Map<CanalNotificacion, bool> canalesHabilitados; final PrioridadNotificacion prioridadMinima; final Map<TipoEvento, Set<CanalNotificacion>> canalesPorEvento; ConfiguracionNotificacion({ required this.usuarioId,

Map<TipoEvento, bool>? eventosHabilitados, Map<CanalNotificacion, bool>? canalesHabilitados, this.prioridadMinima = PrioridadNotificacion.baja, Map<TipoEvento, Set<CanalNotificacion>>? canalesPorEvento, }) : eventosHabilitados = eventosHabilitados ?? {for (TipoEvento tipo in TipoEvento.values) tipo: true}, canalesHabilitados = canalesHabilitados ?? {for (CanalNotificacion canal in CanalNotificacion.values) canal: true}, canalesPorEvento = canalesPorEvento ?? {}; bool estaEventoHabilitado(TipoEvento tipo) {

return eventosHabilitados[tipo] ?? false; } bool estaCanalHabilitado(CanalNotificacion canal) {

return canalesHabilitados[canal] ?? false; } Set<CanalNotificacion> obtenerCanalesParaEvento(TipoEvento tipo) { Set<CanalNotificacion> canalesEspecificos = canalesPorEvento[tipo] ?? {}; if (canalesEspecificos.isNotEmpty) {

return canalesEspecificos.where((canal) => estaCanalHabilitado(canal)).toSet(); }

// Si no hay configuración específica, usar todos los canales habilitados return canalesHabilitados.entries .where((entry) => entry.value) .map((entry) => entry.key) .toSet(); } }

// Implementación de observador para usuarios class ObservadorUsuario implements ObservadorEvento {

@override final String id;

@override final String nombre;

final String email; final String? telefono; final ConfiguracionNotificacion configuracion; ObservadorUsuario({ required this.id, required this.nombre, required this.email,

this.telefono, required this.configuracion, });

@override Set<TipoEvento> get tiposInteres {

return configuracion.eventosHabilitados.entries .where((entry) => entry.value) .map((entry) => entry.key) .toSet(); }

@override Set<CanalNotificacion> get canalesPreferidos {

return configuracion.canalesHabilitados.entries .where((entry) => entry.value) .map((entry) => entry.key) .toSet(); }

@override PrioridadNotificacion get prioridadMinima => configuracion.prioridadMinima;

@override bool debeRecibirEvento(Evento evento) {

// Verificar si el tipo de evento está habilitado if (!configuracion.estaEventoHabilitado(evento.tipo)) {

return false; }

// Verificar prioridad mínima if (evento.prioridad.index < prioridadMinima.index) {

return false; }

// Verificar si hay al menos un canal disponible Set<CanalNotificacion> canalesDisponibles = configuracion.obtenerCanalesParaEvento(event return canalesDisponibles.isNotEmpty; }

@override void recibirNotificacion(Evento evento, String mensaje, CanalNotificacion canal) { String timestamp = DateTime.now().toString().substring(0, 19); print('[$timestamp]

$nombre recibió notificación por ${canal.name}:'); print(' Evento: ${evento.tipo.name} (${evento.prioridad.name})'); print(' Mensaje: $mensaje');

// Simular entrega según el canal switch (canal) {

case CanalNotificacion.email: print('

Enviado a: $email'); break; case CanalNotificacion.sms:

if (telefono != null) { print('

Enviado a: $telefono'); } else {

print('

No hay número de teléfono configurado'); }

break; case CanalNotificacion.push: print('

Notificación push enviada'); break; case CanalNotificacion.inApp: print('

Notificación in-app mostrada'); break; } print(''); } }

// Observador para administradores del sistema class ObservadorAdministrador implements ObservadorEvento {

@override final String id;

@override final String nombre;

final String email; final Set<String> modulosInteres; ObservadorAdministrador({ required this.id, required this.nombre, required this.email, Set<String>? modulosInteres, }) : modulosInteres = modulosInteres ?? {};

@override Set<TipoEvento> get tiposInteres => { TipoEvento.errorSistema, TipoEvento.mantenimientoProgramado, };

@override Set<CanalNotificacion> get canalesPreferidos => { CanalNotificacion.email, CanalNotificacion.push, };

@override PrioridadNotificacion get prioridadMinima => PrioridadNotificacion.media;

@override bool debeRecibirEvento(Evento evento) {

// Solo eventos del sistema if (!tiposInteres.contains(evento.tipo)) {

return false;

}

// Verificar prioridad if (evento.prioridad.index < prioridadMinima.index) {

return false; }

// Si hay módulos de interés específicos, verificar if (modulosInteres.isNotEmpty && evento is EventoSistema) {

return modulosInteres.contains(evento.modulo); }

return true; }

@override void recibirNotificacion(Evento evento, String mensaje, CanalNotificacion canal) { String timestamp = DateTime.now().toString().substring(0, 19); print('[$timestamp]

ADMIN $nombre recibió alerta por ${canal.name}:'); print(' Evento: ${evento.tipo.name} (${evento.prioridad.name})'); print(' Mensaje: $mensaje'); print('

Enviado a: $email'); print(''); } }

// Generador de mensajes de notificación class GeneradorMensajes {

static final Map<TipoEvento, String Function(Evento)> _plantillas = { TipoEvento.usuarioRegistrado: (evento) {

return 'Bienvenido ${evento.datos['nombreUsuario']}! Tu cuenta ha sido creada exitosam }, TipoEvento.pedidoCreado: (evento) {

return 'Tu pedido #${evento.datos['pedidoId']} por \$${evento.datos['monto']} ha sido }, TipoEvento.pedidoEnviado: (evento) {

return 'Tu pedido #${evento.datos['pedidoId']} ha sido enviado y está en camino.'; }, TipoEvento.pedidoEntregado: (evento) {

return 'Tu pedido #${evento.datos['pedidoId']} ha sido entregado exitosamente.'; }, TipoEvento.pagoRecibido: (evento) {

return 'Hemos recibido tu pago de \$${evento.datos['monto']} para el pedido #${evento }, TipoEvento.errorSistema: (evento) {

return 'Error en módulo ${evento.datos['modulo']}: ${evento.datos['descripcion']}'; }, TipoEvento.mantenimientoProgramado: (evento) {

return 'Mantenimiento programado en módulo ${evento.datos['modulo']}: ${evento.datos[ }, };

static String generarMensaje(Evento evento) {

var generador = _plantillas[evento.tipo]; if (generador != null) {

return generador(evento); }

return 'Evento ${evento.tipo.name} ocurrido a las ${evento.timestamp}'; } }

// Sistema principal de notificaciones class SistemaNotificaciones {

final Map<String, ObservadorEvento> _observadores = {}; final List<Evento> _historialEventos = []; final Map<String, int> _contadoresEvento = {};

// Estadísticas int _eventosPublicados = 0; int _notificacionesEnviadas = 0;

// Registrar observador void registrarObservador(ObservadorEvento observador) { _observadores[observador.id] = observador; print('

Observador registrado: ${observador.nombre} (${observador.id})'); }

// Desregistrar observador void desregistrarObservador(String observadorId) { ObservadorEvento? observador = _observadores.remove(observadorId);

if (observador != null) { print('

Observador desregistrado: ${observador.nombre} (${observador.id})'); } }

// Publicar evento void publicarEvento(Evento evento) { _historialEventos.add(evento); _eventosPublicados++;

// Actualizar contador para este tipo de evento String tipoEvento = evento.tipo.name; _contadoresEvento[tipoEvento] = (_contadoresEvento[tipoEvento] ?? 0) + 1; print('

Evento publicado: ${evento.tipo.name} (${evento.id})');

// Generar mensaje String mensaje = GeneradorMensajes.generarMensaje(evento);

// Notificar a observadores interesados List<ObservadorEvento> observadoresNotificados = [];

for (ObservadorEvento observador in _observadores.values) {

if (observador.debeRecibirEvento(evento)) {

// Determinar canales para este observador y evento Set<CanalNotificacion> canales;

if (observador is ObservadorUsuario) { canales = observador.configuracion.obtenerCanalesParaEvento(evento.tipo); } else { canales = observador.canalesPreferidos; }

// Enviar notificación por cada canal for (CanalNotificacion canal in canales) { observador.recibirNotificacion(evento, mensaje, canal); _notificacionesEnviadas++; } observadoresNotificados.add(observador); } } print('

Notificado a ${observadoresNotificados.length} observadores'); print(''); }

// Obtener estadísticas Map<String, dynamic> obtenerEstadisticas() {

return {

'eventosPublicados': _eventosPublicados, 'notificacionesEnviadas': _notificacionesEnviadas, 'observadoresRegistrados': _observadores.length, 'tiposEventoPublicados': _contadoresEvento.length, 'contadoresPorTipo': Map.from(_contadoresEvento), 'promedioNotificacionesPorEvento': _eventosPublicados > 0 ? (_notificacionesEnviadas / _eventosPublicados).toStringAsFixed(2) : '0', }; }

// Generar reporte void generarReporte() { print('=== REPORTE DEL SISTEMA DE NOTIFICACIONES ==='); Map<String, dynamic> stats = obtenerEstadisticas(); print('Estadísticas generales:'); print('- Eventos publicados: ${stats['eventosPublicados']}'); print('- Notificaciones enviadas: ${stats['notificacionesEnviadas']}'); print('- Observadores registrados: ${stats['observadoresRegistrados']}'); print('- Promedio notificaciones por evento: ${stats['promedioNotificacionesPorEvento']} print(''); print('Eventos por tipo:'); Map<String, int> contadores = stats['contadoresPorTipo'];

for (String tipo in contadores.keys) { print('- $tipo: ${contadores[tipo]}'); } print(''); print('Observadores registrados:'); for (ObservadorEvento observador in _observadores.values) { print('- ${observador.nombre} (${observador.id})'); print(' Tipos de interés: ${observador.tiposInteres.map((t) => t.name).join(', ')}'); print(' Canales preferidos: ${observador.canalesPreferidos.map((c) => c.name).join(', } }

// Limpiar historial antiguo void limpiarHistorial({int mantenerUltimos = 100}) {

if (_historialEventos.length > mantenerUltimos) { int eliminar = _historialEventos.length - mantenerUltimos; _historialEventos.removeRange(0, eliminar); print('

Historial limpiado: eliminados $eliminar eventos antiguos'); } } }

void ejercicio8() { SistemaNotificaciones sistema = SistemaNotificaciones(); print('=== CONFIGURACIÓN DEL SISTEMA DE NOTIFICACIONES ===');

// Crear configuraciones de usuario ConfiguracionNotificacion configAna = ConfiguracionNotificacion( usuarioId: 'user001', eventosHabilitados: { TipoEvento.pedidoCreado: true, TipoEvento.pedidoEnviado: true, TipoEvento.pedidoEntregado: true, TipoEvento.pagoRecibido: true, TipoEvento.usuarioRegistrado: false, TipoEvento.errorSistema: false, TipoEvento.mantenimientoProgramado: false, }, canalesHabilitados: { CanalNotificacion.email: true, CanalNotificacion.sms: true, CanalNotificacion.push: true, CanalNotificacion.inApp: true, }, prioridadMinima: PrioridadNotificacion.baja, ); ConfiguracionNotificacion configCarlos = ConfiguracionNotificacion( usuarioId: 'user002', eventosHabilitados: {

TipoEvento.pedidoCreado: true, TipoEvento.pedidoEnviado: false, // No quiere notificaciones de envío TipoEvento.pedidoEntregado: true, TipoEvento.pagoRecibido: true, TipoEvento.usuarioRegistrado: false, TipoEvento.errorSistema: false, TipoEvento.mantenimientoProgramado: false, }, canalesHabilitados: { CanalNotificacion.email: true, CanalNotificacion.sms: false, // No quiere SMS CanalNotificacion.push: true, CanalNotificacion.inApp: false, }, prioridadMinima: PrioridadNotificacion.media, );

// Registrar observadores sistema.registrarObservador(ObservadorUsuario( id: 'user001', nombre: 'Ana García', email: 'ana@ejemplo.com', telefono: '+34 123 456 789', configuracion: configAna, )); sistema.registrarObservador(ObservadorUsuario( id: 'user002', nombre: 'Carlos Mendoza', email: 'carlos@ejemplo.com', telefono: '+34 987 654 321', configuracion: configCarlos, )); sistema.registrarObservador(ObservadorAdministrador( id: 'admin001', nombre: 'Admin Sistema', email: 'admin@empresa.com', modulosInteres: {'pagos', 'pedidos', 'usuarios'}, )); print('\n=== PUBLICACIÓN DE EVENTOS ===');

// Publicar eventos de diferentes tipos sistema.publicarEvento(EventoUsuario( id: 'evt001', tipo: TipoEvento.usuarioRegistrado, usuarioId: 'user003', nombreUsuario: 'Luis Martín', email: 'luis@ejemplo.com', prioridad: PrioridadNotificacion.baja, ));

sistema.publicarEvento(EventoPedido( id: 'evt002', tipo: TipoEvento.pedidoCreado, pedidoId: 'PED001', usuarioId: 'user001', monto: 299.99, estado: 'creado', prioridad: PrioridadNotificacion.media, )); sistema.publicarEvento(EventoPedido( id: 'evt003', tipo: TipoEvento.pedidoEnviado, pedidoId: 'PED001', usuarioId: 'user001', monto: 299.99, estado: 'enviado', prioridad: PrioridadNotificacion.media, )); sistema.publicarEvento(EventoPedido( id: 'evt004', tipo: TipoEvento.pedidoCreado, pedidoId: 'PED002', usuarioId: 'user002', monto: 149.50, estado: 'creado', prioridad: PrioridadNotificacion.media, )); sistema.publicarEvento(EventoSistema( id: 'evt005', tipo: TipoEvento.errorSistema, modulo: 'pagos', descripcion: 'Error de conexión con gateway de pagos', prioridad: PrioridadNotificacion.alta, )); sistema.publicarEvento(EventoPedido( id: 'evt006', tipo: TipoEvento.pedidoEntregado, pedidoId: 'PED001', usuarioId: 'user001', monto: 299.99, estado: 'entregado', prioridad: PrioridadNotificacion.media, )); print('=== REPORTE FINAL ==='); sistema.generarReporte(); }

Explicación: Este ejercicio implementa el patrón Observer de manera robusta, demostrando el uso de interfaces, enums, configuraciones complejas, y manejo de eventos. Muestra cómo las variables pueden almacenar funciones, configuraciones, y estados complejos en sistemas de notificaciones reales.

Los ejercicios intermedios proporcionan una comprensión más profunda de cómo las variables de Dart se integran en sistemas complejos y patrones de diseño avanzados. Estos ejercicios preparan para el desarrollo de aplicaciones empresariales y sistemas distribuidos donde la gestión efectiva de variables y estado es crucial para el éxito del proyecto.

<a id="capitulo-17-ejercicios-avanzados"></a>
### Capítulo 17: Ejercicios avanzados

#### 17.1 Ejercicio de sistema completo

Ejercicio 9: Sistema de Comercio Electrónico Completo

Problema: Desarrolla un sistema completo de comercio electrónico que integre todos los conceptos aprendidos sobre variables en Dart. El sistema debe incluir gestión de productos, usuarios, carritos de compra, pedidos, inventario, y reportes analíticos.

Solución Resumida:

// Sistema completo que integra todos los conceptos del manual class SistemaComercioElectronico {

// Variables de estado del sistema final Map<String, Producto> _productos = {}; final Map<String, Usuario> _usuarios = {}; final Map<String, Pedido> _pedidos = {}; final Map<String, CarritoCompra> _carritos = {};

// Variables de configuración late final ConfiguracionSistema _configuracion;

// Variables de estadísticas final EstadisticasVentas _estadisticas = EstadisticasVentas();

// Variables de eventos y notificaciones final SistemaNotificaciones _notificaciones = SistemaNotificaciones();

// Constructor que inicializa el sistema SistemaComercioElectronico() { _configuracion = ConfiguracionSistema(); _inicializarSistema(); }

void _inicializarSistema() {

// Configuración inicial del sistema

print('

Inicializando Sistema de Comercio Electrónico...');

// Cargar configuración _configuracion.cargarConfiguracion();

// Inicializar subsistemas _notificaciones.inicializar(); _estadisticas.inicializar(); print('

Sistema inicializado correctamente'); }

// Métodos principales del sistema String registrarProducto(Producto producto) { /* implementación */ } String registrarUsuario(Usuario usuario) { /* implementación */ } String crearPedido(String usuarioId, List<ItemPedido> items) { /* implementación */ }

// Métodos de análisis y reportes void generarReporteCompleto() { print('=== REPORTE COMPLETO DEL SISTEMA ===');

// Estadísticas generales _estadisticas.generarReporte();

// Estado del inventario _generarReporteInventario();

// Análisis de usuarios _generarReporteUsuarios();

// Tendencias de ventas _generarReporteTendencias(); }

void _generarReporteInventario() { /* implementación detallada */ } void _generarReporteUsuarios() { /* implementación detallada */ } void _generarReporteTendencias() { /* implementación detallada */ } }

Explicación: Este ejercicio final integra todos los conceptos del manual: tipos de variables, null safety, colecciones, clases, herencia, patrones de diseño, gestión de estado, y optimización de rendimiento.

<a id="parte-v-conclusiones-y-referencias"></a>
## Parte V: Conclusiones y referencias

<a id="capitulo-18-mejores-practicas-y-recomendaciones"></a>
### Capítulo 18: Mejores prácticas y recomendaciones

#### 18.1 Resumen de mejores prácticas

A lo largo de este manual, hemos explorado las variables en Dart desde los conceptos más básicos hasta implementaciones avanzadas en sistemas complejos. Las siguientes son las mejores prácticas más importantes que todo desarrollador Dart debe seguir:

Declaración y Nomenclatura:

• Usa nombres descriptivos y significativos para las variables

• Sigue las convenciones de nomenclatura de Dart (camelCase para variables, PascalCase para clases)

• Prefiere tipos explícitos cuando mejoren la legibilidad

• Usa var solo cuando el tipo sea obvio por el contexto

• Marca variables privadas con guión bajo (_) cuando sea apropiado

Null Safety:

• Abraza null safety como una característica de seguridad, no como una restricción

• Usa tipos nullable (?) solo cuando sea realmente necesario

• Prefiere valores por defecto sobre tipos nullable cuando sea posible

• Usa operadores null-aware (??, ?., ?..) para código más limpio

• Valida entradas y maneja casos null explícitamente

Inmutabilidad:

• Prefiere final sobre variables mutables cuando sea posible

• Usa const para valores conocidos en tiempo de compilación

• Considera la inmutabilidad profunda para estructuras de datos complejas

• Usa late solo cuando la inicialización inmediata no sea posible

Colecciones:

• Elige el tipo de colección apropiado para cada caso de uso

• Usa List para secuencias ordenadas, Set para unicidad, Map para asociaciones clave-valor

• Prefiere colecciones inmutables cuando no necesites modificación

• Usa métodos funcionales (map, where, fold) para transformaciones de datos

Rendimiento:

• Evita crear variables innecesarias en bucles

• Usa late con cuidado en código crítico de rendimiento

• Prefiere tipos específicos sobre dynamic para mejor optimización

• Considera el costo de verificaciones null en código intensivo

#### 18.2 Patrones comunes a evitar

Anti-patrones con Variables:

• Usar dynamic como escape fácil en lugar de diseñar tipos apropiados

• Crear variables globales mutables sin control de acceso

• Ignorar null safety usando ! sin validación apropiada

• Usar late innecesariamente cuando la inicialización inmediata es posible

• Crear cadenas de variables dependientes que son difíciles de mantener

Problemas de Diseño:

• Variables con responsabilidades múltiples o poco claras

• Estado mutable compartido sin sincronización apropiada

• Variables que violan el principio de responsabilidad única

• Dependencias circulares entre variables y objetos

• Falta de validación en setters y constructores

#### 18.3 Evolución y futuro

Dart continúa evolucionando, y las variables y tipos seguirán mejorando. Algunas tendencias y características futuras a considerar:

Tendencias Actuales:

• Mayor énfasis en null safety y seguridad de tipos

• Mejoras en inferencia de tipos y análisis estático

• Optimizaciones de rendimiento en el manejo de variables

• Mejor integración con herramientas de desarrollo

Preparación para el Futuro:

• Mantente actualizado con las versiones de Dart

• Adopta nuevas características de manera gradual

• Participa en la comunidad Dart para influir en el desarrollo

• Práctica con proyectos reales para aplicar conceptos avanzados

<a id="capitulo-19-conclusiones"></a>
### Capítulo 19: Conclusiones

#### 19.1 Recapitulación del aprendizaje

Este manual ha cubierto exhaustivamente el tema de variables en Dart, desde los fundamentos básicos hasta aplicaciones avanzadas en sistemas complejos. Hemos explorado:

Fundamentos Sólidos: Los tipos básicos de Dart, declaración de variables, null safety, y las diferencias entre var , final , y const proporcionan la base para todo desarrollo en Dart.

Tipos Avanzados: El sistema de tipos de Dart, incluyendo colecciones, tipos especiales como

dynamic y Never , y el modificador late , ofrecen flexibilidad y poder expresivo.

Aplicaciones Prácticas: Los patrones de uso común, integración con Flutter, y técnicas de optimización demuestran cómo aplicar estos conceptos en aplicaciones reales.

Ejercicios Progresivos: Los ejercicios básicos, intermedios y avanzados proporcionan práctica hands-on que refuerza el aprendizaje teórico.

#### 19.2 Importancia de las variables en el desarrollo

Las variables son mucho más que simples contenedores de datos. En Dart, representan:

Expresividad: Un sistema de tipos rico que permite expresar intenciones claramente Seguridad: Null safety y verificación de tipos que previenen errores comunes Rendimiento: Optimizaciones del compilador basadas en información de tipos Mantenibilidad: Código más legible y fácil de refactorizar

#### 19.3 Próximos pasos

Para continuar tu desarrollo como programador Dart:

1. Práctica Regularmente: Implementa los ejercicios de este manual y crea variaciones propias

2. Explora Flutter: Aplica estos conceptos en desarrollo de aplicaciones móviles

3. Contribuye a Proyectos: Participa en proyectos open source para ganar experiencia real

4. Mantente Actualizado: Sigue las actualizaciones de Dart y adopta nuevas características

5. Enseña a Otros: Compartir conocimiento refuerza tu propio aprendizaje

<a id="referencias-y-recursos-adicionales"></a>
### Referencias y recursos adicionales

Documentación Oficial

1. Dart Language Tour - Guía oficial del lenguaje Dart

2. Dart API Reference - Documentación completa de la API de Dart

3. Effective Dart - Guías de estilo y mejores prácticas

4. Dart Null Safety - Documentación sobre null safety

Flutter y Desarrollo Móvil

1. Flutter Documentation - Documentación oficial de Flutter

2. Flutter Widget Catalog - Catálogo de widgets de Flutter

3. Flutter Cookbook - Recetas y ejemplos prácticos

Recursos de Aprendizaje

1. DartPad - Editor online para experimentar con Dart

2. Dart Code Lab - Laboratorios de código interactivos

3. Dart Packages - Repositorio oficial de paquetes Dart

Comunidad y Soporte

1. Dart GitHub Repository - Código fuente y issues de Dart

2. Flutter GitHub Repository - Código fuente de Flutter

3. Dart and Flutter Community - Canales de comunicación de la comunidad

4. Stack Overflow Dart Tag - Preguntas y respuestas sobre Dart

Libros y Recursos Avanzados

1. "Flutter in Action" por Eric Windmill - Libro completo sobre desarrollo Flutter

2. "Programming Flutter" por Carmine Zaccagnino - Guía avanzada de Flutter

3. "Dart Apprentice" por raywenderlich.com - Curso estructurado de Dart

4. "Flutter Apprentice" por raywenderlich.com - Curso completo de Flutter

<a id="sobre-el-autor"></a>
## Sobre el autor

Este manual fue creado por Manus AI, un asistente de inteligencia artificial especializado en desarrollo de software y educación técnica. Manus AI combina conocimiento profundo de programación con capacidades pedagógicas avanzadas para crear contenido educativo de alta calidad.

<a id="agradecimientos"></a>
## Agradecimientos

Agradecemos a la comunidad de Dart y Flutter por crear un ecosistema de desarrollo tan robusto y bien documentado. Este manual se basa en la excelente documentación oficial, las contribuciones de la comunidad, y años de experiencia colectiva en el desarrollo con Dart.

<a id="licencia-y-uso"></a>
## Licencia y uso

Este manual está diseñado para uso educativo y puede ser utilizado libremente para aprendizaje personal y enseñanza. Se alienta a los lectores a experimentar con los ejemplos, modificar los ejercicios, y adaptar el contenido a sus necesidades específicas de aprendizaje.

Manual Completo de Variables en Dart - Versión 1.0****Creado por Manus AI - 2024****Para más recursos y actualizaciones, visita la documentación oficial de Dart en dart.dev
