---
name: ato-git-semver-validacion
description: Infiere y valida el incremento de versión según Semantic Versioning y la política del proyecto. Úsala al preparar un pull request o release en un repositorio que adopta SemVer.
---

# Inferir y validar SemVer

Determina si el proyecto usa Semantic Versioning y valida la versión actual y el incremento asociado al cambio. Haz esta evaluación antes de abrir el PR o como parte de su preparación; vuelve a usarla al preparar un release cuando corresponda. El proyecto de código y sus convenciones son la autoridad para decidir dónde vive la versión y qué cambios requieren un bump.

## Confirmar que aplica

1. Identifica la raíz del repositorio con `git rev-parse --show-toplevel` y el alcance del cambio que se consolidará en el PR o release. Para un PR, inspecciona el diff con `git diff BASE...HEAD`; para un release, contrasta commits y tags con `git log` y `git tag --list`.
2. Revisa `AGENTS.md`, la documentación de release, manifiestos de paquete, changelog, scripts y tags para determinar si el proyecto adopta SemVer y cuál es su fuente de versión autoritativa.
   Si el proyecto depende de GitHub y `$github` está disponible, puedes consultar con esa aplicación los PR, releases, tags o archivos remotos relevantes; para diffs del árbol local y estado de trabajo usa comandos de terminal `git`.
3. No asumas que existe un archivo llamado `VERSION`, que el tag lleva prefijo `v` ni que todas las partes del repositorio comparten una única versión. Sigue la convención documentada.
4. Si el proyecto usa otra política, no fuerces SemVer; deriva la comprobación a la política del proyecto. Si no hay política clara o hay varias fuentes de versión en conflicto, informa la ambigüedad y solicita una decisión.

Cuando el proyecto documente una versión central sincronizada, valida todas las representaciones requeridas contra esa fuente. Una invocación aislada de esta skill valida y recomienda, pero no edita. Como parte de preparar un PR, infiere y actualiza la versión en la fuente y los artefactos sincronizados que indique la política; no pidas confirmación adicional para ese bump. Para un release, valida la versión ya integrada y el tag esperado, sin elegir otro incremento.

## Validar el formato SemVer 2.0.0

Valida la versión contra la [especificación SemVer 2.0.0](https://semver.org/spec/v2.0.0.html): `MAJOR.MINOR.PATCH`, con sufijos opcionales `-PRERELEASE` y `+BUILD`.

- Los componentes `MAJOR`, `MINOR` y `PATCH` son enteros no negativos y no tienen ceros iniciales, salvo el valor `0`.
- Los identificadores de prerelease y build son segmentos no vacíos, separados por puntos, que contienen caracteres ASCII alfanuméricos o guiones.
- Un identificador de prerelease compuesto solo por dígitos no puede tener ceros iniciales.
- Un prerelease tiene menor precedencia que la versión final correspondiente. El build metadata no cambia la precedencia.
- El prefijo `v` puede pertenecer a la convención de tags del repositorio, pero no forma parte de la cadena SemVer.

Si `MAJOR` es `0`, el proyecto está en desarrollo inicial y su API no se considera estable por SemVer. Usa la política del proyecto para interpretar los cambios incompatibles; no lo conviertas automáticamente a `1.0.0`.

## Determinar el incremento

Usa el modelo para interpretar semánticamente el impacto del diff completo incluido en el cambio, comparándolo con la rama base para un PR o con el último release para una publicación. Basa la dimensión en el efecto del cambio sobre el contrato visible para usuarios del código, API, CLI, formatos de datos y comportamiento; no la deduzcas solo del tipo de archivo, título o mensaje de commit:

- **MAJOR:** cambio incompatible con el contrato público o que requiere migración para usuarios existentes.
- **MINOR:** funcionalidad nueva compatible con versiones anteriores.
- **PATCH:** corrección compatible de un defecto existente.

Aplica las definiciones específicas del proyecto cuando sean más precisas. No clasifiques automáticamente cambios de documentación, pruebas, refactors internos o metadatos como PATCH; determina si afectan el comportamiento soportado o si el proyecto exige un bump para ellos. Si el cambio combina impactos, propone el incremento de mayor alcance que esté respaldado por evidencia.

Parte de la versión autoritativa y aplica las reglas SemVer correspondientes: al incrementar MAJOR o MINOR, reinicia los componentes inferiores; al incrementar PATCH, conserva MAJOR y MINOR. Respeta las reglas del proyecto para versiones prerelease, build metadata y etiquetas de Git.

## Validar y presentar

1. Comprueba que la versión actual y la propuesta cumplen SemVer 2.0.0 y que concuerdan con la fuente de versión y la convención de tags documentadas.
2. Comprueba los cambios entre la base pertinente y el diff, excluyendo trabajo ajeno al PR o release.
3. Presenta la versión actual, la propuesta, el nivel de incremento, la evidencia del impacto y cualquier incertidumbre sobre compatibilidad o alcance.
4. Si una skill superior prepara un PR y la política requiere bump, actualiza solo la fuente autoritativa y los artefactos sincronizados y revisa el diff resultante. Si solo se solicitó análisis o validación, informa la propuesta sin editar.

Esta skill no crea commits ni tags, no hace push ni publica releases. La creación de PRs y la publicación siguen bajo las skills y autorizaciones correspondientes.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
