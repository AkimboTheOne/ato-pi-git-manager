---
name: ato-git-pr-merge
description: Integra en la rama base un pull request preparado y revisado, tras comprobar su estado, aprobaciones y verificaciones. Úsala cuando se solicite mergear un PR que ya pasó por preparación y revisión integral.
---

# Mergear un pull request revisado

No cambies de rama automáticamente durante ni después del merge. Deja el contexto local en la rama que estaba activa al iniciar la operación; cambiar a la rama base requiere una solicitud explícita.

Esta skill completa el flujo posterior a `$ato-git-pr-preparacion` y `$ato-git-review-gobernado`. La solicitud explícita de merge autoriza integrar el PR identificado; no autoriza omitir requisitos del repositorio ni sortear protecciones.

1. Identifica el PR por URL, número o contexto inequívoco. Usa `$github` si está disponible para consultar el PR; si no, usa `gh pr view NUMERO` y las operaciones `gh pr` correspondientes. Confirma repositorio, estado abierto, rama base, rama fuente y SHA actual de la cabeza. Si falta contexto para identificar un único PR, pregunta antes de actuar.
2. Comprueba que el PR fue preparado y cuenta con el dictamen integral enviado más reciente para la cabeza actual: cabecera `## Revisión integral de GitMan`, resultado `SIN_HALLAZGOS` y `commit_id` y `Commit revisado` coincidentes exactamente con el SHA. Acepta `APPROVED` o `COMMENTED` con `Revisión formal: NO DISPONIBLE (autor del PR)` como gate de GitMan; esto no sustituye una aprobación formal que las reglas del repositorio requieran. No aceptes `CHANGES_REQUESTED`, `DISMISSED`, `PENDING`, `HALLAZGOS` ni `INCOMPLETA`. Si falta dictamen vigente, ejecuta `$ato-git-review-gobernado` y vuelve a consultar. La preparación puede acreditarse por el PR existente; no la repitas si no hace falta actualizarlo.
3. Comprueba aprobaciones y conversaciones requeridas, checks reportados, conflictos y mergeabilidad. Usa las reglas documentadas del repositorio y los datos accesibles de GitHub. Un requisito explícito fallido o en curso bloquea. Cero checks/statuses reportados significa que no hay checks observados; no lo trates por sí solo como un check pendiente. Si no puedes leer la protección, intenta una vía disponible como `gh`; si aún es desconocida, no inventes una regla: continúa con el merge normal y deja que GitHub aplique las protecciones efectivas. Nunca uses bypass, permisos administrativos ni auto-merge para superar un bloqueo.
4. Usa el método de merge permitido y configurado por el repositorio. Si hay más de un método válido y la configuración o las instrucciones no determinan cuál corresponde, pregunta cuál usar. No habilites auto-merge ni cierres el PR en lugar de mergearlo, salvo solicitud explícita.
5. Ejecuta el merge normal con `$github` si está disponible; si no, usa `gh pr merge` con el método confirmado. No hagas merge local ni borres ramas como sustituto. Si GitHub rechaza la operación, informa el motivo concreto y detente; no pruebes métodos alternativos para eludir reglas.
6. Confirma el resultado en GitHub. Informa URL o número del PR, repositorio, ramas, método usado y commit de merge o estado final. Si no se completó, indica el bloqueo observado sin afirmar que quedó integrado.
