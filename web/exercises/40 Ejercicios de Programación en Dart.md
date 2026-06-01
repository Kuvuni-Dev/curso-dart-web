# 40 Ejercicios de Programación en Dart

**Autor:** Julián González
**Fecha:** 9 de junio de 2025

## Introducción

Dart es un lenguaje de programación moderno, orientado a objetos y optimizado para el desarrollo de aplicaciones cliente. Desarrollado por Google, Dart se ha convertido en la base del framework Flutter para el desarrollo de aplicaciones móviles multiplataforma. Este conjunto de 40 ejercicios está diseñado para llevarte desde los conceptos fundamentales hasta técnicas avanzadas de programación en Dart.

Los ejercicios están organizados en tres niveles de dificultad:

- **Básico (Ejercicios 1-15):** Variables, tipos de datos, operadores, control de flujo y funciones básicas
- **Intermedio (Ejercicios 16-30):** Colecciones, programación orientada a objetos, herencia y polimorfismo
- **Avanzado (Ejercicios 31-40):** Programación asíncrona, streams, manejo de errores y conceptos avanzados

Cada ejercicio incluye una descripción clara del problema, ejemplos de entrada y salida esperada, y sugerencias para la implementación. Se recomienda intentar resolver cada ejercicio antes de consultar las soluciones.

---

## Ejercicios Básicos (1-15)

### Ejercicio 1: Hola Mundo Personalizado
**Dificultad:** Muy Fácil  
**Tema:** Variables y salida básica

Crea un programa que solicite al usuario su nombre y edad, luego muestre un mensaje personalizado de bienvenida.

**Entrada esperada:**
```
Nombre: Ana
Edad: 25
```

**Salida esperada:**
```
¡Hola Ana! Tienes 25 años. ¡Bienvenida al mundo de Dart!
```

**Conceptos a practicar:**
- Declaración de variables
- Entrada de datos del usuario
- Interpolación de strings
- Función print()

---

### Ejercicio 2: Calculadora de Área de Círculo
**Dificultad:** Fácil  
**Tema:** Variables numéricas y operaciones matemáticas

Desarrolla un programa que calcule el área de un círculo dado su radio. Utiliza la fórmula: área = π × radio²

**Entrada esperada:**
```
Radio: 5.0
```

**Salida esperada:**
```
El área del círculo con radio 5.0 es: 78.54
```

**Conceptos a practicar:**
- Variables de tipo double
- Constantes (pi)
- Operaciones matemáticas
- Formateo de números decimales

---

### Ejercicio 3: Verificador de Números Pares e Impares
**Dificultad:** Fácil  
**Tema:** Operadores y condicionales

Crea un programa que determine si un número entero ingresado por el usuario es par o impar.

**Entrada esperada:**
```
Número: 17
```

**Salida esperada:**
```
El número 17 es impar.
```

**Conceptos a practicar:**
- Operador módulo (%)
- Estructuras condicionales (if-else)
- Operadores de comparación

---

### Ejercicio 4: Conversor de Temperatura
**Dificultad:** Fácil  
**Tema:** Operaciones matemáticas y funciones

Desarrolla un programa que convierta temperaturas entre Celsius, Fahrenheit y Kelvin. El usuario debe poder elegir la conversión deseada.

**Entrada esperada:**
```
Temperatura: 25
Convertir de: C (Celsius)
Convertir a: F (Fahrenheit)
```

**Salida esperada:**
```
25°C equivale a 77°F
```

**Conceptos a practicar:**
- Switch statements
- Funciones con parámetros
- Fórmulas de conversión matemática

---

### Ejercicio 5: Calculadora de IMC (Índice de Masa Corporal)
**Dificultad:** Fácil  
**Tema:** Variables, operaciones y condicionales

Crea un programa que calcule el IMC de una persona y determine su categoría según los estándares de la OMS.

**Entrada esperada:**
```
Peso (kg): 70
Altura (m): 1.75
```

**Salida esperada:**
```
Tu IMC es: 22.86
Categoría: Peso normal
```

**Conceptos a practicar:**
- Cálculos con decimales
- Rangos de condiciones
- Clasificación por categorías

---

### Ejercicio 6: Generador de Tabla de Multiplicar
**Dificultad:** Fácil  
**Tema:** Bucles y repetición

Desarrolla un programa que genere la tabla de multiplicar de un número dado del 1 al 10.

**Entrada esperada:**
```
Número: 7
```

**Salida esperada:**
```
Tabla de multiplicar del 7:
7 x 1 = 7
7 x 2 = 14
7 x 3 = 21
...
7 x 10 = 70
```

**Conceptos a practicar:**
- Bucles for
- Interpolación de strings
- Operaciones de multiplicación

---

### Ejercicio 7: Contador de Vocales
**Dificultad:** Fácil  
**Tema:** Strings y bucles

Crea un programa que cuente el número de vocales (a, e, i, o, u) en una cadena de texto ingresada por el usuario.

**Entrada esperada:**
```
Texto: "Programación en Dart"
```

**Salida esperada:**
```
El texto contiene 7 vocales.
```

**Conceptos a practicar:**
- Iteración sobre strings
- Métodos de string (toLowerCase)
- Contadores y acumuladores

---

### Ejercicio 8: Calculadora de Factorial
**Dificultad:** Fácil  
**Tema:** Recursión y bucles

