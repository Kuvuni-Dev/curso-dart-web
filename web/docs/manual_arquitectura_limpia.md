# Manual completo de arquitectura limpia en programación

Autor: Julián / Kuvuni
Versión: 1.0
Fecha: Enero 2026

## Tabla de contenidos

- [Prólogo](#prologo)
  - [Introducción al manual](#introduccion-al-manual)
  - [Objetivos de aprendizaje](#objetivos-de-aprendizaje)
  - [Cómo usar este manual](#como-usar-este-manual)
  - [Prerrequisitos](#prerrequisitos)
- [Parte I: Fundamentos de arquitectura limpia](#parte-i-fundamentos-de-arquitectura-limpia)
  - [Capítulo 1: Qué es arquitectura limpia](#capitulo-1-que-es-arquitectura-limpia)
  - [Capítulo 2: Principios base](#capitulo-2-principios-base)
  - [Capítulo 3: Beneficios y límites](#capitulo-3-beneficios-y-limites)
- [Parte II: Capas y flujo de dependencias](#parte-ii-capas-y-flujo-de-dependencias)
  - [Capítulo 4: Entidades y reglas de negocio](#capitulo-4-entidades-y-reglas-de-negocio)
  - [Capítulo 5: Casos de uso o aplicación](#capitulo-5-casos-de-uso-o-aplicacion)
  - [Capítulo 6: Adaptadores e infraestructura](#capitulo-6-adaptadores-e-infraestructura)
- [Parte III: Diseño práctico](#parte-iii-diseno-practico)
  - [Capítulo 7: Estructurar carpetas y módulos](#capitulo-7-estructurar-carpetas-y-modulos)
  - [Capítulo 8: Inversión de dependencias e interfaces](#capitulo-8-inversion-de-dependencias-e-interfaces)
  - [Capítulo 9: Pruebas por capa](#capitulo-9-pruebas-por-capa)
- [Parte IV: Ejercicios y proyecto guiado](#parte-iv-ejercicios-y-proyecto-guiado)
  - [Capítulo 10: Ejercicios básicos](#capitulo-10-ejercicios-basicos)
  - [Capítulo 11: Ejercicios intermedios](#capitulo-11-ejercicios-intermedios)
  - [Capítulo 12: Mini proyecto final](#capitulo-12-mini-proyecto-final)
- [Parte V: Conclusiones y recursos](#parte-v-conclusiones-y-recursos)
  - [Capítulo 13: Errores comunes y anti patrones](#capitulo-13-errores-comunes-y-anti-patrones)
  - [Capítulo 14: Recursos para seguir aprendiendo](#capitulo-14-recursos-para-seguir-aprendiendo)
  - [Agradecimientos](#agradecimientos)
  - [Licencia y uso](#licencia-y-uso)

<a id="prologo"></a>
## Prólogo

<a id="introduccion-al-manual"></a>
### Introducción al manual

La arquitectura limpia (Clean Architecture) es un enfoque de diseño de software orientado a crear sistemas mantenibles, testables y resistentes al cambio. En lugar de centrar el proyecto en frameworks o tecnologías concretas, se centra en el dominio y en las reglas de negocio.

Este manual te guía de forma progresiva para comprender la teoría y aplicarla a proyectos reales en clase.

<a id="objetivos-de-aprendizaje"></a>
### Objetivos de aprendizaje

Al completar este manual, el alumnado será capaz de:

1. Explicar qué es arquitectura limpia y para qué sirve.

2. Distinguir responsabilidades por capas.

3. Diseñar dependencias en la dirección correcta.

4. Implementar casos de uso desacoplados de la infraestructura.

5. Crear pruebas unitarias y de integración según la capa.

<a id="como-usar-este-manual"></a>
### Cómo usar este manual

- Primero: leer la Parte i para fijar conceptos.

- Después: modelar un problema sencillo con las capas de la Parte II.

- Finalmente: implementar y probar el mini proyecto de la Parte IV.

<a id="prerrequisitos"></a>
### Prerrequisitos

- Fundamentos de programación orientada a objetos.

- Nociones de interfaces y abstracciones.

- Conocimientos básicos de testing.

<a id="parte-i-fundamentos-de-arquitectura-limpia"></a>
## Parte I: Fundamentos de arquitectura limpia

<a id="capitulo-1-que-es-arquitectura-limpia"></a>
### Capítulo 1: Qué es arquitectura limpia

#### 1.1 Definición

Arquitectura limpia es un estilo de diseño que organiza el software en capas concéntricas, separando reglas de negocio de detalles técnicos (base de datos, framework, UI, APIs externas).

#### 1.2 Idea clave

El dominio no debe depender de tecnología concreta. La tecnología puede cambiar; las reglas de negocio deberían permanecer estables.

#### 1.3 Regla de dependencia

Las dependencias de código siempre deben apuntar hacia dentro: desde infraestructura hacia aplicación y dominio, nunca al revés.

#### 1.4 Comparación rápida con enfoque tradicional

En diseños acoplados, la lógica acaba mezclada con controladores y persistencia. En arquitectura limpia, cada responsabilidad vive en su capa.

<a id="capitulo-2-principios-base"></a>
### Capítulo 2: Principios base

#### 2.1 Responsabilidad única

Cada clase o módulo debe tener un único motivo de cambio.

#### 2.2 Abstracciones sobre concreciones

Las reglas de negocio deben depender de interfaces, no de implementaciones concretas.

#### 2.3 Separación de detalles

Base de datos, red o framework son detalles reemplazables. El dominio no debe conocerlos.

#### 2.4 Testabilidad

Un diseño limpio facilita pruebas rápidas y aisladas.

<a id="capitulo-3-beneficios-y-limites"></a>
### Capítulo 3: Beneficios y límites

#### 3.1 Beneficios

- Menor acoplamiento.

- Mayor mantenibilidad.

- Mejor cobertura de pruebas.

- Evolución tecnológica más sencilla.

#### 3.2 Costes

- Curva de aprendizaje inicial.

- Mayor número de archivos y abstracciones.

- Posible sobreingeniería en proyectos muy pequeños.

#### 3.3 Cuándo aplicarla

Muy recomendable en proyectos medianos/grandes o con previsión de crecimiento.

<a id="parte-ii-capas-y-flujo-de-dependencias"></a>
## Parte II: Capas y flujo de dependencias

<a id="capitulo-4-entidades-y-reglas-de-negocio"></a>
### Capítulo 4: Entidades y reglas de negocio

#### 4.1 Entidades

Modelan conceptos del negocio con comportamiento propio. Deben ser independientes de frameworks.

#### 4.2 Validaciones de negocio

Reglas como límites, estados permitidos o invariantes pertenecen a entidad o dominio.

#### 4.3 Ejemplo conceptual

En una app de biblioteca, una entidad `Prestamo` puede impedir devoluciones antes de la fecha de inicio.

<a id="capitulo-5-casos-de-uso-o-aplicacion"></a>
### Capítulo 5: Casos de uso o aplicación

#### 5.1 Qué son

Orquestan el flujo de una acción del sistema: crear usuario, realizar pedido, confirmar reserva.

#### 5.2 Qué contienen

- Entrada y salida del caso de uso.

- Coordinación entre entidades y puertos.

- Reglas de aplicación (no detalles técnicos).

#### 5.3 Qué no deben contener

- SQL directo.

- Código de framework.

- Dependencia a UI concreta.

<a id="capitulo-6-adaptadores-e-infraestructura"></a>
### Capítulo 6: Adaptadores e infraestructura

#### 6.1 Adaptadores

Transforman datos entre el mundo externo (HTTP, DB, UI) y el interno (casos de uso y entidades).

#### 6.2 Infraestructura

Implementa detalles técnicos: repositorios concretos, clientes HTTP, proveedores externos, persistencia.

#### 6.3 Regla práctica

Si se cambia de SQLite a PostgreSQL, debería afectar principalmente infraestructura, no dominio.

<a id="parte-iii-diseno-practico"></a>
## Parte III: Diseño práctico

<a id="capitulo-7-estructurar-carpetas-y-modulos"></a>
### Capítulo 7: Estructurar carpetas y módulos

#### 7.1 Estructura orientativa

```text
src/
  domain/
    entities/
    repositories/
  application/
    use_cases/
    dto/
  infrastructure/
    persistence/
    api/
  presentation/
    controllers/
    views/
```

#### 7.2 Regla de visibilidad

Evita que `domain/` importe módulos de `infrastructure/` o `presentation/`.

<a id="capitulo-8-inversion-de-dependencias-e-interfaces"></a>
### Capítulo 8: Inversión de dependencias e interfaces

#### 8.1 Puertos de salida

El caso de uso define interfaces (por ejemplo `UserRepository`) y la infraestructura las implementa.

#### 8.2 Inyección de dependencias

Permite cambiar implementaciones sin tocar la lógica de aplicación.

#### 8.3 Ventaja principal

El dominio sigue estable aunque cambie la tecnología.

<a id="capitulo-9-pruebas-por-capa"></a>
### Capítulo 9: Pruebas por capa

#### 9.1 Dominio

Pruebas unitarias puras de entidades y reglas.

#### 9.2 Aplicación

Pruebas de casos de uso con dobles de prueba (mocks/fakes).

#### 9.3 Infraestructura

Pruebas de integración: repositorios reales, conexión a DB, APIs.

#### 9.4 Pirámide recomendada

Más pruebas unitarias, menos pruebas end to end.

<a id="parte-iv-ejercicios-y-proyecto-guiado"></a>
## Parte IV: Ejercicios y proyecto guiado

<a id="capitulo-10-ejercicios-basicos"></a>
### Capítulo 10: Ejercicios básicos

1. Identifica capas en un proyecto que ya conozcas.

2. Reubica clases mezcladas en carpetas por responsabilidad.

3. Define 3 interfaces de repositorio para casos de uso simples.

<a id="capitulo-11-ejercicios-intermedios"></a>
### Capítulo 11: Ejercicios intermedios

1. Implementa un caso de uso `RegistrarAlumno` sin usar base de datos real.

2. Crea un adaptador de persistencia en memoria.

3. Añade pruebas unitarias del caso de uso con validaciones.

<a id="capitulo-12-mini-proyecto-final"></a>
### Capítulo 12: Mini proyecto final

Propuesta: sistema de tareas académicas.

Entregables:

- Entidades y casos de uso.

- Repositorio por interfaz e implementación concreta.

- Capa de presentación mínima.

- Conjunto de pruebas por capa.

Criterios de evaluación:

- Separación de responsabilidades.

- Dirección correcta de dependencias.

- Calidad de pruebas.

- Claridad del diseño.

<a id="parte-v-conclusiones-y-recursos"></a>
## Parte V: Conclusiones y recursos

<a id="capitulo-13-errores-comunes-y-anti-patrones"></a>
### Capítulo 13: Errores comunes y anti patrones

- “Arquitectura limpia” solo de carpetas sin reglas reales.

- Casos de uso que llaman directamente al ORM.

- Entidades anémicas sin comportamiento.

- Interfaces innecesarias sin propósito claro.

<a id="capitulo-14-recursos-para-seguir-aprendiendo"></a>
### Capítulo 14: Recursos para seguir aprendiendo

- Libro: *Clean Architecture* (Robert C. Martin).

- Libro: *Domain-Driven Design* (Eric Evans).

- Artículos sobre SOLID y Hexagonal Architecture.

<a id="agradecimientos"></a>
### Agradecimientos

Gracias al alumnado por su participación activa y su interés en mejorar la calidad del software.

<a id="licencia-y-uso"></a>
### Licencia y uso

Este material se puede usar con fines educativos citando autoría.
