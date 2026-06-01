# Manual completo de Git y GitHub

Autor: Julián  / Kuvuni
Versión: 1.1
Fecha: Junio 2026

## Tabla de contenidos

- [Prólogo](#prologo)
  - [Introducción al manual](#introduccion-al-manual)
  - [Objetivos de aprendizaje](#objetivos-de-aprendizaje)
  - [Cómo usar este manual](#como-usar-este-manual)
  - [Prerrequisitos](#prerrequisitos)
- [Parte I: Fundamentos de Git y control de versiones](#parte-i-fundamentos-de-git-y-control-de-versiones)
  - [Capítulo 1: Introducción a Git](#capitulo-1-introduccion-a-git)
  - [Capítulo 2: Instalación y configuración inicial](#capitulo-2-instalacion-y-configuracion-inicial)
  - [Capítulo 3: Flujo básico de trabajo en Git](#capitulo-3-flujo-basico-de-trabajo-en-git)
- [Parte II: Trabajo con repositorios remotos y GitHub](#parte-ii-trabajo-con-repositorios-remotos-y-github)
  - [Capítulo 4: Introducción a GitHub](#capitulo-4-introduccion-a-github)
  - [Capítulo 5: Ramas y colaboración](#capitulo-5-ramas-y-colaboracion)
  - [Capítulo 6: Pull requests y revisión de código](#capitulo-6-pull-requests-y-revision-de-codigo)
- [Parte III: Calidad, seguridad y buenas prácticas](#parte-iii-calidad-seguridad-y-buenas-practicas)
  - [Capítulo 7: Estrategia de commits y ramas](#capitulo-7-estrategia-de-commits-y-ramas)
  - [Capítulo 8: Autenticación y seguridad](#capitulo-8-autenticacion-y-seguridad)
  - [Capítulo 9: Resolución de problemas frecuentes](#capitulo-9-resolucion-de-problemas-frecuentes)
- [Parte IV: Ejercicios y práctica guiada](#parte-iv-ejercicios-y-practica-guiada)
  - [Capítulo 10: Ejercicios básicos](#capitulo-10-ejercicios-basicos)
  - [Capítulo 11: Ejercicios intermedios](#capitulo-11-ejercicios-intermedios)
  - [Capítulo 12: Ejercicios avanzados](#capitulo-12-ejercicios-avanzados)
- [Parte V: Conclusiones y recursos](#parte-v-conclusiones-y-recursos)
  - [Capítulo 13: Conclusiones](#capitulo-13-conclusiones)
  - [Capítulo 14: Referencias y recursos adicionales](#capitulo-14-referencias-y-recursos-adicionales)
  - [Sobre el autor](#sobre-el-autor)
  - [Agradecimientos](#agradecimientos)
  - [Licencia y uso](#licencia-y-uso)

<a id="prologo"></a>
## Prólogo

<a id="introduccion-al-manual"></a>
### Introducción al manual

Git y GitHub forman la base del trabajo profesional con código en equipos de desarrollo modernos. Mientras Git se encarga del control de versiones en local, GitHub facilita la colaboración remota, la revisión de cambios y la organización del proyecto.

Este manual está diseñado para que comprendas ambos conceptos de forma progresiva y práctica, desde los fundamentos hasta flujos reales de colaboración.

<a id="objetivos-de-aprendizaje"></a>
### Objetivos de aprendizaje

Al completar este manual, serás capaz de:

1. Entender qué es Git y qué problema resuelve.

2. Diferenciar claramente Git de GitHub.

3. Crear y gestionar repositorios locales y remotos.

4. Aplicar flujos de trabajo con ramas, merges y pull requests.

5. Adoptar buenas prácticas de colaboración y seguridad.

<a id="como-usar-este-manual"></a>
### Cómo usar este manual

Este manual está diseñado para ser utilizado de múltiples maneras:

Lectura secuencial: recomendada para principiantes, siguiendo cada capítulo en orden.

Consulta rápida: útil para encontrar comandos o conceptos concretos.

Práctica guiada: cada parte incluye ejercicios orientados a situaciones reales.

<a id="prerrequisitos"></a>
### Prerrequisitos

Para aprovechar al máximo este manual, se recomienda tener:

- Conocimientos básicos de terminal o consola.

- Un editor de código (recomendado: VS Code).

- Git instalado en el equipo.

- Una cuenta en GitHub.

<a id="parte-i-fundamentos-de-git-y-control-de-versiones"></a>
## Parte I: Fundamentos de Git y control de versiones

<a id="capitulo-1-introduccion-a-git"></a>
### Capítulo 1: Introducción a Git

#### 1.1 ¿Qué es Git?

Git es un sistema de control de versiones distribuido. Permite registrar cambios en los archivos de un proyecto, recuperar versiones anteriores y trabajar de forma paralela sin perder historial.

#### 1.2 ¿Qué problema resuelve?

Git evita pérdidas de trabajo, facilita la trazabilidad de cambios y permite colaboración ordenada entre varias personas sobre el mismo código.

#### 1.3 Conceptos fundamentales

- Repositorio: proyecto gestionado por Git.

- Commit: confirmación de cambios con mensaje descriptivo.

- Rama: línea de trabajo independiente.

- Merge: integración de cambios entre ramas.

- Historial: secuencia de commits y relaciones entre ellos.

#### 1.4 Ventajas principales

- Historial completo y auditable.

- Reversión segura de cambios.

- Trabajo concurrente en equipo.

- Soporte en prácticamente todos los entornos de desarrollo.

<a id="capitulo-2-instalacion-y-configuracion-inicial"></a>
### Capítulo 2: Instalación y configuración inicial

#### 2.1 Instalación de Git

Git puede instalarse en Windows, macOS y Linux desde el sitio oficial:

https://git-scm.com/downloads

#### 2.2 Configuración global

Tras la instalación, define tu identidad:

```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu-correo@ejemplo.com"
git config --global init.defaultBranch main
```

#### 2.3 Verificación de la instalación

```bash
git --version
git config --list
```

#### 2.4 Inicializar un proyecto nuevo

```bash
mkdir proyecto-demo
cd proyecto-demo
git init
```

<a id="capitulo-3-flujo-basico-de-trabajo-en-git"></a>
### Capítulo 3: Flujo básico de trabajo en Git

#### 3.1 Estados de los archivos

En Git, los cambios pasan por tres zonas:

- Working directory (directorio de trabajo).

- Staging area (área de preparación).

- Repository (historial en commits).

#### 3.2 Comandos esenciales del día a día

```bash
git status
git add .
git commit -m "feat: descripcion del cambio"
```

#### 3.3 Consultar historial

```bash
git log --oneline --graph --decorate
```

#### 3.4 Deshacer cambios con seguridad

```bash
git restore archivo.txt
git restore --staged archivo.txt
```

<a id="parte-ii-trabajo-con-repositorios-remotos-y-github"></a>
## Parte II: Trabajo con repositorios remotos y GitHub

<a id="capitulo-4-introduccion-a-github"></a>
### Capítulo 4: Introducción a GitHub

#### 4.1 ¿Qué es GitHub?

GitHub es una plataforma que aloja repositorios Git en la nube y añade funcionalidades colaborativas como pull requests, issues, revisiones y automatizaciones.

#### 4.2 Git vs GitHub

- Git: herramienta local para versionar archivos.

- GitHub: servicio remoto para compartir y colaborar con repositorios Git.

#### 4.3 Conectar repositorio local y remoto

```bash
git remote add origin https://github.com/usuario/repositorio.git
git push -u origin main
```

#### 4.4 Clonar repositorios

```bash
git clone https://github.com/usuario/repositorio.git
```

<a id="capitulo-5-ramas-y-colaboracion"></a>
### Capítulo 5: Ramas y colaboración

#### 5.1 Creación y cambio de ramas

```bash
git checkout -b feature/login
git switch main
```

#### 5.2 Integración de ramas

```bash
git merge feature/login
```

#### 5.3 Estrategias de trabajo en equipo

- Feature branches (una rama por tarea).

- Pull request antes de fusionar.

- Integración frecuente para evitar conflictos grandes.

#### 5.4 Buenas prácticas colaborativas

- Commits pequeños y con contexto.

- Comunicación clara en PR e issues.

- Actualización frecuente de la rama principal.

<a id="capitulo-6-pull-requests-y-revision-de-codigo"></a>
### Capítulo 6: Pull requests y revisión de código

#### 6.1 ¿Qué es un pull request?

Es una solicitud para fusionar una rama con cambios dentro de otra (normalmente hacia `main`). Permite discusión técnica y revisión antes de integrar código.

#### 6.2 Estructura recomendada de un PR

- Título claro.

- Resumen de cambios.

- Contexto funcional.

- Pasos de prueba.

- Referencia a issue relacionada.

#### 6.3 Revisión de código

Una revisión efectiva busca:

- Correctitud del comportamiento.

- Legibilidad y mantenibilidad.

- Riesgos de seguridad o rendimiento.

- Cobertura de pruebas.

#### 6.4 Merge y cierre

Una vez aprobado, se fusiona el PR y se cierra la issue asociada si corresponde.

<a id="parte-iii-calidad-seguridad-y-buenas-practicas"></a>
## Parte III: Calidad, seguridad y buenas prácticas

<a id="capitulo-7-estrategia-de-commits-y-ramas"></a>
### Capítulo 7: Estrategia de commits y ramas

#### 7.1 Mensajes de commit recomendados

Formato sugerido:

- `feat:` nueva funcionalidad

- `fix:` corrección de error

- `docs:` documentación

- `refactor:` mejora interna

- `test:` pruebas

Ejemplos:

```text
feat(auth): implementar login por email
fix(api): corregir error de timeout
docs(readme): actualizar instalacion
```

#### 7.2 Nomenclatura de ramas

- `feature/nombre-corto`

- `fix/error-especifico`

- `docs/actualizacion-manual`

#### 7.3 Frecuencia y tamaño de commits

Conviene hacer commits pequeños y atómicos para facilitar revisiones y revertir cambios de forma controlada.

<a id="capitulo-8-autenticacion-y-seguridad"></a>
### Capítulo 8: Autenticación y seguridad

#### 8.1 HTTPS con token

GitHub ya no permite contraseña en HTTPS para operaciones de push/pull autenticadas. Debes usar un Personal Access Token.

#### 8.2 SSH como alternativa recomendada

```bash
ssh-keygen -t ed25519 -C "tu-correo@ejemplo.com"
ssh -T git@github.com
```

#### 8.3 Protección de secretos

- No subir claves, contraseñas ni tokens al repositorio.

- Mantener `.gitignore` actualizado.

- Usar variables de entorno y secretos del sistema CI/CD.

#### 8.4 Protección de ramas

En GitHub es recomendable activar reglas para `main`:

- Requerir PR para merge.

- Requerir revisiones aprobadas.

- Bloquear pushes directos.

<a id="capitulo-9-resolucion-de-problemas-frecuentes"></a>
### Capítulo 9: Resolución de problemas frecuentes

#### 9.1 Conflictos de merge

Cuando dos ramas modifican líneas incompatibles, Git solicita resolución manual de conflictos.

#### 9.2 Push rechazado (`non-fast-forward`)

```bash
git pull --rebase origin main
git push
```

#### 9.3 Commit equivocado antes de publicar

```bash
git commit --amend
```

#### 9.4 Revertir cambios publicados

```bash
git revert <hash_commit>
```

#### 9.5 Recuperar trabajo local

```bash
git reflog
```

<a id="parte-iv-ejercicios-y-practica-guiada"></a>
## Parte IV: Ejercicios y práctica guiada

<a id="capitulo-10-ejercicios-basicos"></a>
### Capítulo 10: Ejercicios básicos

1. Inicializa un repositorio y realiza tres commits con mensajes claros.

2. Crea un archivo `README.md` y versiona cambios progresivos.

3. Consulta historial con `git log --oneline`.

4. Deshaz un cambio en staging y otro en working directory.

<a id="capitulo-11-ejercicios-intermedios"></a>
### Capítulo 11: Ejercicios intermedios

1. Crea ramas `feature/ui` y `feature/api`.

2. Simula cambios en paralelo y realiza merge.

3. Genera un conflicto y resuélvelo manualmente.

4. Publica el repositorio en GitHub y sincroniza ramas.

<a id="capitulo-12-ejercicios-avanzados"></a>
### Capítulo 12: Ejercicios avanzados

1. Diseña un flujo completo con issues, ramas y PR.

2. Configura reglas de protección de rama en un repositorio de prueba.

3. Revisa un PR ajeno y deja comentarios técnicos accionables.

4. Documenta un procedimiento de rollback con `git revert`.

<a id="parte-v-conclusiones-y-recursos"></a>
## Parte V: Conclusiones y recursos

<a id="capitulo-13-conclusiones"></a>
### Capítulo 13: Conclusiones

Git y GitHub no son herramientas opcionales en equipos profesionales: son la infraestructura base para colaborar, auditar cambios y mantener calidad técnica. Dominar ambas mejora productividad y reduce riesgos en el ciclo de vida del software.

<a id="capitulo-14-referencias-y-recursos-adicionales"></a>
### Capítulo 14: Referencias y recursos adicionales

Recursos recomendados:

- Documentación oficial de Git: https://git-scm.com/doc

- Documentación oficial de GitHub: https://docs.github.com

- Guía de Conventional Commits: https://www.conventionalcommits.org

<a id="sobre-el-autor"></a>
### Sobre el autor

Julián González es formador en desarrollo y tecnologías web, enfocado en aprendizaje aplicado y material didáctico para entornos profesionales.

<a id="agradecimientos"></a>
### Agradecimientos

Gracias a los estudiantes y comunidades técnicas que impulsan la mejora continua mediante colaboración abierta.

<a id="licencia-y-uso"></a>
### Licencia y uso

Este manual se puede utilizar con fines educativos. Para reutilización comercial o redistribución modificada, se recomienda añadir atribución al autor original.
