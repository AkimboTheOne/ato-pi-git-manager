---
name: ato-git-review-gobernado
description: Revisa integralmente un pull request y publica hallazgos o el dictamen sin hallazgos en el mismo PR. Úsala cuando se solicite una revisión completa de PR.
---

# Revisión integral y dictamen de pull request

Conserva activa la rama fuente del PR durante la revisión y al terminar. No cambies a la rama base como paso implícito mientras el PR siga abierto.

Para cada invocación:

1. Lee las instrucciones `AGENTS.md` aplicables al repositorio y cualquier criterio de revisión documentado. Usa `$ato-gov-man:ato-gov-skill-governance` cuando esté disponible y resulte pertinente; no asumas una ruta local fija.
2. Identifica el PR con el contexto o la aplicación conectada `$github` cuando esté disponible; úsala para leer metadatos, diff y comentarios del PR si sus operaciones lo permiten. También puedes usar en terminal `gh pr view NUMERO`, `gh pr diff NUMERO` y `git diff BASE...HEAD` para verificar el cambio localmente. Confirma URL o número, estado, ramas base y fuente y SHA actual antes del análisis. Si la integración no cubre la lectura requerida, usa `gh` o la URL del PR con las herramientas disponibles. Si no se puede identificar, solicita URL o número válidos y detente sin publicar un dictamen. Si el PR no está abierto, puedes completar y reportar el análisis, pero no afirmes que se publicó un dictamen en GitHub.
3. Comunica en una línea el PR, el alcance integral y el criterio de cierre: cubrir todo el diff frente a su rama base, incluidas las partes pertinentes de archivos nuevos.
4. Analiza directamente el diff, el código relacionado y las verificaciones relevantes disponibles. Busca defectos concretos, regresiones, omisiones y duplicación introducida por el cambio. Documenta cualquier límite en las capacidades de revisión disponibles.
5. Clasifica el resultado de forma explícita:
   - `SIN_HALLAZGOS`: revisión integral completada sin defectos accionables. Puedes incluir recomendaciones no bloqueantes, riesgos o verificaciones pendientes, claramente separados de los hallazgos.
   - `HALLAZGOS`: existe uno o más defectos accionables. Describe cada uno con severidad, ubicación, evidencia, efecto y recomendación.
   - `INCOMPLETA`: con el PR identificado, no fue posible cubrir el diff integral o completar una comprobación necesaria. Explica qué quedó pendiente; no lo presentes como una revisión completa o aprobada.
6. Publica el resultado en el mismo PR, asociado al SHA exacto que revisaste. Usa la variante de revisión y comentarios de la [referencia común de salidas](../../references/formato-salidas.md), conservando una cabecera `## Revisión integral de GitMan` y los campos `Resultado de revisión integral: <SIN_HALLAZGOS|HALLAZGOS|INCOMPLETA>` y `Commit revisado: <SHA>`, seguidos del alcance, hallazgos y recomendaciones, riesgos y brechas de verificación. Mantén el dictamen legible y verificable; incluye las ubicaciones y evidencias en el cuerpo y añade comentarios en línea cuando la herramienta permita anclarlos con precisión.
   - Para `SIN_HALLAZGOS`, envía una revisión `APPROVE` con el dictamen y cualquier recomendación no bloqueante.
   - Para `HALLAZGOS`, envía `REQUEST_CHANGES` con los hallazgos y recomendaciones.
   - Para `INCOMPLETA`, envía `COMMENT`; no la presentes como aprobación ni revisión completa.
   Usa `$github` para publicar la revisión cuando la operación esté disponible; si no, usa `gh pr review` con la acción correspondiente. Si GitHub no permite enviar `APPROVE` o `REQUEST_CHANGES` porque quien revisa es el autor del PR, publica el mismo dictamen como `COMMENT` e incluye `Revisión formal: NO DISPONIBLE (autor del PR)`. El comentario conserva el resultado: `SIN_HALLAZGOS` acredita el dictamen de GitMan, pero no cuenta como aprobación formal de GitHub; `HALLAZGOS` debe informarse y valorarse según el contexto y las reglas del repositorio. Una solicitud formal de cambios o protección exigida por el proveedor sigue aplicando. Si falla la publicación por otra causa, no afirmes que el resultado quedó registrado.
7. Verifica en GitHub que la revisión se registró para el SHA revisado con el resultado esperado (`APPROVED`, `CHANGES_REQUESTED` o `COMMENTED`, según la acción). Si la cabeza del PR cambió durante el análisis o publicación, no atribuyas el dictamen al nuevo SHA: informa el cambio y vuelve a revisar solo ante una nueva petición o cuando el flujo superior lo requiera.
8. Reporta primero los hallazgos accionables y después el resultado publicado, su estado y SHA; resume también recomendaciones, riesgos o brechas relevantes. Agrupa por causa sin fusionar problemas distintos y completa la revisión integral.

Esta skill no edita archivos ni aplica correcciones al código. La publicación de la revisión en el PR es su único efecto remoto. No inicies otra revisión integral automáticamente; requiere una petición explícita o un cambio material. Si reaparece un fallo de la misma causa, detén el ciclo y comunica la causa de diseño y los riesgos pendientes según `AGENTS.md`.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
