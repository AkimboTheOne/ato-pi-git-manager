#!/bin/bash

set -euo pipefail

usage() {
  cat <<'EOF'
Registra GitMan en el marketplace personal de OpenAI e instala mediante Codex CLI si está disponible.

Usage: scripts/10_install-openai-plugin.sh [--dry-run] [--no-cli] [--help]

Options:
  --dry-run  Muestra los cambios previstos sin escribir archivos ni instalar el plugin.
  --no-cli   Registra el plugin local, pero omite `codex plugin add`.
  --help     Muestra esta ayuda.

Requisitos: Bash 3.2 o posterior y Python 3.6 o posterior. Codex CLI es opcional; el marketplace
personal que registra es compartido por Codex y ChatGPT Desktop. Sin CLI, reinicia ChatGPT Desktop
para que detecte el marketplace antes de instalar el plugin desde Plugins.
Ejecuta este script desde una copia del repositorio del plugin.
EOF
}

DRY_RUN=0
NO_CLI=0

while [ "$#" -gt 0 ]; do
  case "$1" in
    --dry-run) DRY_RUN=1 ;;
    --no-cli) NO_CLI=1 ;;
    --help|-h) usage; exit 0 ;;
    *) printf 'Opción desconocida: %s\n\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

if ! command -v python3 >/dev/null 2>&1; then
  printf 'Error: se necesita Python 3.6 o posterior para actualizar de forma segura el JSON del marketplace.\n' >&2
  exit 1
fi

if ! python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 6) else 1)'; then
  printf 'Error: se necesita Python 3.6 o posterior para actualizar de forma segura el JSON del marketplace (actual: %s).\n' \
    "$(python3 --version 2>&1)" >&2
  exit 1
fi

PLUGIN_ROOT=$(CDPATH= cd -P "$(dirname "$0")/.." && pwd)
HOME_DIR=${HOME:?HOME must be set}

if [ ! -f "$PLUGIN_ROOT/plugin.json" ] || [ ! -f "$PLUGIN_ROOT/.codex-plugin/plugin.json" ]; then
  printf 'Error: ejecuta este script desde una copia completa de GitMan.\n' >&2
  exit 1
fi

PLUGIN_NAME=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1], encoding="utf-8"))["name"])' "$PLUGIN_ROOT/plugin.json")
PLUGIN_VERSION=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1], encoding="utf-8"))["version"])' "$PLUGIN_ROOT/plugin.json")

python3 - "$PLUGIN_ROOT" "$HOME_DIR" "$DRY_RUN" <<'PY'
import json
import os
import pathlib
import stat
import sys
import tempfile

root = pathlib.Path(sys.argv[1]).resolve()
home = pathlib.Path(sys.argv[2]).resolve()
dry_run = sys.argv[3] == "1"

portable_path = root / "plugin.json"
codex_path = root / ".codex-plugin" / "plugin.json"
portable = json.loads(portable_path.read_text(encoding="utf-8"))
codex = json.loads(codex_path.read_text(encoding="utf-8"))
version_path = root / "VERSION"
if not version_path.is_file():
    raise SystemExit(f"Error: falta la fuente autoritativa de versión: {version_path}")
authoritative_version = version_path.read_text(encoding="utf-8").strip()

import re
semver_pattern = re.compile(
    r"^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)"
    r"(?:-((?:0|[1-9]\d*|[0-9A-Za-z-]*[A-Za-z-][0-9A-Za-z-]*)"
    r"(?:\.(?:0|[1-9]\d*|[0-9A-Za-z-]*[A-Za-z-][0-9A-Za-z-]*))*))?"
    r"(?:\+([0-9A-Za-z-]+(?:\.[0-9A-Za-z-]+)*))?$"
)
if not semver_pattern.fullmatch(authoritative_version):
    raise SystemExit(f"Error: VERSION no contiene una versión SemVer 2.0.0 válida: {authoritative_version!r}")

name = portable.get("name")
version = portable.get("version")
skill_path = root / "skills" / "ato-git-workflows" / "SKILL.md"
if not isinstance(name, str) or not name or not isinstance(version, str) or not version:
    raise SystemExit("Error: plugin.json debe definir un nombre y una versión no vacíos.")
if codex.get("name") != name or codex.get("version") != version:
    raise SystemExit("Error: los nombres y versiones de plugin.json y .codex-plugin/plugin.json deben coincidir.")
if version != authoritative_version:
    raise SystemExit(
        "Error: la versión de VERSION debe coincidir con plugin.json y .codex-plugin/plugin.json "
        f"(VERSION={authoritative_version}, plugin.json={version})."
    )
if not skill_path.is_file():
    raise SystemExit(f"Error: falta el archivo esperado de la skill: {skill_path}")

plugin_dir = home / ".codex" / "plugins" / name
marketplace = home / ".agents" / "plugins" / "marketplace.json"
relative_plugin_path = f"./.codex/plugins/{name}"

