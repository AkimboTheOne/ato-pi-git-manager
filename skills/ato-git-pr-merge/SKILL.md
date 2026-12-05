---
name: ato-git-pr-merge
description: Integra pull requests según su revisión vigente y las protecciones del repositorio. Úsala cuando se solicite mergear un PR.
---

# Mergear un pull request revisado

No cambies de rama automáticamente durante ni después del merge. Deja el contexto local en la rama que estaba activa al iniciar la operación; cambiar a la rama base requiere una solicitud explícita.

Esta skill completa el flujo posterior a `$ato-git-pr-preparacion` y `$ato-git-review-gobernado`. La solicitud explícita de merge autoriza integrar el PR identificado; no autoriza omitir requisitos del repositorio ni sortear protecciones.

1. Identifica el PR por URL, número o contexto inequívoco. Usa `$github` si está disponible; si no, `gh`. Confirma repositorio, estado abierto, ramas y SHA actual. Pregunta solo si no puedes determinar un único PR.
2. Verifica el gate de GitMan en el dictamen integral más reciente para ese SHA: cabecera `## Revisión integral de GitMan`, resultado `SIN_HALLAZGOS` y `commit_id` y `Commit revisado` coincidentes exactamente. Acepta `APPROVED` o `COMMENTED` con `Revisión formal: NO DISPONIBLE (autor del PR)`; esto no reemplaza una aprobación formal exigida por el repositorio. Si falta un dictamen vigente, ejecuta `$ato-git-review-gobernado` una vez y vuelve a consultar. Detente ante `HALLAZGOS`, `INCOMPLETA` o `CHANGES_REQUESTED`. Un PR existente acredita su preparación; no repitas ese flujo.
3. Usa la información de GitHub para identificar bloqueos explícitos: PR cerrado, conflicto reportado, check requerido fallido o pendiente, o aprobación formal requerida que falte. Si una protección o requisito no es visible, no lo supongas ni investigues configuraciones externas indefinidamente: intenta el merge normal y deja que GitHub aplique sus protecciones. La ausencia de checks reportados no es un bloqueo. Nunca uses bypass, permisos administrativos ni auto-merge.
4. Si la persona indicó un método, úsalo. Si no, deja que el proveedor aplique el método predeterminado del repositorio; pregunta solo si el proveedor exige una elección y no hay un valor predeterminado o convención documentada.
5. Ejecuta el merge normal con `$github` o `gh pr merge`, vinculado al SHA que verificaste si la herramienta lo permite. No hagas merge local ni borres ramas como sustituto. Si el proveedor rechaza explícitamente el método porque no está permitido o disponible para ese repositorio, consulta los métodos habilitados y haz como máximo un reintento con uno permitido, manteniendo los gates y el mismo SHA cuando sea posible. No reintentes ante conflictos, checks, aprobaciones, reglas de rama u otro bloqueo de protección; comunica el motivo concreto y detente. Si el rechazo no aclara si es un problema de método o de protección, no pruebes alternativas: informa el motivo y detente. Nunca uses bypass para superar un rechazo.
6. Confirma en GitHub que el PR quedó integrado e informa URL, repositorio, ramas, método aplicado y commit de merge. Si no se completó, comunica el bloqueo observado.
