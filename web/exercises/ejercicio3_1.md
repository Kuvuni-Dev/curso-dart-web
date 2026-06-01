# Hoja de ejercicios: Estructuras en Dart (por niveles)

Objetivo: practicar estructuras de control en Dart (if, else if, switch, for, while, do-while, for-in, break, continue y bucles anidados) con ejemplos nuevos.

## Reglas generales

1. Crea un archivo .dart por ejercicio.
2. Usa nombres claros para variables.
3. Muestra siempre una salida legible por consola.
4. Evita copiar/pegar logica repetida: intenta reutilizar bloques.
5. Antes de pasar de nivel, verifica que tu solucion funciona con varios datos de prueba.

---

## Nivel basico

### Ejercicio B1: Semaforo inteligente (if/else)

Enunciado:
- Tienes dos variables:
  - `colorSemaforo` (rojo, amarillo, verde)
  - `hayPeatones` (true o false)
- Muestra la accion del coche:
  - rojo -> "Parar"
  - amarillo -> "Reducir velocidad"
  - verde y hayPeatones=true -> "Ceder paso"
  - verde y hayPeatones=false -> "Avanzar"

Datos de prueba sugeridos:
- rojo, false
- amarillo, true
- verde, true
- verde, false

---

### Ejercicio B2: Contador de multiplos (for)

Enunciado:
- Recorre los numeros del 1 al 50.
- Cuenta cuantos son multiplos de 3.
- Cuenta cuantos son multiplos de 5.
- Muestra tambien cuantos son multiplos de ambos.

Pista:
- Usa operador `%`.

---

### Ejercicio B3: Menu de transporte (switch)

Enunciado:
- Crea una variable `transporte` con valores posibles: bus, metro, bici, pie.
- Con `switch`, muestra:
  - tiempo estimado de viaje
  - coste aproximado
- Si el valor no coincide, mostrar "Transporte no valido".

Ejemplo de salida:
- "Metro: 18 min, coste 1.50 EUR"

---

### Ejercicio B4: Inventario simple (for-in)

Enunciado:
- Tienes una lista de productos: ["teclado", "raton", "monitor", "cable hdmi"].
- Recorrela con `for-in`.
- Muestra cada producto en mayusculas y su longitud.

Salida esperada (formato libre):
- TECLADO -> 7 caracteres

---

## Nivel medio

### Ejercicio M1: Analisis de temperaturas (while + if)

Enunciado:
- Usa una lista de temperaturas: [12, 17, 21, 30, 8, 26, 19].
- Recorrela con `while` y calcula:
  - media
  - maxima y minima
  - cuantas son frias (<15), templadas (15 a 24), calurosas (>=25)

Requisito:
- No usar metodos de agregacion directa para max/min; hazlo con condiciones.

---

### Ejercicio M2: Validacion de codigos (continue y break)

Enunciado:
- Lista de codigos: ["A12", "", "B7", "ERR", "C99", "D01"].
- Reglas:
  - Si esta vacio, usar `continue`.
  - Si aparece "ERR", usar `break`.
  - Los codigos validos son letra + 2 digitos.
- Muestra solo los validos procesados antes de "ERR".

Extra:
- Lleva un contador de validos e invalidos.

---

### Ejercicio M3: Tabla triangular (bucles anidados)

Enunciado:
- Imprime un patron numerico de 1 a N (N=6), en forma triangular.
- Ejemplo orientativo para N=4:
  1
  1 2
  1 2 3
  1 2 3 4

Condicion:
- Debes usar dos bucles anidados.

---

### Ejercicio M4: Simulador de bateria (do-while)

Enunciado:
- Empieza con bateria=100.
- En cada ciclo se consume 13 unidades.
- Usa `do-while` para mostrar el nivel tras cada consumo.
- Al bajar de 20, muestra "Modo ahorro".
- Termina cuando llegue a 0 o menos.

Pregunta final:
- Cuantos ciclos se ejecutaron.

---

## Nivel avanzado

### Ejercicio A1: Agenda semanal por bloques (switch + bucles)

Enunciado:
- Dias: lunes a domingo.
- Franja horaria: 8 a 22.
- Reglas:
  - Lunes a viernes: trabajo de 9 a 14 y de 16 a 19.
  - Sabado: deporte de 10 a 12.
  - Domingo: descanso.
- Recorre dias y horas para imprimir el estado de cada bloque: trabajo, deporte, libre, descanso.

Requisito:
- Usa `switch` para el dia y condiciones para la hora.

---

### Ejercicio A2: Detector de secuencias en lista (ventana con bucle)

Enunciado:
- Lista de enteros: [2, 4, 6, 7, 9, 11, 13, 14, 16, 18].
- Detecta secuencias de 3 numeros consecutivos impares.
- Muestra posicion de inicio y la secuencia encontrada.

Ejemplo de salida:
- "Secuencia impar de longitud 3 desde indice 3: [7, 9, 11]"

---

### Ejercicio A3: Clasificador de comandos (switch + validacion)

Enunciado:
- Lista de comandos: ["login:ana", "send:hola", "send:", "logout", "delete:42", "stop"].
- Procesa uno a uno:
  - `login:nombre` -> valida que nombre no este vacio
  - `send:texto` -> valida que texto no este vacio
  - `logout` -> mensaje de cierre
  - `stop` -> finaliza el procesamiento con `break`
  - cualquier otro comando -> "No permitido"

Requisito:
- Usar `switch` sobre el tipo de comando (parte antes de `:` cuando exista).

---

### Ejercicio A4: Mapa de asientos con reservas y cancelaciones

Enunciado:
- Crea una matriz 5x5 de asientos ("L" libre, "O" ocupado).
- Procesa operaciones:
  - reservar fila,columna
  - cancelar fila,columna
- Reglas:
  - No reservar un asiento ocupado.
  - No cancelar un asiento libre.
  - Validar indices fuera de rango.
- Al final muestra:
  - mapa final
  - total reservados
  - total libres
  - numero de operaciones rechazadas

Requisito:
- Usa bucles anidados para imprimir la matriz y condicionales para cada operacion.

---

## Mini reto final (opcional)

Crea un programa unico que combine todo:
- menu con opciones (switch)
- lectura de una lista de datos
- al menos un `for`, un `while` y un `do-while`
- uso de `break` y `continue`
- resumen final de estadisticas

Idea:
- "Panel de control de una estacion meteorologica".

---

## Criterios de evaluacion sugeridos

1. Correccion logica del resultado.
2. Uso correcto de la estructura pedida en cada ejercicio.
3. Claridad del codigo (nombres y orden).
4. Casos borde (valores vacios, fuera de rango, etc.).
5. Salida por consola clara y consistente.

## Tiempo orientativo

- Nivel basico: 35-45 min
- Nivel medio: 45-60 min
- Nivel avanzado: 60-90 min