Desarrolla un programa que calcule el factorial de un número entero positivo usando tanto iteración como recursión.

**Entrada esperada:**
```
Número: 5
```

**Salida esperada:**
```
El factorial de 5 es: 120
Calculado por iteración: 120
Calculado por recursión: 120
```

**Conceptos a practicar:**
- Funciones recursivas
- Bucles while
- Validación de entrada

---

### Ejercicio 9: Adivina el Número
**Dificultad:** Fácil  
**Tema:** Números aleatorios y bucles

Crea un juego donde el programa genere un número aleatorio entre 1 y 100, y el usuario debe adivinarlo. Proporciona pistas si el número es mayor o menor.

**Entrada esperada:**
```
Adivina el número (1-100): 50
Muy alto, intenta de nuevo: 25
Muy bajo, intenta de nuevo: 37
```

**Salida esperada:**
```
¡Correcto! El número era 37. Lo adivinaste en 3 intentos.
```

**Conceptos a practicar:**
- Clase Random
- Bucles while con condiciones
- Contadores de intentos

---

### Ejercicio 10: Validador de Contraseñas
**Dificultad:** Fácil  
**Tema:** Strings y validación

Desarrolla un programa que valide si una contraseña cumple con ciertos criterios: al menos 8 caracteres, contiene mayúsculas, minúsculas, números y símbolos especiales.

**Entrada esperada:**
```
Contraseña: "MiPass123!"
```

**Salida esperada:**
```
Contraseña válida: ✓
- Longitud mínima: ✓
- Contiene mayúsculas: ✓
- Contiene minúsculas: ✓
- Contiene números: ✓
- Contiene símbolos: ✓
```

**Conceptos a practicar:**
- Expresiones regulares básicas
- Métodos de string
- Validación de condiciones múltiples

---

### Ejercicio 11: Calculadora Básica con Funciones
**Dificultad:** Fácil  
**Tema:** Funciones y operaciones

Crea una calculadora que realice operaciones básicas (suma, resta, multiplicación, división) usando funciones separadas para cada operación.

**Entrada esperada:**
```
Primer número: 15
Operación (+, -, *, /): *
Segundo número: 3
```

**Salida esperada:**
```
15 * 3 = 45
```

**Conceptos a practicar:**
- Definición de funciones
- Parámetros y valores de retorno
- Manejo de división por cero

---

### Ejercicio 12: Conversor de Números Romanos
**Dificultad:** Medio  
**Tema:** Algoritmos y mapas

Desarrolla un programa que convierta números enteros (1-3999) a números romanos y viceversa.

**Entrada esperada:**
```
Número: 1994
```

**Salida esperada:**
```
1994 en números romanos es: MCMXCIV
```

**Conceptos a practicar:**
- Mapas (Map)
- Algoritmos de conversión
- Manejo de casos especiales

---

### Ejercicio 13: Generador de Secuencia Fibonacci
**Dificultad:** Medio  
**Tema:** Secuencias matemáticas

Crea un programa que genere los primeros n números de la secuencia de Fibonacci.

**Entrada esperada:**
```
Cantidad de números: 10
```

**Salida esperada:**
```
Secuencia de Fibonacci (10 números):
0, 1, 1, 2, 3, 5, 8, 13, 21, 34
```

**Conceptos a practicar:**
- Secuencias matemáticas
- Listas dinámicas
- Optimización de algoritmos

---

### Ejercicio 14: Analizador de Texto
**Dificultad:** Medio  
**Tema:** Procesamiento de strings

Desarrolla un programa que analice un texto y proporcione estadísticas: número de palabras, caracteres, oraciones y palabra más frecuente.

**Entrada esperada:**
```
Texto: "Dart es un lenguaje moderno. Dart es fácil de aprender."
```

**Salida esperada:**
```
Estadísticas del texto:
- Caracteres: 54
- Palabras: 10
- Oraciones: 2
- Palabra más frecuente: "Dart" (2 veces)
```

**Conceptos a practicar:**
- Métodos de string avanzados
- Mapas para conteo
- Análisis de frecuencia

---

### Ejercicio 15: Sistema de Calificaciones
**Dificultad:** Medio  
**Tema:** Listas y promedios

Crea un programa que gestione las calificaciones de un estudiante, calcule el promedio y determine la letra de calificación correspondiente.

**Entrada esperada:**
```
Calificaciones: [85, 92, 78, 96, 88]
```

**Salida esperada:**
```
Calificaciones: 85, 92, 78, 96, 88
Promedio: 87.8
Calificación: B+
Calificación más alta: 96
Calificación más baja: 78
```

**Conceptos a practicar:**
- Listas de números
- Cálculos estadísticos
- Funciones de agregación



---

## Ejercicios Intermedios (16-30)

### Ejercicio 16: Gestor de Lista de Compras
**Dificultad:** Medio  
**Tema:** Listas y operaciones de colección

Desarrolla un programa que gestione una lista de compras permitiendo agregar, eliminar, buscar y mostrar elementos. Incluye funcionalidad para marcar elementos como comprados.

**Entrada esperada:**
```
Opciones:
1. Agregar elemento
2. Eliminar elemento
3. Marcar como comprado
4. Mostrar lista
5. Buscar elemento
```

**Salida esperada:**
```
Lista de compras:
1. [✓] Leche
2. [ ] Pan
3. [ ] Huevos
4. [✓] Manzanas
Total elementos: 4 | Comprados: 2 | Pendientes: 2
```

