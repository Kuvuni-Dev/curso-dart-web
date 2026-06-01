# Ejercicios de Dart - Ejemplo 2

## Objetivo
Practicar operadores, null safety, comprobación de tipos, uso básico de clases y entrada por consola en Dart.

## Reglas
- Realiza cada ejercicio en un archivo `.dart` independiente o en bloques separados.
- No uses librerías externas.
- Muestra resultados con `print` o `stdout.write`.
- En los ejercicios de consola, valida entradas no numéricas usando `tryParse`.

---

## Nivel Principiante (8 ejercicios)

### 1. Operaciones básicas
Declara dos variables enteras `a = 58` y `b = 7`. Muestra en pantalla:
- suma
- resta
- multiplicación
- división normal
- división entera
- módulo

### 2. Cadena de asignaciones
Declara `int c = 35` y aplica, en este orden: `+= 11`, `-= 9`, `*= 4`, `~/= 6`, `%=` con `5`.
Imprime el valor de `c` tras cada operación.

### 3. Incremento y decremento
Con `int n = -5`:
- aplica `n++`
- aplica `n--`
- crea `int x = ++n`
- crea `int y = n++`
Imprime `n`, `x` e `y` para observar diferencias entre pre y post incremento.

### 4. Comparaciones simples
Con `int x = -12` e `int y = 19`, imprime el resultado de:
- `x == y`
- `x != y`
- `x > y`
- `x < y`
- `x >= y`
- `x <= y`

### 5. Lógica booleana
Declara `bool p = true` y `bool q = false`.
Muestra el resultado de `p && q`, `p || q` y `!p`.

### 6. Operador ternario de edad
Pide por consola una edad entera.
Muestra `"Mayor de edad"` si es 18 o más; en caso contrario, `"Menor de edad"`.

### 7. Null safety con valor por defecto
Declara `String? apodo` sin inicializar.
Usa `??` para crear una variable `apodoFinal` con el valor `"Sin apodo"` cuando `apodo` sea `null`.
Imprime el resultado.

### 8. Entrada y suma segura
Pide dos números por consola en formato texto.
Convierte con `double.tryParse` y usa `0.0` si falla la conversión.
Imprime la suma final.

---

## Nivel Medio (7 ejercicios)

### 9. Calculadora de dos números
Pide tres números (el segundo y el tercero deben ser enteros para `~/` y `%`) y muestra estas operaciones:
- entre el primero y el segundo: `+`, `-`, `*`, `/`
- entre el segundo y el tercero: `~/` y `%`
Si el segundo número es `0`, evita operaciones no válidas (`/`, `~/`, `%`) e informa al usuario.

### 10. Asignación nula con `??=`
Declara `String? mensaje`.
Asigna `"Hola alumno"` con `??=`.
Vuelve a aplicar `??=` con `"Texto nuevo"` y muestra que el valor no cambia.

### 11. Clasificador de número
Lee un número entero por consola y determina:
- si es positivo, negativo o cero
- si es par o impar
Además, indica si su valor absoluto es mayor que `50`.
Muestra ambos resultados.

### 12. Verificación de tipo con `is` e `is!`
Declara `dynamic valor` y prueba con tres casos distintos:
- un `int`
- un `String`
- un `double`
Para cada caso, imprime mensajes usando `is int`, `is String`, `is double` e `is! bool`.

### 13. Clase `Producto` sin cascada
Crea una clase `Producto` con `nombre`, `precio` y método `mostrarResumen()`.
En `main`, crea un objeto y asigna propiedades línea por línea (sin cascada).
Llama a `mostrarResumen()`.

### 14. Clase `Producto` con cascada
Repite el ejercicio anterior, pero inicializa otro producto usando el operador cascada `..`.
Incluye llamada a `mostrarResumen()` dentro de la cascada.

### 15. Registro de usuario por consola
Pide `nombre` y `edad`.
Si `nombre` llega vacío o `null`, usa `"Invitado"`.
Si la edad no se puede parsear, usa `-1`.
Muestra: `Nombre final`, `Edad final` y dos mensajes ternarios:
- `"Adulto"` / `"Menor o dato inválido"`
- `"Senior"` / `"No senior"` (considera senior si edad >= 65)

