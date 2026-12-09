---
name: ato-git-rama-trabajo
description: Crea una rama de trabajo con contexto claro y conserva en ella los cambios locales actuales. Úsala cuando la persona pida preparar una rama para continuar una tarea.
---

# Crear una rama de trabajo con contexto

Prepara una rama de trabajo antes de continuar cambios en el repositorio. Identifica la base y el alcance, propone un nombre coherente y conserva en la nueva rama el estado local aprobado. Esta skill no crea commits, no hace push ni abre un pull request.

## Procedimiento

1. En terminal, confirma la raíz y la rama actual con `git rev-parse --show-toplevel`, `git branch --show-current` y `git status --short --branch`. Revisa `git diff`, `git diff --cached` y la lista `git ls-files --others --exclude-standard`; abre las rutas no rastreadas pertinentes para entender el contenido. Si es necesario, `git diff --no-index /dev/null RUTA` muestra un archivo nuevo (su código de salida 1 indica que hay diferencias). Consulta `git log -5 --oneline --decorate` cuando ayude.
2. Resume el objetivo, la base propuesta y los archivos staged/unstaged/untracked. Clasifica el cambio por su propósito usando `AGENTS.md`, las convenciones de ramas y el historial. Si hay cambios de tareas distintas o no se puede establecer qué se debe llevar, pregunta antes de continuar.
3. Elige un prefijo de esta lista y forma `prefijo/<slug>` con un slug breve, específico, en minúsculas y separado por guiones:

   | Prefijo | Úsalo para |
   | --- | --- |
   | `feat/` | Añadir una capacidad o comportamiento nuevo. |
   | `fix/` | Corregir un defecto o comportamiento incorrecto. |
   | `docs/` | Cambiar documentación sin modificar el comportamiento. |
   | `refactor/` | Reorganizar código o estructura sin cambiar el comportamiento esperado. |
   | `perf/` | Mejorar rendimiento sin cambiar el comportamiento esperado. |
   | `test/` | Añadir o corregir pruebas sin cambiar producto o documentación como objetivo principal. |
   | `build/` | Cambiar el empaquetado, las dependencias o el proceso de build. |
   | `ci/` | Cambiar integración continua o automatización de validaciones. |
   | `chore/` | Mantenimiento que no encaja en las categorías anteriores. |

   Elige una sola categoría según el propósito principal; si un cambio tiene varios efectos, clasifícalo por su resultado principal. Usa prefijos adicionales solo si el repositorio ya los documenta. Para GitMan, no propongas `release/` ni ramas de backport como parte del flujo estándar: `main` es su rama normal de integración y publicación. En otros repositorios, sigue sus propias instrucciones y convenciones; no traslades la política de ramas de GitMan. Confirma que el nombre propuesto no exista con `git branch --list NOMBRE`.
4. Presenta brevemente la base, el nombre elegido y los cambios que conservarás. Si la solicitud es preparar una rama de trabajo, la invocación autoriza crearla y cambiar a ella; no pidas aprobación adicional del nombre. Si hay cambios ajenos al objetivo o no puedes delimitar con seguridad qué conservar, detente y pregunta.
5. Crea y activa la rama desde la rama actual con `git switch -c NOMBRE`. Esto conserva los cambios locales que Git puede llevar sin sobrescribir contenido. No uses stash, reset, checkout forzado ni limpiezas para superar un bloqueo.
6. Verifica en terminal con `git branch --show-current`, `git status --short --branch`, `git diff`, `git diff --cached` y `git ls-files --others --exclude-standard`. Informa el nombre de rama, la base observada, el estado de los cambios y cualquier diferencia respecto al contexto aprobado.

Si el nombre ya existe, hay cambios que `git switch` no puede conservar, el repositorio está en estado ambiguo o el comando falla, detente e informa el estado. No borres ni muevas cambios para reintentar. Si el repositorio no tiene commits todavía, conserva la rama inicial sin commits como base y crea la rama desde ese estado cuando la intención de crearla sea clara; deja claro que no hay un ancestro commit.

No cambies de rama con cambios locales ajenos al objetivo sin aprobación. No uses `$github`: esta acción solo modifica refs y contexto local de Git.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