**Conceptos a practicar:**
- Listas dinámicas
- Métodos de List (add, remove, contains)
- Estructuras de datos personalizadas
- Menús interactivos

---

### Ejercicio 17: Analizador de Frecuencia de Palabras
**Dificultad:** Medio  
**Tema:** Mapas y procesamiento de texto

Crea un programa que analice un texto y genere un mapa de frecuencia de palabras, mostrando las palabras más comunes en orden descendente.

**Entrada esperada:**
```
Texto: "El gato subió al tejado. El gato bajó del tejado. El tejado estaba alto."
```

**Salida esperada:**
```
Frecuencia de palabras:
el: 3
gato: 2
tejado: 3
subió: 1
al: 1
bajó: 1
del: 1
estaba: 1
alto: 1

Top 3 palabras más frecuentes:
1. tejado (3 veces)
2. el (3 veces)
3. gato (2 veces)
```

**Conceptos a practicar:**
- Mapas (Map<String, int>)
- Procesamiento de texto
- Ordenamiento de mapas
- Métodos de colección avanzados

---

### Ejercicio 18: Sistema de Inventario
**Dificultad:** Medio  
**Tema:** Listas de objetos y búsqueda

Desarrolla un sistema de inventario que gestione productos con propiedades como ID, nombre, precio, cantidad y categoría. Incluye funciones de búsqueda y filtrado.

**Entrada esperada:**
```
Productos:
- ID: 001, Nombre: Laptop, Precio: 1200.00, Cantidad: 5, Categoría: Electrónicos
- ID: 002, Nombre: Mouse, Precio: 25.00, Cantidad: 20, Categoría: Electrónicos
- ID: 003, Nombre: Libro, Precio: 15.00, Cantidad: 30, Categoría: Educación
```

**Salida esperada:**
```
Inventario Total:
- 3 productos únicos
- Valor total: $6,950.00
- Productos por categoría:
  * Electrónicos: 2 productos
  * Educación: 1 producto

Productos con stock bajo (< 10):
- Laptop (5 unidades)
```

**Conceptos a practicar:**
- Listas de objetos personalizados
- Filtrado y búsqueda
- Cálculos agregados
- Agrupación de datos

---

### Ejercicio 19: Generador de Combinaciones
**Dificultad:** Medio  
**Tema:** Algoritmos y listas anidadas

Crea un programa que genere todas las combinaciones posibles de elementos de una lista, con opciones para combinaciones de longitud específica.

**Entrada esperada:**
```
Lista: ['A', 'B', 'C', 'D']
Longitud de combinación: 2
```

**Salida esperada:**
```
Combinaciones de longitud 2:
1. [A, B]
2. [A, C]
3. [A, D]
4. [B, C]
5. [B, D]
6. [C, D]

Total de combinaciones: 6
```

**Conceptos a practicar:**
- Algoritmos de combinación
- Listas anidadas
- Recursión avanzada
- Matemáticas combinatorias

---

### Ejercicio 20: Matriz de Operaciones
**Dificultad:** Medio  
**Tema:** Listas bidimensionales

Desarrolla un programa que realice operaciones básicas con matrices: suma, resta, multiplicación y transposición.

**Entrada esperada:**
```
Matriz A:
[[1, 2, 3],
 [4, 5, 6]]

Matriz B:
[[7, 8, 9],
 [10, 11, 12]]
```

**Salida esperada:**
```
Suma A + B:
[[8, 10, 12],
 [14, 16, 18]]

Transposición de A:
[[1, 4],
 [2, 5],
 [3, 6]]
```

**Conceptos a practicar:**
- Listas bidimensionales
- Algoritmos de matrices
- Iteración anidada
- Operaciones matemáticas

---

### Ejercicio 21: Clase Persona con Propiedades
**Dificultad:** Medio  
**Tema:** Clases básicas y encapsulación

Crea una clase Persona con propiedades privadas (nombre, edad, email) y métodos públicos para acceder y modificar estos datos con validación.

**Entrada esperada:**
```
Persona p = Persona("Juan", 25, "juan@email.com");
p.setEdad(30);
p.setEmail("juan.nuevo@email.com");
```

**Salida esperada:**
```
Información de la persona:
Nombre: Juan
Edad: 30 años
Email: juan.nuevo@email.com
Es mayor de edad: Sí
```

**Conceptos a practicar:**
- Definición de clases
- Propiedades privadas
- Getters y setters
- Validación de datos
- Encapsulación

---

### Ejercicio 22: Sistema de Cuentas Bancarias
**Dificultad:** Medio  
**Tema:** Clases con métodos complejos

Desarrolla una clase CuentaBancaria que gestione depósitos, retiros, transferencias y mantenga un historial de transacciones.

**Entrada esperada:**
```
CuentaBancaria cuenta = CuentaBancaria("12345", "Ana García", 1000.0);
cuenta.depositar(500.0);
cuenta.retirar(200.0);
cuenta.transferir(150.0, otraCuenta);
```

**Salida esperada:**
```
Estado de la cuenta 12345:
Titular: Ana García
Saldo actual: $1,150.00

Historial de transacciones:
1. Depósito: +$500.00 (Saldo: $1,500.00)
2. Retiro: -$200.00 (Saldo: $1,300.00)
3. Transferencia: -$150.00 (Saldo: $1,150.00)
```

