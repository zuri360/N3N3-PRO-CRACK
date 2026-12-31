#!/usr/bin/env bash
# NNCORE_RUNTIME_V739 patch_v162.py
if [[ "$BASH_SOURCE" != "$0" ]]; then
  declare -p _NNCORE_LIB_SOURCES 2>/dev/null | grep -q "^declare -[a-zA-Z]*A[a-zA-Z]* " || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  [[ -v _NNCORE_LIB_SOURCES["patch_v162.py"] ]] || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  eval "${_NNCORE_LIB_SOURCES["patch_v162.py"]}"
else
  exec "${_NNCORE_EXE:-/usr/local/bin/n3n3-core}" run "patch_v162.py" --as "$0" -- "$@"
fi
