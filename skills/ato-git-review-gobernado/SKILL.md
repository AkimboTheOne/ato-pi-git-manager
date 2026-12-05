---
name: ato-git-review-gobernado
description: Realiza una revisión integral y de solo lectura de cambios asociados a un pull request. Úsala cuando se solicite revisar un PR completo o se invoque $ato-git-review-gobernado.
---

# Revisión integral de pull request

Para cada invocación:

1. Lee las instrucciones `AGENTS.md` aplicables al repositorio y cualquier criterio de revisión documentado. Usa `$ato-ai-skill-governance` cuando esté disponible y resulte pertinente; no asumas una ruta local fija.
2. Identifica el PR con el contexto o la aplicación conectada `$github` cuando esté disponible; úsala para leer metadatos, diff y comentarios del PR si sus operaciones lo permiten. También puedes usar en terminal `gh pr view NUMERO`, `gh pr diff NUMERO` y `git diff BASE...HEAD` para verificar el cambio localmente. Confirma URL o número, estado y ramas base y fuente antes del análisis. Si la integración no cubre la lectura requerida, usa `gh` o la URL del PR con las herramientas disponibles. Si no se puede identificar, solicita URL o número válidos; no sustituyas esta revisión por una revisión local sin PR.
3. Comunica en una línea el PR, el alcance integral y el criterio de cierre: cubrir todo el diff frente a su rama base, incluidas las partes pertinentes de archivos nuevos.
4. Analiza directamente el diff, el código relacionado y las verificaciones relevantes disponibles. Busca defectos concretos, regresiones, omisiones y duplicación introducida por el cambio. Documenta cualquier límite en las capacidades de revisión disponibles.
5. Reporta primero los hallazgos accionables, con ubicación y evidencia; después resume riesgos o brechas de verificación relevantes. Agrupa por causa sin fusionar problemas distintos y completa la revisión del alcance integral.

Esta skill es de solo lectura: no edites archivos ni apliques correcciones. No inicies otra revisión integral automáticamente; requiere una petición explícita o un cambio material. Si reaparece un fallo de la misma causa, detén el ciclo y comunica la causa de diseño y los riesgos pendientes según `AGENTS.md`.
