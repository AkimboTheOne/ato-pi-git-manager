---
name: ato-git-pr-merge
description: Integra en la rama base un pull request preparado y revisado, tras comprobar su estado, aprobaciones y verificaciones. Úsala cuando se solicite mergear un PR que ya pasó por preparación y revisión integral.
---

# Mergear un pull request revisado

Esta skill completa el flujo posterior a `$ato-git-pr-preparacion` y `$ato-git-review-gobernado`. La solicitud explícita de merge autoriza integrar el PR identificado; no autoriza omitir requisitos del repositorio ni sortear protecciones.

1. Identifica el PR por URL, número o contexto inequívoco. Usa `$github` si está disponible para consultar el PR; si no, usa `gh pr view NUMERO` y las operaciones `gh pr` correspondientes. Confirma repositorio, estado abierto, rama base, rama fuente y SHA actual de la cabeza. Si falta contexto para identificar un único PR, pregunta antes de actuar.
2. Comprueba que el PR fue preparado y revisado integralmente. Usa el resultado de `$ato-git-review-gobernado` de esta conversación o consulta las revisiones y conversaciones registradas en GitHub. Si no hay evidencia de revisión integral, vuelve a ejecutar esa skill antes del merge. Si la revisión señaló hallazgos pendientes, el PR cambió desde el SHA revisado, o hubo cambios materiales sin revisar, detente y solicita completar la revisión. La preparación puede acreditarse por el PR existente y su correspondencia clara con la solicitud; no repitas `$ato-git-pr-preparacion` si no hace falta actualizarlo.
3. Antes de integrar, verifica el estado más reciente del PR: aprobaciones requeridas vigentes para la cabeza actual, checks requeridos completados y exitosos, conversaciones o solicitudes de cambio pendientes, conflictos y estado de mergeabilidad. Consulta las reglas del repositorio o del PR si están disponibles. Si un requisito es fallido, pendiente, desconocido o incompatible con el merge, detente y explica qué falta; no omitas revisiones, checks ni protecciones mediante permisos administrativos o flags de bypass.
4. Usa el método de merge permitido y configurado por el repositorio. Si hay más de un método válido y la configuración o las instrucciones no determinan cuál corresponde, pregunta cuál usar. No habilites auto-merge ni cierres el PR en lugar de mergearlo, salvo solicitud explícita.
5. Ejecuta el merge con `$github` si la operación está disponible; si no, usa `gh pr merge` con el método confirmado. No hagas merge local de la rama ni borres ramas como sustituto. Si GitHub rechaza la operación o el estado cambió durante la ejecución, no intentes sortear el bloqueo: vuelve a inspeccionar y reporta el estado.
6. Confirma el resultado en GitHub. Informa URL o número del PR, repositorio, ramas, método usado y commit de merge o estado final. Si no se completó, indica el bloqueo observado sin afirmar que quedó integrado.
