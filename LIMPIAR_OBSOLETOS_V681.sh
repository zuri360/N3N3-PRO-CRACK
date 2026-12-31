#!/usr/bin/env bash
# NNCORE_RUNTIME_V739 LIMPIAR_OBSOLETOS_V681.sh
if [[ "$BASH_SOURCE" != "$0" ]]; then
  declare -p _NNCORE_LIB_SOURCES 2>/dev/null | grep -q "^declare -[a-zA-Z]*A[a-zA-Z]* " || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  [[ -v _NNCORE_LIB_SOURCES["LIMPIAR_OBSOLETOS_V681.sh"] ]] || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  eval "${_NNCORE_LIB_SOURCES["LIMPIAR_OBSOLETOS_V681.sh"]}"
else
  exec "${_NNCORE_EXE:-/usr/local/bin/n3n3-core}" run "LIMPIAR_OBSOLETOS_V681.sh" --as "$0" -- "$@"
fi