**Conceptos a practicar:**
- Métodos de instancia
- Manejo de estado
- Validación de operaciones
- Historial de eventos

---

### Ejercicio 23: Biblioteca de Libros
**Dificultad:** Medio  
**Tema:** Múltiples clases relacionadas

Crea un sistema con clases Libro, Autor y Biblioteca que gestione una colección de libros con funciones de préstamo y devolución.

**Entrada esperada:**
```
Autor autor1 = Autor("Gabriel García Márquez", "Colombia");
Libro libro1 = Libro("Cien años de soledad", autor1, "978-0307474728");
Biblioteca biblioteca = Biblioteca("Biblioteca Central");
biblioteca.agregarLibro(libro1);
```

**Salida esperada:**
```
Biblioteca Central - Catálogo:

1. "Cien años de soledad"
   Autor: Gabriel García Márquez (Colombia)
   ISBN: 978-0307474728
   Estado: Disponible

Estadísticas:
- Total de libros: 1
- Libros disponibles: 1
- Libros prestados: 0
```

**Conceptos a practicar:**
- Múltiples clases
- Relaciones entre objetos
- Composición
- Estados de objetos

---

### Ejercicio 24: Juego de Cartas
**Dificultad:** Medio  
**Tema:** Enumeraciones y clases

Desarrolla un sistema de cartas con clases Carta, Baraja y Mano que simule un juego básico de cartas.

**Entrada esperada:**
```
Baraja baraja = Baraja();
baraja.mezclar();
Mano mano = Mano();
mano.tomarCarta(baraja.repartirCarta());
```

**Salida esperada:**
```
Baraja creada: 52 cartas
Baraja mezclada

Mano del jugador:
1. As de Corazones
2. Rey de Picas
3. 7 de Diamantes

Valor de la mano: 31 puntos
Cartas restantes en baraja: 49
```

**Conceptos a practicar:**
- Enumeraciones (enum)
- Clases con lógica compleja
- Algoritmos de mezcla
- Cálculos de puntuación

---

### Ejercicio 25: Sistema de Empleados
**Dificultad:** Medio  
**Tema:** Clases con cálculos complejos

Crea una clase Empleado que calcule salarios, bonificaciones, deducciones y genere reportes de nómina.

**Entrada esperada:**
```
Empleado emp = Empleado("Carlos López", "Desarrollador", 3000.0);
emp.agregarHorasExtra(10);
emp.aplicarBonificacion(500.0);
```

**Salida esperada:**
```
Reporte de Nómina - Carlos López
Puesto: Desarrollador
Salario base: $3,000.00
Horas extra (10h): $375.00
Bonificación: $500.00
Subtotal: $3,875.00
Deducciones (15%): $581.25
Salario neto: $3,293.75
```

**Conceptos a practicar:**
- Cálculos financieros
- Métodos de cálculo
- Formateo de números
- Reportes estructurados

---

### Ejercicio 26: Herencia con Vehículos
**Dificultad:** Medio-Alto  
**Tema:** Herencia básica

Desarrolla una jerarquía de clases con Vehiculo como clase base y Auto, Motocicleta y Camion como clases derivadas, cada una con características específicas.

**Entrada esperada:**
```
Auto auto = Auto("Toyota", "Corolla", 2020, 4);
Motocicleta moto = Motocicleta("Honda", "CBR", 2021, 600);
Camion camion = Camion("Volvo", "FH", 2019, 25000);
```

**Salida esperada:**
```
Vehículos en el sistema:

Auto: Toyota Corolla 2020
- Puertas: 4
- Tipo de combustible: Gasolina
- Costo de mantenimiento anual: $800

Motocicleta: Honda CBR 2021
- Cilindrada: 600cc
- Tipo: Deportiva
- Costo de mantenimiento anual: $400

Camión: Volvo FH 2019
- Capacidad de carga: 25,000 kg
- Tipo: Carga pesada
- Costo de mantenimiento anual: $3,200
```

**Conceptos a practicar:**
- Herencia de clases
- Métodos sobrescritos
- Propiedades específicas
- Polimorfismo básico

---

### Ejercicio 27: Sistema de Formas Geométricas
**Dificultad:** Medio-Alto  
**Tema:** Clases abstractas y polimorfismo

Crea una clase abstracta Forma con métodos para calcular área y perímetro, e implementa clases concretas como Círculo, Rectángulo y Triángulo.

**Entrada esperada:**
```
List<Forma> formas = [
  Circulo(5.0),
  Rectangulo(4.0, 6.0),
  Triangulo(3.0, 4.0, 5.0)
];
```

**Salida esperada:**
```
Análisis de formas geométricas:

Círculo (radio: 5.0):
- Área: 78.54
- Perímetro: 31.42

Rectángulo (4.0 x 6.0):
- Área: 24.00
- Perímetro: 20.00

Triángulo (lados: 3.0, 4.0, 5.0):
- Área: 6.00
- Perímetro: 12.00

Área total de todas las formas: 108.54
```

**Conceptos a practicar:**
- Clases abstractas
- Métodos abstractos
- Polimorfismo
- Cálculos geométricos

---

### Ejercicio 28: Sistema de Animales con Interfaces
**Dificultad:** Medio-Alto  
**Tema:** Interfaces y mixins

