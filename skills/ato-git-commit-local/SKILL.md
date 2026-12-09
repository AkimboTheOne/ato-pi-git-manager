---
name: ato-git-commit-local
description: Prepara un commit local sin pedir aprobación adicional del mensaje. Úsala cuando la persona pida confirmar cambios del repositorio o una skill de flujo necesite el commit para completar la tarea autorizada.
---

# Crear un commit local

Prepara un commit local de los cambios solicitados o que una skill de flujo superior necesite confirmar para completar la tarea autorizada. Genera un asunto y, si ayuda, un cuerpo que resuma el cambio según el diff real y las convenciones del repositorio. Usa Conventional Commits cuando sea compatible con el estilo documentado; clasifica como `feat` solo si el cambio añade funcionalidad. No pidas aprobación adicional del mensaje.

## Procedimiento

1. Confirma la raíz y el estado con `git rev-parse --show-toplevel` y `git status --short --branch`. Si no hay repositorio, o no hay cambios para confirmar, informa y detente. No inicialices un repositorio como efecto lateral.
   Si la persona también pide crear una rama de trabajo o el repositorio exige no confirmar cambios en la rama actual, invoca primero `$ato-git-rama-trabajo` y continúa después de verificar el contexto y la rama activa.
2. Inspecciona `git diff`, `git diff --cached` y la lista de archivos no rastreados. Revisa el diff completo de cada ruta candidata. Conserva cambios ajenos y excluye secretos, archivos generados o contenido no solicitado; si cambios staged ajenos impiden separar el alcance solicitado con seguridad, detente y explica el conflicto.
3. Determina las rutas que integrarían el commit y redacta el mensaje. Usa el historial reciente con `git log -5 --oneline` para identificar idioma y formato si existe una convención. Elige el tipo por el impacto observado (`feat`, `fix`, `docs`, `refactor`, `perf`, `test`, `build`, `ci` o `chore`); no fuerces `feat`. Añade un cuerpo breve cuando el asunto no explique claramente el propósito o consecuencias.
4. Presenta las rutas y el mensaje que usarás; prepara solo las rutas relacionadas mediante `git add -- RUTA1 RUTA2` y revisa `git diff --cached` y `git status --short`. No incluyas contenido ajeno ni staged preexistente.
5. Crea el commit local con `git commit -m "ASUNTO"`; si se propuso un cuerpo, añade otro `-m "CUERPO"`. Después verifica con `git status --short --branch` y `git log -1 --oneline`; informa el hash y el mensaje resultantes.

No hagas push, no crees ni cambies tags, no uses `--amend`, no reescribas historial y no confirmes cambios staged preexistentes que no hayan sido incluidos en el alcance aprobado. No uses `$github`: esta skill solo crea commits en el repositorio local. Si falla un hook o `git commit`, conserva el estado y comunica el error sin repetir ni saltar verificaciones automáticamente.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
