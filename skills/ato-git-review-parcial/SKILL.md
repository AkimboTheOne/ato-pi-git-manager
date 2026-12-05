---
name: ato-git-review-parcial
description: Revisa de forma acotada un commit, archivos o un aspecto concreto de un cambio Git. Úsala para feedback preliminar; no sustituye una revisión integral de PR.
---

# Revisión parcial de cambios Git

1. Delimita la revisión al commit, archivos o comportamiento indicado. Si no hay un alcance concreto, solicítalo antes de revisar.
2. Si el cambio pertenece a un PR identificable con el contexto o `$github`, usa la aplicación conectada para leer sus datos si la operación está disponible y confirma su URL o número. En terminal puedes usar `gh pr view NUMERO` y `gh pr diff NUMERO`. Si no, usa `gh` u otra herramienta disponible. El PR es opcional: también puedes revisar un commit o cambio independiente.
3. Lee las instrucciones `AGENTS.md` aplicables y examina el cambio y su contexto inmediato en terminal con `git show COMMIT -- RUTAS` o `git diff BASE...HEAD -- RUTAS`, según corresponda. Busca defectos concretos dentro del alcance; no hagas una revisión integral del PR ni una búsqueda general del repositorio.
4. Comunica brevemente el alcance parcial y, si aplica, el PR relacionado antes de analizar. Presenta primero los hallazgos accionables y después indica riesgos o brechas relevantes para el alcance revisado. Aclara que el resultado no equivale a aprobar un PR completo.

Esta skill es de solo lectura: no edites archivos ni apliques correcciones.