Desarrolla un sistema con interfaces para diferentes comportamientos (Volador, Nadador, Corredor) e implementa clases de animales que combinen estos comportamientos.

**Entrada esperada:**
```
Pato pato = Pato("Donald");
Pez pez = Pez("Nemo");
Aguila aguila = Aguila("Zeus");
```

**Salida esperada:**
```
Comportamientos de los animales:

Donald (Pato):
- Puede volar: Sí (velocidad: 50 km/h)
- Puede nadar: Sí (velocidad: 8 km/h)
- Puede correr: Sí (velocidad: 15 km/h)
- Sonido: "Cuac cuac"

Nemo (Pez):
- Puede volar: No
- Puede nadar: Sí (velocidad: 25 km/h)
- Puede correr: No
- Sonido: "Glub glub"

Zeus (Águila):
- Puede volar: Sí (velocidad: 120 km/h)
- Puede nadar: No
- Puede correr: Sí (velocidad: 20 km/h)
- Sonido: "Screech"
```

**Conceptos a practicar:**
- Interfaces (abstract class)
- Implementación múltiple
- Mixins
- Comportamientos combinados

---

### Ejercicio 29: Patrón Observer con Eventos
**Dificultad:** Alto  
**Tema:** Patrones de diseño

Implementa el patrón Observer para un sistema de notificaciones donde múltiples observadores reaccionan a eventos de un sujeto observable.

**Entrada esperada:**
```
NoticiasPublisher publisher = NoticiasPublisher();
EmailSubscriptor email = EmailSubscriptor("user@email.com");
SMSSubscriptor sms = SMSSubscriptor("+1234567890");
publisher.suscribir(email);
publisher.suscribir(sms);
publisher.publicarNoticia("Nueva versión de Dart lanzada");
```

**Salida esperada:**
```
Noticia publicada: "Nueva versión de Dart lanzada"

Notificaciones enviadas:
✓ Email enviado a: user@email.com
  Asunto: Nueva noticia disponible
  Contenido: Nueva versión de Dart lanzada

✓ SMS enviado a: +1234567890
  Mensaje: Noticia: Nueva versión de Dart lanzada

Total de suscriptores notificados: 2
```

**Conceptos a practicar:**
- Patrón Observer
- Listas de observadores
- Notificaciones automáticas
- Desacoplamiento de código

---

### Ejercicio 30: Sistema de Pedidos con Factory
**Dificultad:** Alto  
**Tema:** Patrón Factory y polimorfismo avanzado

Desarrolla un sistema de pedidos que use el patrón Factory para crear diferentes tipos de pedidos (Online, Presencial, Telefónico) con comportamientos específicos.

**Entrada esperada:**
```
PedidoFactory factory = PedidoFactory();
Pedido pedidoOnline = factory.crearPedido("online", cliente, productos);
Pedido pedidoPresencial = factory.crearPedido("presencial", cliente, productos);
```

**Salida esperada:**
```
Sistema de Gestión de Pedidos:

Pedido Online #001:
- Cliente: María González
- Productos: 3 artículos
- Subtotal: $150.00
- Descuento online (5%): -$7.50
- Envío: $10.00
- Total: $152.50
- Estado: Procesando
- Tiempo estimado de entrega: 3-5 días

Pedido Presencial #002:
- Cliente: María González
- Productos: 3 artículos
- Subtotal: $150.00
- Descuento presencial (0%): $0.00
- Envío: $0.00
- Total: $150.00
- Estado: Completado
- Tiempo de entrega: Inmediato
```

**Conceptos a practicar:**
- Patrón Factory
- Polimorfismo avanzado
- Cálculos específicos por tipo
- Gestión de estados


---

## Ejercicios Avanzados (31-40)

### Ejercicio 31: Descargador de Archivos Asíncrono
**Dificultad:** Alto  
**Tema:** Programación asíncrona con Future

Desarrolla un sistema que descargue múltiples archivos de forma asíncrona, mostrando el progreso y manejando errores de conexión.

**Entrada esperada:**
```
List<String> urls = [
  "https://example.com/file1.pdf",
  "https://example.com/file2.jpg",
  "https://example.com/file3.zip"
];
DescargadorArchivos descargador = DescargadorArchivos();
await descargador.descargarMultiples(urls);
```

**Salida esperada:**
```
Iniciando descarga de 3 archivos...

[1/3] Descargando file1.pdf...
✓ file1.pdf completado (2.3 MB) - 1.2s

[2/3] Descargando file2.jpg...
✓ file2.jpg completado (856 KB) - 0.8s

[3/3] Descargando file3.zip...
✗ Error en file3.zip: Conexión timeout

Resumen:
- Archivos descargados: 2/3
- Tamaño total: 3.156 MB
- Tiempo total: 2.0s
- Errores: 1
```

**Conceptos a practicar:**
- Future y async/await
- Programación asíncrona
- Manejo de errores asincrónicos
- Progreso de operaciones largas

---

### Ejercicio 32: API Cliente con Caché
**Dificultad:** Alto  
**Tema:** HTTP requests y caché asíncrono

Crea un cliente de API que realice peticiones HTTP con sistema de caché inteligente y reintentos automáticos en caso de fallo.

**Entrada esperada:**
```
ApiClient client = ApiClient("https://jsonplaceholder.typicode.com");
User user = await client.getUser(1);
List<Post> posts = await client.getUserPosts(1);
```

