#!/bin/bash

set -euo pipefail

usage() {
  cat <<'EOF'
Prepara las dependencias de desarrollo de GitMan en un entorno virtual local.

Uso: scripts/00_install-deps.sh [--help]

Comprueba Bash, Python 3.10 o posterior y Git 2.23 o posterior, y avisa si
GitHub CLI (`gh`) no está disponible. No instala herramientas del sistema ni
usa sudo. Crea o reutiliza .venv e instala requirements-dev.txt.
EOF
}

case "${1:-}" in
  --help|-h) usage; exit 0 ;;
  "") ;;
  *) printf 'Opción desconocida: %s\n\n' "$1" >&2; usage >&2; exit 2 ;;
esac

if (( BASH_VERSINFO[0] < 3 || (BASH_VERSINFO[0] == 3 && BASH_VERSINFO[1] < 2) )); then
  printf 'Error: se requiere Bash 3.2 o posterior (actual: %s).\n' "$BASH_VERSION" >&2
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
  printf 'Error: se requiere Python 3.10 o posterior. Instala Python y vuelve a ejecutar este script.\n' >&2
  exit 1
fi

if ! python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 10) else 1)'; then
  printf 'Error: se requiere Python 3.10 o posterior para instalar requirements-dev.txt (actual: %s).\n' \
    "$(python3 --version 2>&1)" >&2
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  printf 'Error: se requiere Git 2.23 o posterior para usar las skills de GitMan.\n' >&2
  exit 1
fi

if ! python3 -c 'import re, subprocess, sys
output = subprocess.check_output(["git", "--version"], text=True)
match = re.search(r"\b(\d+)\.(\d+)(?:\.(\d+))?", output)
if not match:
    sys.exit(2)
version = tuple(int(part or 0) for part in match.groups())
sys.exit(0 if version >= (2, 23, 0) else 1)'; then
  GIT_VERSION=$(git --version 2>&1 || true)
  printf 'Error: se requiere Git 2.23 o posterior (actual: %s). Instala o actualiza Git y vuelve a ejecutar este script.\n' \
    "${GIT_VERSION:-versión desconocida}" >&2
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  printf 'Aviso: GitHub CLI (gh) no está disponible. Las operaciones remotas que admita la integración GitHub conectada seguirán disponibles.\n' >&2
fi

PLUGIN_ROOT=$(CDPATH= cd -P "$(dirname "$0")/.." && pwd)
VENV_DIR="$PLUGIN_ROOT/.venv"
VENV_PYTHON="$VENV_DIR/bin/python"

if [ -e "$VENV_DIR" ] && [ ! -x "$VENV_PYTHON" ]; then
  printf 'Error: existe %s, pero no parece un entorno virtual Unix válido. Se conserva sin cambios; muévelo o elimínalo manualmente y vuelve a ejecutar este script.\n' \
    "$VENV_DIR" >&2
  exit 1
fi

if [ ! -x "$VENV_PYTHON" ]; then
  printf 'Creando entorno virtual en %s\n' "$VENV_DIR"
  if ! mkdir "$VENV_DIR"; then
    printf 'Error: no se pudo reservar %s para crear el entorno virtual. Comprueba si otro proceso lo está creando o si tienes permisos de escritura.\n' \
      "$VENV_DIR" >&2
    exit 1
  fi

  if VENV_ERROR=$(python3 -m venv "$VENV_DIR" 2>&1); then
    if [ -n "$VENV_ERROR" ]; then
      printf '%s\n' "$VENV_ERROR"
    fi
  else
    VENV_STATUS=$?
    if rm -rf "$VENV_DIR"; then
      printf 'Error: no se pudo crear el entorno virtual. Se eliminó el directorio parcial %s; corrige la causa e inténtalo de nuevo.\n' \
        "$VENV_DIR" >&2
    else
      printf 'Error: no se pudo crear el entorno virtual y no fue posible limpiar el directorio parcial %s. Corrige la causa y elimina ese directorio antes de volver a ejecutar el script.\n' \
        "$VENV_DIR" >&2
    fi
    if [ -n "$VENV_ERROR" ]; then
      printf 'Error original de Python:\n%s\n' "$VENV_ERROR" >&2
    fi
    exit "$VENV_STATUS"
  fi
fi

if ! "$VENV_PYTHON" -c 'import sys; sys.exit(0 if sys.version_info >= (3, 10) else 1)'; then
  printf 'Error: %s usa una versión de Python anterior a 3.10. Se conserva el entorno; muévelo o elimínalo manualmente y vuelve a ejecutar este script.\n' \
    "$VENV_DIR" >&2
  exit 1
fi

if [ ! -f "$PLUGIN_ROOT/requirements-dev.txt" ]; then
  printf 'Error: no se encontró %s.\n' "$PLUGIN_ROOT/requirements-dev.txt" >&2
  exit 1
fi

printf 'Instalando dependencias fijadas en requirements-dev.txt\n'
if ! "$VENV_PYTHON" -m pip install -r "$PLUGIN_ROOT/requirements-dev.txt"; then
  printf 'Error: no se pudieron instalar las dependencias. Se conserva .venv; revisa la conexión y la configuración de pip e inténtalo de nuevo.\n' >&2
  exit 1
fi

printf 'Entorno de desarrollo listo. Actívalo con: source "%s/bin/activate"\n' "$VENV_DIR"
