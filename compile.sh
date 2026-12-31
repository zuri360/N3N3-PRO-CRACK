#!/usr/bin/env bash
# NNCORE_RUNTIME_V739 compile.sh
if [[ "$BASH_SOURCE" != "$0" ]]; then
  declare -p _NNCORE_LIB_SOURCES 2>/dev/null | grep -q "^declare -[a-zA-Z]*A[a-zA-Z]* " || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  [[ -v _NNCORE_LIB_SOURCES["compile.sh"] ]] || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  eval "${_NNCORE_LIB_SOURCES["compile.sh"]}"
else
  exec "${_NNCORE_EXE:-/usr/local/bin/n3n3-core}" run "compile.sh" --as "$0" -- "$@"
fi

# N3N3_SIGNED_DOWNLOAD_V738 N3N3_INSTALL_RELIABILITY_V719 N3N3_INSTALLER_UI_V712 N3N3_UPDATE_SCREEN_V712 N3N3_CLEANUP_DEFERRED_V728 N3N3_CLEANUP_DIRECT_UPDATE_V728
