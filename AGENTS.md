# Guía de desarrollo de GitMan

Esta guía rige el desarrollo de este repositorio GitMan. No es una política general para otros repositorios donde se use el plugin; allí se deben seguir las instrucciones y convenciones del proyecto objetivo.

## Identidad y nombramiento

- Usa **GitMan** como nombre visible principal del plugin; conserva **ATO** en los campos de autoría/desarrollador y en referencias institucionales que lo requieran.
- Mantén el identificador técnico del plugin como `ato-git-man` y el prefijo `ato-git-` para skills.
- Redacta las descripciones de skills en español con el patrón: función principal seguida de cuándo usarla (`Úsala cuando...`). Evita anteponer la marca; las descripciones deben permitir inferir la función y activar la skill.
- Usa el prefijo `GitMan:` en `agents/openai.yaml` para unificar los nombres visibles de las skills.

## Gobernanza de las skills incluidas

- `$ato-ai-skill-governance` rige todas las skills de este plugin, incluida `ato-git-workflows` y cualquier skill futura.
- Antes de planificar la creación, revisión o cambio de comportamiento de una skill incluida, invoca la skill de gobernanza y sigue sus pasos pertinentes de decisión y validación.
- Si `$ato-ai-skill-governance` no está disponible, pausa el trabajo sobre skills hasta tenerla disponible; no la reemplaces por un proceso sin revisar.
- Cada skill gobernada debe tener un archivo `VERSION` en su directorio con una versión Semantic Version válida.
- Usa el prefijo `ato-git-` en el nombre de cada skill incluida y en su directorio.
- Mantén cada `SKILL.md` centrado en su flujo. Usa referencias solo cuando reduzcan la carga o aíslen instrucciones condicionales.

## Coherencia del plugin

- Mantén sincronizados el nombre y la versión de `plugin.json` y `.codex-plugin/plugin.json`.
- Mantén independiente el nombre del directorio del repositorio y el nombre técnico del plugin.
- Después de cambiar archivos del plugin, actualiza la instalación local mediante `scripts/10_install-openai-plugin.sh`.

## Requisitos y entorno local

- Los scripts requieren Bash 3.2 o posterior. `scripts/10_install-openai-plugin.sh` requiere Python 3.6 o posterior y usa solo la biblioteca estándar de Python. Registra la fuente en el marketplace personal compartido por Codex y ChatGPT Desktop; si Codex CLI está disponible, también instala GitMan allí. Sin CLI, reinicia ChatGPT Desktop para que detecte el marketplace antes de instalar desde Plugins.
- `scripts/00_install-deps.sh` prepara las dependencias de desarrollo en `.venv` y requiere Python 3.10 o posterior por `PyYAML==6.0.4` en `requirements-dev.txt`. También verifica Git 2.23 o posterior, requerido por las skills que usan `git switch`.
- `gh` es opcional si la integración de GitHub conectada al host admite la operación solicitada. Los scripts no instalan herramientas del sistema ni usan `sudo`.
- Para preparar un checkout, ejecuta primero `scripts/00_install-deps.sh` y después `scripts/10_install-openai-plugin.sh`. Este último registra GitMan en el marketplace personal e instala en Codex CLI si está disponible; el entorno `.venv` es para desarrollo y no es una dependencia de runtime de las skills instaladas.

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
