# GitMan

Plugin local de Codex, desarrollado por ATO, con flujos reutilizables para Git, GitHub CLI (`gh`) y herramientas GitHub conectadas.

Las skills usan comandos de terminal estándar, principalmente `git` para el repositorio local y `gh` para GitHub CLI. Cuando la aplicación nativa `$github` está conectada, también pueden usarla para las operaciones remotas que ofrece.

## Alcance de las reglas

GitMan se puede usar en otros repositorios Git y GitHub, pero sus flujos se adaptan a las reglas de cada proyecto. En cada repositorio objetivo, sigue sus `AGENTS.md`, políticas y convenciones documentadas. Las reglas descritas aquí sobre `main`, ramas, SemVer, tags e instalación corresponden al desarrollo y publicación de GitMan; no se aplican automáticamente a los repositorios donde se use el plugin.

## Versionado del proyecto

Este repositorio usa SemVer. `VERSION` en la raíz es la fuente autoritativa para el software y el plugin: `plugin.json` y `.codex-plugin/plugin.json` deben tener exactamente el mismo valor. Los releases usan `main` como única rama normal, el tag `v<VERSION>` (por ejemplo, `v0.2.0`) y el paquete de release definido por el proyecto, vinculados al commit validado. Actualiza la versión al preparar el PR que consolida el cambio, según su impacto; la publicación no selecciona otra versión ni requiere backport.

La marca ATO aparece solo como autoría técnica; GitMan es el nombre visible del producto. La carpeta del repositorio puede conservar el nombre `ato-pi-git-manager`; el identificador técnico del plugin es `ato-git-man`. Todas las skills incluidas usan el prefijo `ato-git-`.

## Skills

Los nombres visibles incluyen fases orientativas: `00` información y flujos generales, `10` inicialización, `20` rama, `30` commit, `40` SemVer y preparación de PR, `50` revisiones y hallazgos, `60` merge, `70` coordinación post-merge, `80` publicación del release y `90` limpieza y sincronización post-merge. Las decenas reservan espacio para subtareas; un número compartido agrupa capacidades relacionadas. La coordinación puede delegar en la publicación, sin exigir invocar ambas por separado. Una corrección puede volver a una fase anterior y después retomar el flujo; la numeración no obliga a ejecutar todas las fases ni a repetir las ya acreditadas. Ante una fase recomendada pendiente, el agente informa el estado y los riesgos y decide según el objetivo y los permisos recibidos; consulta si no puede decidir o si se requiere aprobación. Los requisitos del repositorio y las protecciones del proveedor siguen vigentes.

- `ato-git-info`: punto de entrada para inferir la intención y enrutar a una skill; también enumera las capacidades del plugin.
- `ato-git-rama-trabajo`: establece el contexto del cambio, crea una rama de trabajo y verifica que conserve los cambios locales.
- `ato-git-commit-local`: prepara y crea un commit local con alcance y mensaje acordes con el cambio.
- `ato-git-init`: valida si la base del proyecto ya pertenece a un repositorio Git e inicializa uno local si falta.
- `ato-git-workflows`: flujos habituales de Git, `gh` y GitHub.
- `ato-git-pr-preparacion`: preparación y publicación de pull requests.
- `ato-git-pr-merge`: integración de un pull request considerando el dictamen disponible y las aprobaciones requeridas.
- `ato-git-release-publicacion`: preparación y publicación de releases.
- `ato-git-release-post-merge`: coordina la publicación de un cambio integrado sin cambiar la rama activa.
- `ato-git-limpieza-post-merge`: revisa ramas fusionadas, propone su limpieza y sincroniza de forma segura la rama principal local; el borrado requiere autorización para las ramas concretas.
- `ato-git-review-gobernado`: revisión integral que publica hallazgos o el dictamen sin hallazgos en el pull request; su resultado informa las decisiones posteriores de merge y release.
- `ato-git-pr-hallazgos`: recupera y prioriza hallazgos; puede corregirlos, actualizar el PR, resolver sus hilos y solicitar una nueva revisión integral.
- `ato-git-review-parcial`: revisión de solo lectura con alcance acotado.
- `ato-git-semver-validacion`: inferencia y validación SemVer para cambios del repositorio.

