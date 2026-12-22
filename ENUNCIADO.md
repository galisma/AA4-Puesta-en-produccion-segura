# AA4

Hola a todos,

Ya tenéis disponible la cuarta entrega de la asignatura, que es grupal. En esta práctica damos el salto a la puesta en producción segura, creando un pipeline completo de despliegue seguro que refleje cómo se trabaja hoy en entornos DevSecOps: control de versiones, integración continua, automatización del despliegue, análisis de seguridad y detección temprana de fallos.

Crearemos una aplicación mínima en Go que muestre una imagen en el navegador y será el proyecto que desplegaremos.
La funcionalidad es intencionadamente simple. Lo que se evalúa es cómo la ponéis en producción de forma segura, no la complejidad de la aplicación.

Para esta actividad usaremos los mismos servidores de Bastionados, si no tenéis servidor asignado ya de esa asignatura que me escriba un miembro del grupo.

## Objetivo de la actividad

El objetivo es que vuestro grupo diseñe e implemente un sistema de despliegue seguro y automatizado, aplicando las prácticas reales de un pipeline CI/CD moderno:

- Control de versiones seguro (repositorio, ramas, políticas).
- Integración continua con build, pruebas y análisis de seguridad.
- Despliegue automatizado (staging/producción).
- Mecanismos de detección de fallos y monitorización.
- Documentación clara y un plan de recuperación ante desastres.

## Aplicación en Go

Cada grupo debe crear una aplicación simple en Go con:

- Un servidor HTTP básico.
- Una ruta `/` que muestre una imagen (por ejemplo, `static/logo.png`).
- Un build con `go build`.
- Al menos un test mínimo para integrarlo en el pipeline.

## Resumen basado en la rúbrica

### 1) Sistema de control de versiones

- Repositorio configurado correctamente.
- Ramas bien definidas.
- Políticas de merge y protección de ramas.
- Permisos y accesos seguros.

### 2) Integración continua

- Build automático de la aplicación Go.
- Ejecución de tests.
- Análisis de seguridad/código estático (SAST).
- Despliegue automatizado

### 3) Detección de fallos

- Logs estructurados o centralizados.
- Métricas y alertas.
- Evidencias de que detectáis un fallo o evento anómalo.

### 4) Informe final (PDF)

Debe incluir:

- Explicación del sistema de control de versiones.
- Pipeline completo de CI/CD con evidencias.
- Mecanismos de detección de fallos.
- Plan de recuperación ante desastres (DRP) bien explicado.
- Capturas, justificaciones y pasos seguidos.

## Algunos consejos para guiaros

- Empezad por crear el repositorio del grupo y definir roles (CI, Go, despliegue, monitorización, documentación…).
- Trabajad de forma incremental: primero el repositorio, luego el build, después los tests, luego el SAST, etc.
- Os recomiendo usar github para crear el pipeline.
- Para logs y monitorización podéis usar:
  - Logs locales + explicación de cómo los centralizaríais,
  - Prometheus/Grafana (si queréis),
  - alertas sencillas por email/Discord/Slack.
