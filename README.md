# GitMan

Plugin local de Codex, desarrollado por ATO, con flujos reutilizables para Git, GitHub CLI (`gh`) y herramientas GitHub conectadas.

Las skills usan comandos de terminal estándar, principalmente `git` para el repositorio local y `gh` para GitHub CLI. Cuando la aplicación nativa `$github` está conectada, también pueden usarla para las operaciones remotas que ofrece.

## Alcance de las reglas

GitMan se puede usar en otros repositorios Git y GitHub, pero sus flujos se adaptan a las reglas de cada proyecto. En cada repositorio objetivo, sigue sus `AGENTS.md`, políticas y convenciones documentadas. Las reglas descritas aquí sobre `main`, ramas, SemVer, tags e instalación corresponden al desarrollo y publicación de GitMan; no se aplican automáticamente a los repositorios donde se use el plugin.

## Versionado del proyecto

Este repositorio usa SemVer. `VERSION` en la raíz es la fuente autoritativa para el software y el plugin: `plugin.json` y `.codex-plugin/plugin.json` deben tener exactamente el mismo valor. Los releases usan `main` como única rama normal, el tag `v<VERSION>` (por ejemplo, `v0.2.0`) y el paquete de release definido por el proyecto, vinculados al commit validado. Actualiza la versión al preparar el PR que consolida el cambio, según su impacto; la publicación no selecciona otra versión ni requiere backport.

La marca ATO aparece solo como autoría técnica; GitMan es el nombre visible del producto. La carpeta del repositorio puede conservar el nombre `ato-pi-git-manager`; el identificador técnico del plugin es `ato-git-man`. Todas las skills incluidas usan el prefijo `ato-git-`.

## Skills

- `ato-git-info`: punto de entrada para inferir la intención y enrutar a una skill; también enumera las capacidades del plugin.
- `ato-git-rama-trabajo`: establece el contexto del cambio, crea una rama de trabajo y verifica que conserve los cambios locales.
- `ato-git-commit-local`: propone alcance y mensaje Conventional Commit y espera confirmación antes de crear el commit local.
- `ato-git-init`: valida si la base del proyecto ya pertenece a un repositorio Git e inicializa uno local si falta.
- `ato-git-workflows`: flujos habituales de Git, `gh` y GitHub.
- `ato-git-pr-preparacion`: preparación y publicación de pull requests.
- `ato-git-pr-merge`: integración de un pull request después de verificar el dictamen integral vigente y las aprobaciones requeridas.
- `ato-git-release-publicacion`: preparación y publicación de releases.
- `ato-git-release-post-merge`: coordina la publicación de un cambio integrado sin cambiar la rama activa.
- `ato-git-review-gobernado`: revisión integral que publica hallazgos o el dictamen sin hallazgos en el pull request; su resultado registrado es requisito para los gates de merge y release de GitMan.
- `ato-git-pr-hallazgos`: recupera y prioriza hallazgos; puede corregirlos, actualizar el PR, resolver sus hilos y solicitar una nueva revisión integral.
- `ato-git-review-parcial`: revisión de solo lectura con alcance acotado.
- `ato-git-semver-validacion`: inferencia y validación SemVer para cambios del repositorio.

## Instalar en otro host

1. Copia o clona este repositorio en el host.
2. Comprueba que estén disponibles Bash 3.2 o posterior y Python 3. El instalador usa Python 3 del sistema para actualizar el JSON del marketplace de forma segura; no instala dependencias ni usa `sudo`.
3. Desde la raíz del repositorio, ejecuta:

   ```bash
   ./scripts/install.sh
   ```

El instalador crea un enlace simbólico en `~/.codex/plugins/`, agrega o actualiza la entrada del plugin en `~/.agents/plugins/marketplace.json` y lo instala con `codex plugin add ato-git-man@personal` si encuentra Codex CLI. Si solo está disponible la aplicación de escritorio, prepara el marketplace personal para que puedas instalarlo desde el directorio de Plugins.

Usa `./scripts/install.sh --dry-run` para previsualizar los cambios o `--no-cli` para registrar el origen local sin llamar a Codex CLI. El instalador se puede repetir: conserva las demás entradas del marketplace y se niega a reemplazar una carpeta real o un enlace simbólico que apunte a otro origen.

## Validar skills

El validador oficial `quick_validate.py` de Skill Creator pertenece al entorno de Codex y no se distribuye con GitMan. Para ejecutarlo con sus dependencias aisladas del Python del sistema:

```bash
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements-dev.txt
```

Localiza `quick_validate.py` en la instalación de Skill Creator del host y pásale su ruta con `SKILL_CREATOR_VALIDATOR_PATH`:

```bash
export SKILL_CREATOR_VALIDATOR_PATH="/ruta/al/skill-creator/scripts/quick_validate.py"
.venv/bin/python "$SKILL_CREATOR_VALIDATOR_PATH" skills/ato-git-release-post-merge
```

Usa `.venv/bin/python` para el validador; invocarlo con el Python global no verá PyYAML instalado en este entorno. Estas dependencias son solo para desarrollo y no las necesita `scripts/install.sh`.

## Invocar

En Codex, usa `$ato-git-info` como punto de entrada para describir una tarea Git/GitHub general; para una operación especializada también puedes invocar directamente su skill, como `$ato-git-commit-local`. La skill `ato-git-workflows` contiene la guía canónica y opcional para implementar y usar el plugin en otros hosts o tipos de agentes, incluidos los que ejecutan modelos mediante Ollama.

## Gobernanza de skills

Todas las skills de este plugin se rigen por `$ato-ai-skill-governance`. Aplícala antes de planificar la creación, revisión o cambio de comportamiento de una skill incluida. Cada skill debe tener un archivo `VERSION` en su directorio con una versión Semantic Version válida. Si la skill de gobernanza no está disponible en un host, pausa el mantenimiento de skills hasta poder usarla.
