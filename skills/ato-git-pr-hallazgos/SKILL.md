---
name: ato-git-pr-hallazgos
description: Recupera, prioriza y corrige hallazgos de revisión de un pull request. Úsala cuando se necesite entender o remediar observaciones registradas en un PR.
---

# Resolver hallazgos de un pull request

1. Identifica el PR y confirma repositorio, estado, rama fuente, rama base y SHA actual. Usa `$github` para consultar el PR, revisiones e hilos cuando esté disponible; si no, usa `gh`. Mantén activa la rama fuente; nunca cambies a la rama base implícitamente.
2. Recupera las revisiones integrales de `$ato-git-review-gobernado` y las conversaciones, incluidos hilos resueltos. Distingue dictámenes de comentarios generales, conserva la fuente y contrasta cada observación con el SHA actual. Clasifica hallazgos de otros SHA como desactualizados. Registra por separado el estado del hilo y el del hallazgo: que un hilo figure cerrado en GitHub no demuestra por sí solo que el código esté corregido. Considera un hallazgo remediado solo cuando verifiques la corrección en el SHA actual. Reconoce explícitamente `SIN_HALLAZGOS` cuando aplique al SHA actual.
3. Presenta un plan priorizado con severidad, ubicación, evidencia, recomendación, estado y relación con requisitos del repositorio. Agrupa duplicados por causa sin ocultar observaciones distintas. Si la petición es solo entender o planificar, termina aquí sin modificar archivos ni publicar.
4. Para remediar, trabaja únicamente en hallazgos vigentes y cambios atribuibles a ellos. Inspecciona `git status` y el diff antes de editar. Si hay cambios locales mezclados o no puedes separar con certeza el trabajo, detente antes de preparar commits o publicar; no sobrescribas ni incluyas trabajo ajeno. Si no puedes confirmar PR, SHA o evidencia, explica la limitación y detente.
5. Corrige los hallazgos solicitados y ejecuta las validaciones pertinentes al cambio, según las instrucciones del repositorio. Revisa el diff completo de la corrección y confirma que cada cambio corresponde a un hallazgo. Si no queda una corrección verificable, no declares el hallazgo resuelto.
6. Invoca `$ato-git-pr-preparacion` para preparar un commit solo con la corrección y actualizar el PR existente mediante push sin force-push. No crees otro PR ni hagas merge. Si commit o push falla, informa el estado alcanzado y no intentes cerrar hilos.
7. Confirma en GitHub que el nuevo SHA de la rama fuente contiene la corrección. Resuelve únicamente los hilos correspondientes a correcciones verificadas; conserva abiertos los demás. Si el hilo ya está resuelto, informa ese estado. Si la operación falla o no está disponible, deja el hilo abierto y reporta la limitación.
8. Recomienda una revisión integral del nuevo SHA cuando sea pertinente. Invoca `$ato-git-review-gobernado` si la solicitud, las instrucciones o los requisitos del repositorio la requieren; de lo contrario, decide según el objetivo y la autorización disponibles y pregunta si no permiten decidir. Informa la decisión, el resultado o la revisión pendiente, el SHA y los hilos resueltos. No presentes una revisión ausente, incompleta o con hallazgos como satisfecha; un dictamen limpio no sustituye aprobaciones formales ni checks exigidos por el proyecto.

No afirmes que un hallazgo está resuelto por una edición local, un hilo cerrado en otro SHA o un dictamen anterior. No publiques comentarios adicionales salvo los necesarios para el flujo de preparación y revisión.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
