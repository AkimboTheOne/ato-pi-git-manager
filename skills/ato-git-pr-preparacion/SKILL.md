---
name: ato-git-pr-preparacion
description: Prepara cambios locales para revisión en GitHub y crea o actualiza el pull request cuando se solicita. Úsala para preparar o publicar un PR.
---

# Preparar un pull request

1. Confirma el repositorio, la rama fuente y los cambios asociados al objetivo. Lee las instrucciones del repositorio y sigue sus convenciones de ramas cuando estén documentadas; no impongas una convención heredada ni cambies de rama automáticamente. Si la persona pide crear una rama para el cambio, invoca `$ato-git-rama-trabajo` antes de preparar commits o el PR.
2. En terminal, inspecciona `git status --short --branch`, `git remote -v`, `git branch -vv` y, cuando ayude, `git log -5 --oneline --decorate`. Incluye solo el trabajo atribuible al objetivo. Si hay cambios ajenos, mezclados o dudosos, detente antes de preparar commits o publicar.
3. Revisa el diff completo con `git diff <base>...<head>` y `git diff --cached`; identifica los requisitos de validación documentados por el repositorio. Si el proyecto usa SemVer y el PR consolida un cambio que requiere versión, invoca `$ato-git-semver-validacion` para inferir el incremento desde el impacto del cambio. Actualiza la fuente autoritativa y todos los artefactos que la política del proyecto obliga a sincronizar dentro del mismo PR; valida el diff antes de continuar. No presupongas que existe un archivo `VERSION` ni impongas SemVer a proyectos que no lo usan.
4. Si el usuario pide preparar el PR como borrador, presenta título, descripción, base y fuente propuestas sin publicar. Si pide crear o actualizar el PR, el push de la rama fuente y la creación o actualización del PR están autorizados como pasos necesarios, siempre que repositorio y destinos estén claros. Prepara commits solo cuando también lo haya solicitado; invoca `$ato-git-commit-local` y continúa sin confirmación redundante para el alcance solicitado. Haz push mediante `git push REMOTO RAMA`, sin force-push. Usa `$github` para buscar y crear o actualizar el PR cuando sus operaciones estén disponibles; si no, usa comandos `gh pr`.
5. Actualiza el único PR coincidente o crea uno dirigido a la rama base confirmada. Si hay varios candidatos o el destino no está claro, detente y consulta. Deja el título y cuerpo alineados con el cambio y las verificaciones realmente realizadas. No mergees el PR salvo que el usuario lo solicite por separado.
6. Si la acción remota no puede completarse, informa el estado alcanzado y el bloqueo. No simules operaciones de GitHub si las herramientas o la autenticación no están disponibles.
