---
name: ato-git-review-parcial
description: Revisa de forma acotada un commit, archivos o un aspecto concreto de un cambio Git; cuando no se indica alcance, contrasta el estado actual con la rama de integración predeterminada. Úsala para una revisión preliminar con alcance definido.
---

# Revisión parcial de cambios Git

1. Delimita la revisión al commit, archivos o comportamiento indicado. Si no se indica un alcance concreto, usa por defecto la rama de integración del repositorio como base:
   - Prioriza la rama local `main` cuando exista.
   - Si no existe, identifica el remoto predeterminado a partir del upstream de la rama o del único remoto disponible y resuelve su rama desde el `HEAD` simbólico; si hay varios remotos y no puede determinarse cuál corresponde, sigue la convención documentada por `AGENTS.md` o pregunta antes de revisar.
   - Si la rama actual difiere de la base, revisa el estado actual frente a ella: cambios confirmados con `git diff BASE...HEAD`, cambios rastreados del árbol con `git diff BASE`, cambios preparados con `git diff --cached` y archivos no rastreados pertinentes con `git ls-files --others --exclude-standard`.
   - Si la rama actual es la base, revisa los cambios actuales del árbol y del índice con `git diff`, `git diff --cached` y los archivos no rastreados pertinentes.
   - Formula una pregunta de proposición solo cuando la situación del repositorio, la complejidad del cambio o la relación temática entre cambios haga ambiguo o insuficiente el alcance predeterminado. Presenta las alternativas de alcance y espera la decisión antes de analizar.
2. Si el cambio pertenece a un PR identificable con el contexto o `$github`, usa la aplicación conectada para leer sus datos si la operación está disponible y confirma su URL o número. En terminal puedes usar `gh pr view NUMERO` y `gh pr diff NUMERO`. Si no, usa `gh` u otra herramienta disponible. El PR es opcional: también puedes revisar un commit o cambio independiente.
3. Lee las instrucciones `AGENTS.md` aplicables y examina el cambio y su contexto inmediato en terminal con `git show COMMIT -- RUTAS` o `git diff BASE...HEAD -- RUTAS`, según corresponda. Busca defectos concretos dentro del alcance; no hagas una revisión integral del PR ni una búsqueda general del repositorio.
4. Comunica brevemente el alcance parcial y, si aplica, el PR relacionado antes de analizar. Presenta primero los hallazgos accionables y después indica riesgos o brechas relevantes para el alcance revisado. Aclara que el resultado no equivale a aprobar un PR completo.

Esta skill es de solo lectura: no edites archivos ni apliques correcciones.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