if os.path.lexists(plugin_dir):
    if not plugin_dir.is_symlink():
        raise SystemExit(f"Error: no se reemplazará esta ruta existente que no es un enlace simbólico: {plugin_dir}")
    if plugin_dir.resolve() != root:
        raise SystemExit(f"Error: el enlace del plugin apunta a otro origen: {plugin_dir} -> {plugin_dir.resolve()}")

if marketplace.exists():
    try:
        data = json.loads(marketplace.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise SystemExit(f"Error: no se puede leer JSON válido del marketplace en {marketplace}: {exc}")
    if not isinstance(data, dict) or not isinstance(data.get("plugins", []), list):
        raise SystemExit(f"Error: el marketplace debe ser un objeto con una lista plugins: {marketplace}")
    marketplace_name = data.get("name")
    if not isinstance(marketplace_name, str) or not marketplace_name.strip():
        raise SystemExit(f"Error: el marketplace debe definir un nombre no vacío en {marketplace}.")
else:
    data = {"name": "personal", "interface": {"displayName": "Plugins personales"}, "plugins": []}
    marketplace_name = data["name"]

entries = data.setdefault("plugins", [])
matches = [entry for entry in entries if isinstance(entry, dict) and entry.get("name") == name]
if len(matches) > 1:
    raise SystemExit(f"Error: el marketplace contiene varias entradas llamadas {name}.")

if matches:
    entry = matches[0]
    source = entry.get("source")
    if not isinstance(source, dict) or source.get("source") != "local":
        raise SystemExit(f"Error: la entrada {name} del marketplace no es un plugin local; no se reemplazará.")
    entry["source"] = {"source": "local", "path": relative_plugin_path}
    policy = entry.setdefault("policy", {})
    if not isinstance(policy, dict):
        raise SystemExit(f"Error: la política de instalación de {name} debe ser un objeto.")
    policy.setdefault("installation", "AVAILABLE")
    policy.setdefault("authentication", "ON_INSTALL")
    if not isinstance(policy["installation"], str) or not policy["installation"]:
        raise SystemExit(f"Error: policy.installation de {name} debe ser una cadena no vacía.")
    if not isinstance(policy["authentication"], str) or not policy["authentication"]:
        raise SystemExit(f"Error: policy.authentication de {name} debe ser una cadena no vacía.")
    category = entry.get("category")
    if not isinstance(category, str) or not category:
        entry["category"] = portable.get("extensions", {}).get("com.openai", {}).get("interface", {}).get("category", "Productivity")
else:
    interface = portable.get("extensions", {}).get("com.openai", {}).get("interface", {})
    entry = {
        "name": name,
        "source": {"source": "local", "path": relative_plugin_path},
        "policy": {"installation": "AVAILABLE", "authentication": "ON_INSTALL"},
        "category": interface.get("category", "Productivity"),
    }
    entries.append(entry)

if dry_run:
    print(f"Se enlazaría {plugin_dir} -> {root}")
    print(f"Se registraría {name} {version} en {marketplace}")
    raise SystemExit(0)

plugin_dir.parent.mkdir(parents=True, exist_ok=True)
marketplace.parent.mkdir(parents=True, exist_ok=True)
created_link = False
if not os.path.lexists(plugin_dir):
    plugin_dir.symlink_to(root, target_is_directory=True)
    created_link = True

try:
    old_mode = stat.S_IMODE(marketplace.stat().st_mode) if marketplace.exists() else 0o644
    fd, temp_name = tempfile.mkstemp(prefix="marketplace.", suffix=".json", dir=str(marketplace.parent))
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as temp_file:
            json.dump(data, temp_file, indent=2, ensure_ascii=False)
            temp_file.write("\n")
            temp_file.flush()
            os.fsync(temp_file.fileno())
        os.chmod(temp_name, old_mode)
        os.replace(temp_name, marketplace)
    except BaseException:
        try:
            os.unlink(temp_name)
        except OSError:
            pass
        raise
except BaseException:
    if created_link and plugin_dir.is_symlink() and plugin_dir.resolve() == root:
        plugin_dir.unlink()
    raise

print(f"Enlace creado: {plugin_dir} -> {root}")
print(f"Plugin {name} {version} registrado en {marketplace}")
PY

if [ "$DRY_RUN" -eq 1 ]; then
  exit 0
fi

if [ "$NO_CLI" -eq 1 ]; then
  printf 'Marketplace listo. Reinicia ChatGPT Desktop para que detecte el catálogo y luego instala %s desde Plugins.\n' "$PLUGIN_NAME"
elif command -v codex >/dev/null 2>&1; then
  MARKETPLACE_NAME=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1], encoding="utf-8"))["name"])' "$HOME_DIR/.agents/plugins/marketplace.json")
  codex plugin add "${PLUGIN_NAME}@${MARKETPLACE_NAME}"
else
  printf 'Marketplace listo. No se encontró Codex CLI; reinicia ChatGPT Desktop para que detecte el catálogo y luego instala %s desde Plugins.\n' "$PLUGIN_NAME"
fi