**Salida esperada:**
```
API Client - Registro de operaciones:

GET /users/1
- Estado: 200 OK
- Tiempo: 245ms
- Fuente: Red
- Datos cacheados por: 5 minutos

GET /users/1/posts
- Estado: 200 OK
- Tiempo: 12ms
- Fuente: Caché
- Cache hit ratio: 85%

Usuario obtenido:
- ID: 1
- Nombre: Leanne Graham
- Email: Sincere@april.biz
- Posts: 10 publicaciones

Estadísticas de caché:
- Hits: 17
- Misses: 3
- Ratio de aciertos: 85%
```

**Conceptos a practicar:**
- HTTP requests con http package
- Sistema de caché
- Manejo de errores de red
- Serialización JSON

---

### Ejercicio 33: Procesador de Datos en Tiempo Real
**Dificultad:** Alto  
**Tema:** Streams y procesamiento de datos

Desarrolla un sistema que procese streams de datos en tiempo real, aplicando filtros, transformaciones y agregaciones.

**Entrada esperada:**
```
DataProcessor processor = DataProcessor();
Stream<SensorData> sensorStream = generateSensorData();
processor.procesarDatos(sensorStream);
```

**Salida esperada:**
```
Procesador de Datos en Tiempo Real - Iniciado

[10:15:23] Sensor 001: Temperatura 23.5°C ✓
[10:15:24] Sensor 002: Temperatura 45.2°C ⚠️ (Alerta: Alta temperatura)
[10:15:25] Sensor 003: Temperatura 22.1°C ✓
[10:15:26] Sensor 001: Temperatura 24.0°C ✓

Estadísticas (últimos 60s):
- Lecturas procesadas: 240
- Temperatura promedio: 24.2°C
- Temperatura máxima: 45.2°C
- Temperatura mínima: 18.7°C
- Alertas generadas: 3
- Sensores activos: 12

Alertas activas:
⚠️ Sensor 002: Temperatura crítica (45.2°C)
⚠️ Sensor 007: Sin datos (último: hace 2 min)
```

**Conceptos a practicar:**
- Streams y StreamController
- Transformaciones de streams
- Filtrado de datos en tiempo real
- Agregaciones estadísticas

---

### Ejercicio 34: Sistema de Chat Asíncrono
**Dificultad:** Alto  
**Tema:** WebSockets y comunicación bidireccional

Crea un sistema de chat que use WebSockets para comunicación en tiempo real entre múltiples usuarios.

**Entrada esperada:**
```
ChatClient client = ChatClient("ws://localhost:8080");
await client.conectar("Usuario123");
client.enviarMensaje("¡Hola a todos!");
client.escucharMensajes();
```

**Salida esperada:**
```
Chat Cliente - Conectado como Usuario123

[10:30:15] Sistema: Usuario123 se ha unido al chat
[10:30:18] Usuario123: ¡Hola a todos!
[10:30:22] Ana_Dev: ¡Hola! ¿Cómo estás?
[10:30:25] Carlos_2024: Bienvenido al chat
[10:30:30] Usuario123: Muy bien, gracias por la bienvenida

Usuarios conectados (4):
- Usuario123 (tú)
- Ana_Dev
- Carlos_2024
- Maria_Designer

Estado de conexión: ✓ Conectado
Mensajes enviados: 2
Mensajes recibidos: 15
Latencia promedio: 45ms
```

**Conceptos a practicar:**
- WebSockets
- Comunicación bidireccional
- Manejo de eventos en tiempo real
- Estados de conexión

---

### Ejercicio 35: Planificador de Tareas Asíncronas
**Dificultad:** Alto  
**Tema:** Isolates y concurrencia

Desarrolla un planificador que ejecute tareas pesadas en isolates separados para no bloquear la UI principal.

**Entrada esperada:**
```
TaskScheduler scheduler = TaskScheduler();
scheduler.programarTarea(TareaCalculoComplejo(1000000));
scheduler.programarTarea(TareaProcesarImagen("imagen.jpg"));
scheduler.programarTarea(TareaGenerarReporte(datos));
```

**Salida esperada:**
```
Planificador de Tareas - Estado del Sistema

Cola de tareas:
1. [EJECUTANDO] Cálculo Complejo (Isolate #1)
   - Progreso: 65%
   - Tiempo estimado restante: 2.3s
   
2. [EN COLA] Procesar Imagen
   - Prioridad: Alta
   - Tamaño: 4.2 MB
   
3. [EN COLA] Generar Reporte
   - Prioridad: Media
   - Registros: 50,000

Isolates activos: 2/4
Memoria utilizada: 145 MB
CPU utilizada: 78%

Tareas completadas hoy: 23
Tiempo promedio de ejecución: 4.2s
```

**Conceptos a practicar:**
- Isolates para concurrencia
- Comunicación entre isolates
- Planificación de tareas
- Monitoreo de recursos

---

### Ejercicio 36: Manejo Avanzado de Errores
**Dificultad:** Alto  
**Tema:** Exception handling y logging

Crea un sistema robusto de manejo de errores con logging detallado, recuperación automática y notificaciones.

**Entrada esperada:**
```
ErrorHandler handler = ErrorHandler();
DatabaseService db = DatabaseService();
try {
  await db.conectar();
  await db.ejecutarConsulta("SELECT * FROM usuarios");
} catch (e) {
  handler.manejarError(e);
}
```

