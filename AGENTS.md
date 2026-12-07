# Guía de desarrollo de GitMan

Esta guía rige el desarrollo de este repositorio GitMan. No es una política general para otros repositorios donde se use el plugin; allí se deben seguir las instrucciones y convenciones del proyecto objetivo.

## Identidad y nombramiento

- Usa **GitMan** como nombre visible principal del plugin; conserva **ATO** en los campos de autoría/desarrollador y en referencias institucionales que lo requieran.
- Mantén el identificador técnico del plugin como `ato-git-man` y el prefijo `ato-git-` para skills.
- Redacta las descripciones de skills en español con el patrón: función principal seguida de cuándo usarla (`Úsala cuando...`). Evita anteponer la marca; las descripciones deben permitir inferir la función y activar la skill.
- Usa el prefijo `GitMan:` en `agents/openai.yaml` para unificar los nombres visibles de las skills.

## Gobernanza de los artefactos de IA

- `$ato-gov-man:ato-gov-skill-governance` gobierna las skills y los artefactos de IA relacionados de este plugin: `SKILL.md`, `VERSION`, `agents/openai.yaml`, referencias, plantillas y manifiestos del plugin.
- Antes de planificar la creación, revisión o cambio de comportamiento, activación, metadatos o estructura de uno de esos artefactos, invoca GovMan y sigue la fase pertinente. Empieza por `ato-gov-skill-question` para validar necesidad, responsable, alcance y riesgo; enruta una sola vez y conserva la decisión resultante.
- La revisión debe comprobar que el artefacto sea necesario, explícito, auditable y reversible. No presentes una recomendación de GovMan como aprobación humana ni amplíes el alcance delegado.
- Si GovMan no está disponible, pausa el mantenimiento de los artefactos de IA; no lo reemplaces por un proceso sin revisar. Las solicitudes normales de flujos Git siguen sus skills operativas.
- Cada skill gobernada debe tener un archivo `VERSION` en su directorio con una versión Semantic Version válida.
- Usa el prefijo `ato-git-` en el nombre de cada skill incluida y en su directorio.
- Mantén cada `SKILL.md` centrado en su flujo. Usa referencias solo cuando reduzcan la carga o aíslen instrucciones condicionales.
- Los scripts, la documentación operativa y las reglas de release no son artefactos de IA por esta clasificación; se rigen por sus secciones específicas y no reciben automatización o políticas implícitas de GovMan.

## Superficies de desarrollo e implementación

- Este repositorio es la superficie de desarrollo de GitMan. La copia estable instalada o mantenida en otra ubicación es la superficie de implementación; no las trates como el mismo checkout.
- Prueba los scripts desde esta superficie únicamente con destinos aislados y controlados dentro del repositorio. Para `scripts/10_install-openai-plugin.sh`, usa un `HOME` temporal dentro del checkout y `--no-cli`; no escribas en el marketplace personal ni en la superficie de implementación durante el desarrollo.
- La prueba aislada debe comprobar el enlace local y el JSON del marketplace temporal y eliminar su directorio al terminar. Mantén esos directorios fuera del control de versiones mediante `.gitignore`.
- Cuando una versión actualizada esté validada, prepara el pull request hacia la superficie productiva siguiendo sus reglas. La instalación compartida y cualquier activación de la versión estable ocurren desde la superficie productiva después del flujo de revisión correspondiente.

## Coherencia del plugin

- Mantén sincronizados el nombre y la versión de `plugin.json` y `.codex-plugin/plugin.json`.
- Mantén independiente el nombre del directorio del repositorio y el nombre técnico del plugin.
- En esta superficie de desarrollo, después de cambiar archivos del plugin ejecuta la prueba aislada documentada con un `HOME` temporal. Tras validar el cambio y completar el pull request, actualiza la instalación compartida ejecutando `scripts/10_install-openai-plugin.sh` desde la superficie productiva.

## Requisitos y entorno local

- Los scripts requieren Bash 3.2 o posterior. `scripts/10_install-openai-plugin.sh` requiere Python 3.6 o posterior y usa solo la biblioteca estándar de Python. Registra la fuente en el marketplace personal compartido por Codex y ChatGPT Desktop; si Codex CLI está disponible, también instala GitMan allí. Sin CLI, reinicia ChatGPT Desktop para que detecte el marketplace antes de instalar desde Plugins.
- `scripts/00_install-deps.sh` prepara las dependencias de desarrollo en `.venv` y requiere Python 3.10 o posterior por `PyYAML==6.0.4` en `requirements-dev.txt`. También verifica Git 2.23 o posterior, requerido por las skills que usan `git switch`.
- `gh` es opcional si la integración de GitHub conectada al host admite la operación solicitada. Los scripts no instalan herramientas del sistema ni usan `sudo`.
- Para preparar un checkout de desarrollo, ejecuta `scripts/00_install-deps.sh`. Prueba el instalador con un `HOME` aislado dentro de este repositorio; no ejecutes aquí la instalación compartida. El entorno `.venv` es para desarrollo y no es una dependencia de runtime de las skills instaladas.

## Entrada de inferencia para Git

- `$ato-git-info` es el punto de entrada para interpretar y enrutar solicitudes generales de Git/GitHub a la skill especializada correspondiente.
- Si la persona invoca directamente una skill especializada, sigue esa skill sin pasar primero por `$ato-git-info`.
- `$ato-git-info` clasifica y enruta; las operaciones y sus validaciones corresponden a la skill de destino. Si ninguna skill cubre la solicitud, deriva a `$ato-git-workflows`.

## SemVer del proyecto

- Este repositorio adopta SemVer. La única fuente autoritativa de versión del software y del plugin es `VERSION` en la raíz.
- Mantén `plugin.json` y `.codex-plugin/plugin.json` exactamente sincronizados con `VERSION`.
- Al preparar el PR que consolida un cambio, usa `$ato-git-semver-validacion` para inferir el incremento por su impacto semántico y actualiza `VERSION` y ambos manifiestos en el mismo cambio.
- El tag de release debe ser `v<VERSION>` y apuntar al commit integrado que contiene esa versión. No publiques un tag con otra versión ni muevas un tag existente.
- Para este proyecto, `main` es la única rama normal de integración y publicación; no crees ramas `release/*` ni hagas backports como parte del flujo estándar. Publica el tag y el paquete de release definido por el proyecto desde el commit validado en `main`.
- No incrementes la versión por cambios que no se consolidan como release, salvo que la política SemVer inferida y el alcance del PR indiquen lo contrario.
