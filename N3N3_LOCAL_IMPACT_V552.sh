#!/usr/bin/env bash
# NNCORE_RUNTIME_V739 N3N3_LOCAL_IMPACT_V552.sh
if [[ "$BASH_SOURCE" != "$0" ]]; then
  declare -p _NNCORE_LIB_SOURCES 2>/dev/null | grep -q "^declare -[a-zA-Z]*A[a-zA-Z]* " || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  [[ -v _NNCORE_LIB_SOURCES["N3N3_LOCAL_IMPACT_V552.sh"] ]] || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  eval "${_NNCORE_LIB_SOURCES["N3N3_LOCAL_IMPACT_V552.sh"]}"
else
  exec "${_NNCORE_EXE:-/usr/local/bin/n3n3-core}" run "N3N3_LOCAL_IMPACT_V552.sh" --as "$0" -- "$@"
fi