**Salida esperada:**
```
Sistema de Manejo de Errores - Reporte

[ERROR] 2025-06-09 10:45:23.456
Tipo: DatabaseConnectionException
Mensaje: No se pudo conectar a la base de datos
Código: DB_CONN_001
Severidad: CRÍTICA

Stack Trace:
#0 DatabaseService.conectar (database_service.dart:45)
#1 main (main.dart:12)

Contexto:
- Usuario: admin@sistema.com
- Sesión: sess_abc123
- IP: 192.168.1.100
- Timestamp: 2025-06-09T10:45:23.456Z

Acciones tomadas:
✓ Error registrado en log
✓ Notificación enviada al administrador
✓ Intento de reconexión programado (30s)
✓ Modo offline activado

Estadísticas de errores (24h):
- Total de errores: 12
- Errores críticos: 2
- Errores recuperados automáticamente: 8
- Tiempo promedio de recuperación: 45s
```

**Conceptos a practicar:**
- Exception handling avanzado
- Logging estructurado
- Recuperación automática
- Monitoreo de errores

---

### Ejercicio 37: Stream de Datos Financieros
**Dificultad:** Alto  
**Tema:** Streams complejos y análisis de datos

Desarrolla un sistema que procese streams de datos financieros en tiempo real, calculando indicadores técnicos y detectando patrones.

**Entrada esperada:**
```
FinancialDataProcessor processor = FinancialDataProcessor();
Stream<StockPrice> priceStream = getStockPriceStream("AAPL");
processor.analizarAccion("AAPL", priceStream);
```

**Salida esperada:**
```
Análisis Financiero en Tiempo Real - AAPL

Precio actual: $175.23 (+2.45, +1.42%)
Volumen: 45,234,567 acciones

Indicadores Técnicos:
- SMA(20): $172.45
- SMA(50): $168.90
- RSI(14): 67.3 (Sobrecomprado)
- MACD: 1.23 (Señal alcista)
- Bollinger Bands: $170.12 - $178.45

Patrones detectados:
⚠️ Posible ruptura alcista
📈 Volumen por encima del promedio (+23%)
🔄 Divergencia alcista en RSI

Alertas configuradas:
- Precio > $180.00: SMS + Email
- RSI > 70: Notificación push
- Volumen > 50M: Alerta de trading

Rendimiento del stream:
- Latencia promedio: 12ms
- Datos procesados/seg: 1,250
- Uptime: 99.97%
```

**Conceptos a practicar:**
- Streams de datos complejos
- Cálculos financieros
- Detección de patrones
- Análisis en tiempo real

---

### Ejercicio 38: Sistema de Caché Distribuido
**Dificultad:** Muy Alto  
**Tema:** Arquitectura distribuida y sincronización

Crea un sistema de caché distribuido que sincronice datos entre múltiples nodos con consistencia eventual.

**Entrada esperada:**
```
DistributedCache cache = DistributedCache();
await cache.inicializar(["node1:8001", "node2:8002", "node3:8003"]);
await cache.set("user:123", userData, Duration(minutes: 30));
UserData data = await cache.get("user:123");
```

**Salida esperada:**
```
Sistema de Caché Distribuido - Estado del Cluster

Nodos activos: 3/3
- node1:8001 ✓ (Master) - Latencia: 5ms
- node2:8002 ✓ (Replica) - Latencia: 8ms  
- node3:8003 ✓ (Replica) - Latencia: 12ms

Estadísticas del caché:
- Entradas totales: 15,847
- Memoria utilizada: 2.3 GB / 8 GB
- Hit ratio: 94.2%
- Operaciones/seg: 2,450

Operación: SET user:123
- Nodo primario: node1 ✓ (3ms)
- Replicación: node2 ✓ (5ms), node3 ✓ (7ms)
- Consistencia: Eventual (propagado en 7ms)
- TTL: 30 minutos

Sincronización:
- Última sincronización: hace 2s
- Conflictos resueltos: 0
- Datos pendientes de sync: 0 bytes

Alertas:
⚠️ Latencia alta en node3 (>10ms)
✓ Todos los nodos sincronizados
✓ Memoria dentro de límites
```

**Conceptos a practicar:**
- Arquitectura distribuida
- Sincronización de datos
- Consistencia eventual
- Manejo de fallos de red

---

### Ejercicio 39: Procesador de Eventos Complejos
**Dificultad:** Muy Alto  
**Tema:** Event sourcing y CQRS

Desarrolla un sistema de procesamiento de eventos que implemente Event Sourcing y CQRS para un sistema de e-commerce.

**Entrada esperada:**
```
EventStore eventStore = EventStore();
CommandHandler commandHandler = CommandHandler(eventStore);
QueryHandler queryHandler = QueryHandler(eventStore);

await commandHandler.handle(CrearPedidoCommand(clienteId, productos));
await commandHandler.handle(PagarPedidoCommand(pedidoId, metodoPago));
PedidoView pedido = await queryHandler.obtenerPedido(pedidoId);
```

