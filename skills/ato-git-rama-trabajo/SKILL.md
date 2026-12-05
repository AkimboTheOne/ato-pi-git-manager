---
name: ato-git-rama-trabajo
description: Úsala cuando la persona pida crear una rama de trabajo y llevar a ella los cambios locales actuales con un contexto de tarea claro.
---

# Crear una rama de trabajo con contexto

Prepara una rama de trabajo antes de continuar cambios en el repositorio. Identifica la base y el alcance, propone un nombre coherente y conserva en la nueva rama el estado local aprobado. Esta skill no crea commits, no hace push ni abre un pull request.

## Procedimiento

1. En terminal, confirma la raíz y la rama actual con `git rev-parse --show-toplevel`, `git branch --show-current` y `git status --short --branch`. Revisa `git diff`, `git diff --cached` y la lista `git ls-files --others --exclude-standard`; abre las rutas no rastreadas pertinentes para entender el contenido. Si es necesario, `git diff --no-index /dev/null RUTA` muestra un archivo nuevo (su código de salida 1 indica que hay diferencias). Consulta `git log -5 --oneline --decorate` cuando ayude.
2. Resume el contexto del cambio: objetivo, base desde la que se trabajará, archivos staged/unstaged/untracked y si el cambio parece `feat`, `fix`, `docs` u otra clase. Usa `AGENTS.md`, convenciones de ramas y el historial del repositorio. Si hay cambios de tareas distintas o no se puede establecer qué se debe llevar, pregunta antes de continuar.
3. Propón un nombre de rama acorde a la convención del proyecto; para una funcionalidad, sugiere `feat/<slug>` si el repositorio acepta prefijos con `/`, y para correcciones `fix/<slug>`. Si no hay convención, usa un nombre corto basado en el objetivo. Confirma que el nombre no exista con `git branch --list NOMBRE`.
4. Presenta el contexto, la rama base observada, el nombre propuesto y el conjunto de cambios que se conservará. Solicita confirmación explícita antes de crear o cambiar de rama. No interpretes el nombre sugerido ni la invocación de la skill como aprobación del nombre o del alcance.
5. Tras la confirmación, crea y activa la rama desde la rama actual mediante `git switch -c NOMBRE`. Esto conserva los cambios locales que Git puede llevar sin sobrescribir contenido. No uses stash, reset, checkout forzado ni limpiezas para superar un bloqueo.
6. Verifica en terminal con `git branch --show-current`, `git status --short --branch`, `git diff`, `git diff --cached` y `git ls-files --others --exclude-standard`. Informa el nombre de rama, la base observada, el estado de los cambios y cualquier diferencia respecto al contexto aprobado.

Si el nombre ya existe, hay cambios que `git switch` no puede conservar, el repositorio está en estado ambiguo o el comando falla, detente e informa el estado. No borres ni muevas cambios para reintentar. Si el repositorio no tiene commits todavía, conserva la rama inicial sin commits como base y deja claro que no hay un ancestro commit; crea la rama desde ese estado solo con confirmación explícita.

No cambies de rama con cambios locales ajenos al objetivo sin aprobación. No uses `$github`: esta acción solo modifica refs y contexto local de Git.