---

## Nivel Avanzado (5 ejercicios)

### 16. Simulador de notas con operadores de asignación
Parte de `double nota = 6.75` y aplica mejoras/penalizaciones con `+=`, `-=`, `*=`, `/=` en al menos 6 fases.
Tras cada fase, imprime la nota.
Al final, limita el valor al rango `0..10` y muestra el resultado.

Ejemplo orientativo (sin resolver):
- Inicio: `nota = 6.75`
- Fases: bono, penalización, ajuste multiplicativo, normalización por división, nuevo bono y penalización final
- Resultado esperado del formato: impresión de 6 valores intermedios y 1 valor final limitado entre `0` y `10`

### 17. Menú de operaciones por consola
Pide dos números y una opción (`1` suma, `2` resta, `3` multiplica, `4` divide, `5` potencia, `6` resto entero).
Resuelve la opción elegida y muestra resultado.
Si la opción no existe, muestra error.
Si se intenta dividir entre cero, informa sin romper el programa.
En las opciones `5` y `6`, valida también casos límite (exponente negativo y divisor cero).

Ejemplo orientativo (sin resolver):
- Entrada ejemplo A: `num1 = 12`, `num2 = 3`, `opción = 4`
- Resultado esperado A: mensaje con el resultado de la división
- Entrada ejemplo B: `num1 = 9`, `num2 = 0`, `opción = 6`
- Resultado esperado B: mensaje de error por divisor cero
- Entrada ejemplo C: `num1 = 2`, `num2 = -3`, `opción = 5`
- Resultado esperado C: control de caso límite para exponente negativo

### 18. Analizador de entrada mixta
Pide un texto por consola y guárdalo en `dynamic`.
Intenta interpretar ese texto como entero (`int.tryParse`) y como decimal (`double.tryParse`).
Muestra:
- si puede tratarse como entero
- si puede tratarse como decimal
- si debe considerarse texto
- y si representa un número fuera del rango `-1000..1000`

Ejemplo orientativo (sin resolver):
- Entrada: `"250"`
- Resultado esperado: entero válido, decimal válido, no texto puro, dentro de rango
- Entrada: `"1200.5"`
- Resultado esperado: decimal válido, fuera de rango
- Entrada: `"hola42"`
- Resultado esperado: no entero, no decimal, tratado como texto

### 19. Sistema de acceso lógico
Pide por consola:
- edad
- si tiene invitación (`si`/`no`)
- si está en lista VIP (`si`/`no`)
- saldo pendiente (número)
Define reglas con operadores lógicos para permitir entrada:
- entra si es mayor o igual a 21 y además (tiene invitación o es VIP) y saldo pendiente es `0`
Muestra `"Acceso permitido"` o `"Acceso denegado"`.

Ejemplo orientativo (sin resolver):
- Caso 1: edad `25`, invitación `si`, VIP `no`, saldo `0`
- Resultado esperado: acceso permitido
- Caso 2: edad `22`, invitación `no`, VIP `si`, saldo `10`
- Resultado esperado: acceso denegado por saldo pendiente
- Caso 3: edad `19`, invitación `si`, VIP `si`, saldo `0`
- Resultado esperado: acceso denegado por edad

### 20. Mini ficha de producto robusta
Construye una clase `Producto` con:
- `String nombre`
- `double precio`
- método `esCaro()`
- método `mostrarResumen()`

Desde consola, pide nombre y precio, usando valores por defecto seguros cuando haya errores.
Crea la instancia con cascada y muestra toda la información, incluyendo si es caro (`>= 100`) mediante un ternario.

Ejemplo orientativo (sin resolver):
- Entrada ejemplo A: nombre `"Teclado"`, precio `129.99`
- Resultado esperado A: ficha con nombre, precio y etiqueta de producto caro
- Entrada ejemplo B: nombre vacío, precio no numérico
- Resultado esperado B: uso de valores por defecto y ficha generada sin fallo

---

## Reto opcional
Elige 3 ejercicios (uno de cada nivel) y refactorízalos para que usen funciones reutilizables.