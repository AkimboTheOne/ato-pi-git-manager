---
name: ato-git-commit-local
description: Úsala cuando la persona solicite crear un commit local; resume los cambios, propone el mensaje y pide confirmación antes de preparar o confirmar el commit.
---

# Crear un commit local

Prepara un commit local a partir de cambios confirmados por la persona. Genera un asunto y, si ayuda, un cuerpo que resuma el cambio según el diff real y las convenciones del repositorio. Usa Conventional Commits cuando sea compatible con el estilo documentado; clasifica como `feat` solo si el cambio añade funcionalidad.

## Procedimiento

1. Confirma la raíz y el estado con `git rev-parse --show-toplevel` y `git status --short --branch`. Si no hay repositorio, o no hay cambios para confirmar, informa y detente. No inicialices un repositorio como efecto lateral.
   Si la persona también pide crear una rama de trabajo o el repositorio exige no confirmar cambios en la rama actual, invoca primero `$ato-git-rama-trabajo` y continúa solo después de verificar el contexto y la rama activa.
2. Inspecciona `git diff`, `git diff --cached` y la lista de archivos no rastreados. Revisa el diff completo de cada ruta candidata. Conserva cambios ajenos y excluye secretos, archivos generados o contenido no solicitado; si ya hay cambios staged ajenos al objetivo, no los incluyas ni los desstages: explica el conflicto y acuerda cómo delimitar el commit antes de seguir.
3. Determina las rutas que integrarían el commit y redacta el mensaje. Usa el historial reciente con `git log -5 --oneline` para identificar idioma y formato si existe una convención. Elige el tipo por el impacto observado (`feat`, `fix`, `docs`, `refactor`, `perf`, `test`, `build`, `ci` o `chore`); no fuerces `feat`. Añade un cuerpo breve cuando el asunto no explique claramente el propósito o consecuencias.
4. Antes de ejecutar `git add` o `git commit`, presenta las rutas, el asunto y el cuerpo propuestos, y solicita confirmación explícita. No avances hasta recibirla. Esta confirmación solo cubre ese alcance y ese mensaje.
5. Tras la confirmación, prepara solo las rutas aprobadas usando `git add -- RUTA1 RUTA2` y revisa `git diff --cached` y `git status --short`. Si el contenido preparado difiere del que se aprobó, detente, presenta el nuevo diff y vuelve a solicitar confirmación.
6. Si coincide, crea el commit local con el mensaje aprobado mediante `git commit -m "ASUNTO"`; si se propuso un cuerpo, añade otro `-m "CUERPO"`. Después verifica con `git status --short --branch` y `git log -1 --oneline`; informa el hash y el mensaje resultantes.

No hagas push, no crees ni cambies tags, no uses `--amend`, no reescribas historial y no confirmes cambios staged preexistentes que no hayan sido incluidos en el alcance aprobado. No uses `$github`: esta skill solo crea commits en el repositorio local. Si falla un hook o `git commit`, conserva el estado y comunica el error sin repetir ni saltar verificaciones automáticamente.
