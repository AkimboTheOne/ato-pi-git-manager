---
name: ato-git-changelog
description: Registra y actualiza en el changelog los cambios asociados a un pull request. Úsala cuando prepares cada PR o revises sus cambios antes de integrarlo.
---

# Registrar cambios de un pull request

Mantén un registro breve y organizado de los cambios incluidos en el PR actual. Lee `AGENTS.md`, las guías de contribución y la documentación de release del repositorio objetivo; sus instrucciones y convenciones determinan la ubicación, estructura y nivel de detalle.

1. Identifica el repositorio, la rama, el diff completo atribuible al PR y, si existe, su número, URL y título. Excluye cambios ajenos. Si el alcance del PR no se puede determinar con claridad, detente y consulta.
2. Busca el changelog documentado por el proyecto. Sigue su nombre, formato, secciones y estilo. Si hay una instrucción explícita que impide o excluye el changelog, informa el conflicto y detente.
3. Si no existe changelog ni convención documentada, crea `CHANGELOG.md` con `# Changelog`, `## Unreleased` y una sección por categoría aplicable de `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed` y `Security`, siguiendo el estilo Keep a Changelog. No agregues encabezados de categoría vacíos.
4. Resume el efecto relevante del cambio en una entrada concisa y clasifícala según la estructura del proyecto. Describe resultados verificables; no infieras comportamiento ni impacto a partir solo de nombres de archivos o commits. Conserva en la entrada una clave estable: usa el número o URL del PR cuando exista; antes de crear el PR, registra el nombre exacto de la rama fuente como referencia breve junto a la entrada. Cuando aparezca el número o URL, añádelo a esa misma entrada y conserva la referencia de rama. Respeta el formato de referencias del repositorio.
5. Mantén una entrada por PR. Busca primero por número o URL y luego por la referencia exacta de rama. Si el registro existente todavía no tiene esas referencias, usa el título solo como pista de migración y continúa únicamente si la coincidencia es inequívoca. Actualiza la entrada única para reflejar el diff actual; si hay varias coincidencias o no se puede identificar con seguridad, detente y consulta en vez de duplicar. Si no hay coincidencia, añade una entrada nueva con la clave estable indicada en el paso anterior.
6. Revisa el diff final para confirmar que la entrada describe los cambios del PR, está en la sección correcta y no duplica otra entrada. Informa el archivo y la sección modificados, o el motivo concreto por el que no pudiste actualizar el changelog.

Este skill registra cambios para revisión dentro del PR; no prepara commits, publica el PR, crea releases ni decide versiones.
