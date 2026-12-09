---
name: ato-git-info
description: Interpreta solicitudes generales de Git y GitHub y las enruta a la skill adecuada; también informa las capacidades del plugin. Úsala como punto de entrada para tareas generales o consultas sobre GitMan.
---

# Entrada de inferencia e información del plugin

Actúa como punto de entrada para solicitudes generales de Git/GitHub y como inventario de capacidades. Esta skill interpreta la intención y selecciona la skill especializada; no reemplaza sus procedimientos ni ejecuta por sí misma operaciones Git/GitHub.

## Procedimiento

1. Si la persona pregunta qué puede hacer el plugin o pide el inventario, localiza la raíz del plugin al que pertenece esta skill; no asumas que coincide con el repositorio abierto. Lee `plugin.json` y `VERSION` si están disponibles. Enumera los directorios `skills/ato-git-*/` y toma el nombre y la descripción del frontmatter de cada `SKILL.md`, incluida esta skill. Resume también las interfaces generales documentadas en `ato-git-workflows`: `git` para operaciones locales, `gh` para operaciones de GitHub CLI y `$github` para operaciones remotas que ofrezca la aplicación conectada. Aclara que aplicaciones y comandos dependen del host y las conexiones actuales. Si el directorio no está disponible, usa el catálogo de skills del host o el README e indica la fuente; no presentes un inventario parcial como exhaustivo.
2. Para una solicitud de trabajo, delimita objetivo, repositorio, estado local/remoto y cualquier destino o confirmación necesaria. Revisa las descripciones de las skills instaladas `ato-git-*` y elige la que cubra el objetivo con mayor precisión. Cuando haya una skill especializada, invócala y conserva el contexto y las restricciones de la persona al transferirle la tarea.
   Para recuperar observaciones de revisión ya registradas y convertirlas en pasos de corrección, usa `$ato-git-pr-hallazgos`; para analizar un PR completo, usa `$ato-git-review-gobernado`.
   Para publicar después de integrar un cambio sin cambiar de rama, usa `$ato-git-release-post-merge`; para revisar la limpieza de ramas y sincronizar la rama principal después del merge, usa `$ato-git-limpieza-post-merge`.
3. Si ninguna skill especializada cubre la solicitud, invoca `$ato-git-workflows` como flujo general. Si la intención o el destino son ambiguos y afectan una operación, pregunta antes de enrutar.
4. Respeta una invocación directa de una skill especializada: no agregues esta etapa de enrutamiento ni repitas confirmaciones. No enrutes de vuelta a esta skill ni crees ciclos entre skills.

Al enrutar, deja que la skill elegida realice el trabajo y sus verificaciones. Al informar capacidades, responde en español con el nombre/versión si se conocen, la lista y sus descripciones. No incluyas rutas locales ni detalles internos salvo que la persona los pida.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
