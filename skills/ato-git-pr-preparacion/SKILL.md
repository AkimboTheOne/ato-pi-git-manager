---
name: ato-git-pr-preparacion
description: Prepara cambios locales para revisión en GitHub y crea o actualiza el pull request cuando se solicita. Úsala para preparar o publicar un PR.
---

# Preparar un pull request

1. Identifica el repositorio, la rama fuente y los cambios asociados al objetivo. Lee las instrucciones del repositorio y sigue sus convenciones de ramas cuando estén documentadas; no impongas una convención heredada ni cambies de rama automáticamente. Mantén activa la rama fuente al completar el flujo, aunque el PR permanezca abierto. La invocación de esta skill autoriza preparar y publicar el PR, incluido el push necesario, cuando repositorio y ramas puedan determinarse con claridad. Si pide crear una rama para el cambio, invoca `$ato-git-rama-trabajo` antes de continuar.
2. En terminal, inspecciona `git status --short --branch`, `git remote -v`, `git branch -vv` y, cuando ayude, `git log -5 --oneline --decorate`. Incluye solo el trabajo atribuible al objetivo. Si hay cambios ajenos, mezclados o dudosos, detente antes de preparar commits o publicar.
3. Revisa el diff completo con `git diff <base>...<head>` y `git diff --cached`; identifica los requisitos de validación documentados por el repositorio. Si el proyecto usa SemVer y el PR consolida un cambio que requiere versión, invoca `$ato-git-semver-validacion` para inferir el incremento desde el impacto del cambio. Actualiza la fuente autoritativa y todos los artefactos que la política del proyecto obliga a sincronizar dentro del mismo PR; valida el diff antes de continuar. No presupongas que existe un archivo `VERSION` ni impongas SemVer a proyectos que no lo usan.
4. Si la persona solicita explícitamente un borrador sin publicarlo, presenta título, descripción, base y fuente propuestas. En el uso normal de esta skill, completa el flujo de PR: prepara un commit con `$ato-git-commit-local` para los cambios relacionados que aún no estén confirmados, sin pedir una solicitud de commit separada ni aprobación del mensaje; luego haz push mediante `git push REMOTO RAMA`, sin force-push. Usa `$github` para buscar y crear o actualizar el PR cuando sus operaciones estén disponibles; si no, usa comandos `gh pr`.
5. Actualiza el único PR coincidente o crea uno dirigido a la rama base confirmada. Si hay varios candidatos o el destino no está claro, detente y consulta. Al redactar o actualizar el título y cuerpo, sigue la variante de pull request de la [referencia común de salidas](../../references/formato-salidas.md), alineada con el cambio, las verificaciones realmente realizadas y las convenciones del repositorio. No mergees el PR: requiere una instrucción explícita para esa operación.
6. Si la acción remota no puede completarse, informa el estado alcanzado y el bloqueo. No simules operaciones de GitHub si las herramientas o la autenticación no están disponibles.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
