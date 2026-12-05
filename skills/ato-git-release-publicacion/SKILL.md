---
name: ato-git-release-publicacion
description: Valida y publica un release con la versión integrada, su tag y los paquetes documentados. Úsala cuando la persona solicite publicar una versión ya integrada.
---

# Publicar un release

Usa esta skill desde el clon fuente después de integrar el cambio en la rama de publicación del repositorio. Usa la rama predeterminada, normalmente `main`, salvo que el proyecto documente otra estrategia. Sigue las convenciones documentadas para versión, tag, paquete y preflight.

1. En terminal, identifica la rama objetivo de publicación en la documentación del repositorio y confirma con `git status --short --branch`, `git branch -vv` y `git log` que el cambio y la versión estén integrados allí. En GitMan usa `main` y no crees ramas `release/*` ni prepares backports como parte del flujo estándar. En otros repositorios sigue la estrategia que ellos documenten, incluidas las ramas de release y los backports que requieran; no traslades la política de GitMan. Comprueba que el árbol de trabajo esté limpio y la rama sincronizada con su upstream; detente si hay divergencia o dudas sobre el commit candidato.
2. Descubre en la documentación del repositorio cómo determina versión, tag y notas de release. Si el proyecto usa SemVer, invoca `$ato-git-semver-validacion` para validar la versión actual con los cambios desde el release anterior. El release debe usar exactamente la versión ya integrada y su tag debe seguir la convención del proyecto; no elijas un incremento nuevo al publicar. Comprueba tags locales con `git tag --list` y el estado remoto del release con `$github` cuando admita esa lectura o con `gh release view`; nunca muevas ni sobrescribas un tag. Si el release ya existe, informa y termina sin modificarlo.
3. Ejecuta las comprobaciones previas y genera el paquete de release cuando el proyecto documente cómo hacerlo. Construye el paquete desde el commit candidato y confirma qué archivos incluirá. No supongas formatos, nombres de artefactos ni scripts; si no hay una definición de paquete, no inventes uno ni lo presentes como validado. No interpretes fallos como aprobados.
4. Prepara notas verificables a partir de los cambios desde el release anterior. Presenta versión, tag, commit en la rama objetivo, resultado de validaciones, estado del tag/release y los paquetes que se adjuntarían.
5. La invocación de esta skill para publicar autoriza crear y publicar el tag y el GitHub Release de la versión ya integrada, sin confirmación redundante. Pide aclaración si destino, versión o alcance no están claros. Usa `git tag TAG COMMIT` y `git push REMOTO TAG` para el tag, y `gh release create TAG ARCHIVO...` para adjuntar los paquetes definidos por el proyecto. Si no existe un paquete documentado, crea el release sin inventar artefactos. No finjas éxito si falta acceso. No crees commits, no mergees PRs ni publiques archivos adicionales fuera del paquete acordado.
6. Verifica que el tag remoto apunte al commit previsto en la rama de publicación, que el release corresponda al tag y que los paquetes adjuntos sean los generados desde ese commit. Si una etapa falla después de publicar el tag, detente e informa el estado parcial; no borres ni muevas el tag para reintentar.

No automatices la publicación en segundo plano ni encadenes reintentos. Informa los enlaces y resultados observados, incluidos los bloqueos.