**Salida esperada:**
```
Sistema de Eventos - E-commerce

Event Store:
- Eventos almacenados: 1,247,893
- Snapshots: 12,479
- Tamaño del store: 45.2 GB

Comando ejecutado: CrearPedidoCommand
Eventos generados:
1. PedidoCreado (v1) - Timestamp: 2025-06-09T10:45:23.456Z
   - PedidoId: ped_789abc
   - ClienteId: cli_123def
   - Productos: 3 items
   - Total: $299.97

2. InventarioReservado (v1) - Timestamp: 2025-06-09T10:45:23.478Z
   - ProductoIds: [prod_001, prod_002, prod_003]
   - Cantidades: [2, 1, 1]

Proyecciones actualizadas:
✓ Vista de Pedidos
✓ Vista de Inventario
✓ Vista de Clientes
✓ Reportes de Ventas

Estado actual del pedido ped_789abc:
- Estado: Creado
- Cliente: María González
- Items: 3 productos
- Subtotal: $279.97
- Impuestos: $20.00
- Total: $299.97
- Eventos aplicados: 2
- Versión: 2

Performance:
- Tiempo de procesamiento: 23ms
- Eventos/segundo: 4,350
- Latencia de proyección: 5ms
```

**Conceptos a practicar:**
- Event Sourcing
- CQRS (Command Query Responsibility Segregation)
- Proyecciones de eventos
- Versionado de eventos

---

### Ejercicio 40: Framework de Testing Avanzado
**Dificultad:** Muy Alto  
**Tema:** Testing, mocking y CI/CD

Crea un framework de testing completo con mocks, stubs, coverage analysis y integración con CI/CD.

**Entrada esperada:**
```
TestSuite suite = TestSuite("Sistema de Usuarios");
suite.agregarTest(TestUsuarioCreacion());
suite.agregarTest(TestUsuarioAutenticacion());
suite.agregarTest(TestUsuarioPermisos());
TestResult result = await suite.ejecutar();
```

**Salida esperada:**
```
Framework de Testing Avanzado - Reporte de Ejecución

Suite: Sistema de Usuarios
Ejecutado: 2025-06-09 10:45:23

Resultados por categoría:
✓ Unit Tests: 45/45 (100%)
✓ Integration Tests: 12/12 (100%)
⚠️ E2E Tests: 7/8 (87.5%)
✓ Performance Tests: 5/5 (100%)

Detalles de fallos:
❌ E2E_Login_Timeout
   - Archivo: test/e2e/login_test.dart:23
   - Error: Timeout después de 30s
   - Duración: 30.1s
   - Screenshot: test_failure_001.png

Coverage Analysis:
- Líneas cubiertas: 2,847/3,120 (91.2%)
- Funciones cubiertas: 234/251 (93.2%)
- Branches cubiertas: 156/178 (87.6%)

Archivos con baja cobertura:
⚠️ lib/services/payment_service.dart (73%)
⚠️ lib/utils/encryption.dart (68%)

Performance Metrics:
- Tiempo total de ejecución: 4m 23s
- Tests más lentos:
  1. DatabaseIntegrationTest: 45.2s
  2. PaymentProcessingTest: 23.1s
  3. EmailServiceTest: 18.7s

Mocks utilizados:
✓ DatabaseMock: 23 interacciones
✓ PaymentGatewayMock: 8 interacciones
✓ EmailServiceMock: 15 interacciones

CI/CD Integration:
✓ Tests ejecutados en pipeline
✓ Coverage report generado
✓ Artefactos subidos
⚠️ Deploy bloqueado (coverage < 95%)

Recomendaciones:
1. Aumentar cobertura en payment_service.dart
2. Optimizar DatabaseIntegrationTest
3. Investigar timeout en E2E_Login_Timeout
4. Agregar más tests de edge cases
```

**Conceptos a practicar:**
- Framework de testing personalizado
- Mocking y stubbing avanzado
- Coverage analysis
- Integración con CI/CD
- Métricas de performance

---

## Conclusión

Este conjunto de 40 ejercicios de Dart proporciona una progresión completa desde conceptos básicos hasta técnicas avanzadas de programación. Los ejercicios están diseñados para desarrollar habilidades prácticas en:

**Fundamentos (Ejercicios 1-15):**
- Sintaxis básica y tipos de datos
- Control de flujo y funciones
- Manipulación de strings y números
- Algoritmos fundamentales

**Programación Orientada a Objetos (Ejercicios 16-30):**
- Clases y objetos
- Herencia y polimorfismo
- Interfaces y mixins
- Patrones de diseño

**Programación Avanzada (Ejercicios 31-40):**
- Programación asíncrona
- Streams y procesamiento de datos
- Manejo de errores robusto
- Arquitecturas distribuidas

Cada ejercicio incluye ejemplos detallados de entrada y salida, conceptos clave a practicar, y diferentes niveles de complejidad para adaptarse a programadores de todos los niveles. Se recomienda completar los ejercicios en orden, ya que cada uno construye sobre los conceptos aprendidos en los anteriores.

Para obtener el máximo beneficio de estos ejercicios, se sugiere:

1. **Intentar resolver cada ejercicio independientemente** antes de consultar soluciones
2. **Experimentar con variaciones** de los problemas propuestos
3. **Optimizar las soluciones** para mejorar rendimiento y legibilidad
4. **Escribir tests unitarios** para validar las implementaciones
5. **Documentar el código** siguiendo las mejores prácticas de Dart

Estos ejercicios proporcionan una base sólida para el desarrollo con Dart y preparan para trabajar con frameworks como Flutter, así como para el desarrollo de aplicaciones backend y herramientas de línea de comandos.

