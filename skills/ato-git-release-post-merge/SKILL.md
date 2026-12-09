---
name: ato-git-release-post-merge
description: Coordina la publicación de un cambio ya integrado sin cambiar la rama activa. Úsala cuando se solicite publicar un PR o cambio después del merge.
---

# Publicar después del merge

1. Identifica el cambio integrado y confirma en el proveedor que el PR está mergeado o que el commit pertenece a la rama de publicación. Obtén la rama objetivo y SHA integrado; no uses la rama activa local como sustituto.
2. Si el estado o SHA no se puede confirmar, detente antes de publicar y explica qué dato falta. No cambies de rama, no hagas reset ni reescribas historial local.
3. Transfiere la publicación a `$ato-git-release-publicacion`, conservando el SHA integrado y las instrucciones del repositorio. Esa skill evalúa las revisiones y valida los requisitos aplicables, la versión, el tag y los artefactos.
4. Verifica el resultado remoto y reporta tag, versión, commit objetivo, enlace del release y cualquier bloqueo. No declares éxito sin confirmación del proveedor.

Esta skill coordina; no mergea PRs ni publica en segundo plano. La invocación para publicar autoriza el tag y release según la política del repositorio, nunca un bypass de sus protecciones.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
