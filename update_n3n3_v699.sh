#!/usr/bin/env bash
# NNCORE_RUNTIME_V739 update_n3n3_v699.sh
if [[ "$BASH_SOURCE" != "$0" ]]; then
  declare -p _NNCORE_LIB_SOURCES 2>/dev/null | grep -q "^declare -[a-zA-Z]*A[a-zA-Z]* " || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  [[ -v _NNCORE_LIB_SOURCES["update_n3n3_v699.sh"] ]] || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  eval "${_NNCORE_LIB_SOURCES["update_n3n3_v699.sh"]}"
else
  exec "${_NNCORE_EXE:-/usr/local/bin/n3n3-core}" run "update_n3n3_v699.sh" --as "$0" -- "$@"
fi

# N3N3_BHTTP_CUSTOM_OPTIMIZED_TURBO_V699