## Preparar el entorno de desarrollo

En un entorno de desarrollo de IA, después de copiar o clonar GitMan, prepara primero las dependencias y herramientas locales:

```bash
./scripts/00_install-deps.sh
```

El script comprueba Bash 3.2 o posterior, Python 3.10 o posterior y Git 2.23 o posterior. Avisa si falta GitHub CLI (`gh`), que es opcional cuando la integración GitHub conectada admite la operación. No instala herramientas del sistema ni usa `sudo`. Crea o reutiliza `.venv` e instala las dependencias fijadas en `requirements-dev.txt`; requiere acceso al índice configurado para `pip`.

Las skills requieren Git para las operaciones locales. Algunas operaciones remotas usan `gh`; cuando no está disponible, pueden usar la integración GitHub conectada si ofrece esa operación.

## Registrar GitMan en el marketplace personal

Desde la raíz del checkout, registra e instala la superficie de GitMan:

```bash
./scripts/10_install-openai-plugin.sh
```

`scripts/10_install-openai-plugin.sh` registra la fuente local de GitMan para el ecosistema de plugins de OpenAI. Requiere Bash 3.2 o posterior y Python 3.6 o posterior, usa solo la biblioteca estándar de Python y no necesita `.venv` ni instala dependencias. Crea un enlace simbólico en `~/.codex/plugins/` y agrega o actualiza la entrada en `~/.agents/plugins/marketplace.json`. Ese marketplace personal es compartido: Codex CLI y ChatGPT Desktop pueden leerlo. Si encuentra Codex CLI, el script instala GitMan con `codex plugin add ato-git-man@<marketplace>` usando el nombre configurado (o `personal` cuando crea el catálogo). Sin CLI, reinicia ChatGPT Desktop para que detecte el marketplace y luego instala GitMan desde Plugins.

Usa `./scripts/10_install-openai-plugin.sh --dry-run` para previsualizar los cambios o `--no-cli` para registrar el origen local sin llamar a Codex CLI. El instalador se puede repetir: conserva las demás entradas del marketplace y se niega a reemplazar una carpeta real o un enlace simbólico que apunte a otro origen.

## Validar skills

El validador oficial `quick_validate.py` de Skill Creator pertenece al entorno de Codex y no se distribuye con GitMan. Para ejecutarlo con sus dependencias aisladas del Python del sistema, prepara el entorno con `scripts/00_install-deps.sh` o ejecuta manualmente:

```bash
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements-dev.txt
```

Localiza `quick_validate.py` en la instalación de Skill Creator del host y pásale su ruta con `SKILL_CREATOR_VALIDATOR_PATH`:

```bash
export SKILL_CREATOR_VALIDATOR_PATH="/ruta/al/skill-creator/scripts/quick_validate.py"
.venv/bin/python "$SKILL_CREATOR_VALIDATOR_PATH" skills/ato-git-release-post-merge
```

Usa `.venv/bin/python` para el validador; invocarlo con el Python global no verá PyYAML instalado en este entorno. Estas dependencias son solo para desarrollo y no las necesita `scripts/10_install-openai-plugin.sh`.

## Invocar

En Codex, usa `$ato-git-info` como punto de entrada para describir una tarea Git/GitHub general; para una operación especializada también puedes invocar directamente su skill, como `$ato-git-commit-local`. La skill `ato-git-workflows` contiene la guía canónica y opcional para implementar y usar el plugin en otros hosts o tipos de agentes, incluidos los que ejecutan modelos mediante Ollama.

## Gobernanza de skills

Todas las skills de este plugin se rigen por `$ato-ai-skill-governance`. Aplícala antes de planificar la creación, revisión o cambio de comportamiento de una skill incluida. Cada skill debe tener un archivo `VERSION` en su directorio con una versión Semantic Version válida. Si la skill de gobernanza no está disponible en un host, pausa el mantenimiento de skills hasta poder usarla.
