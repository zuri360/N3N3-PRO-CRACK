#!/usr/bin/env bash
# NNCORE_RUNTIME_V739 IA_N3N3/claro/install_component.sh
if [[ "$BASH_SOURCE" != "$0" ]]; then
  declare -p _NNCORE_LIB_SOURCES 2>/dev/null | grep -q "^declare -[a-zA-Z]*A[a-zA-Z]* " || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  [[ -v _NNCORE_LIB_SOURCES["IA_N3N3/claro/install_component.sh"] ]] || { echo "[NNCore] Biblioteca fuera del runtime" >&2; return 70; }
  eval "${_NNCORE_LIB_SOURCES["IA_N3N3/claro/install_component.sh"]}"
else
  exec "${_NNCORE_EXE:-/usr/local/bin/n3n3-core}" run "IA_N3N3/claro/install_component.sh" --as "$0" -- "$@"
fi

# N3N3_CLARO_ENGINE_V682_OWN_PROXY_UDPGW N3N3_CLARO_INSTALLER_LOCAL_P_FIX_V688 N3N3_CLARO_INSTALLER_RESILIENCE_V692 N3N3_CLARO_HCR_OPTIONAL_ASSET_V694 N3N3_CLARO_SHARED_RELEASE_INSTALLER_V700 N3N3_CLARO_UI_V117 N3N3_CLARO_INTEGRATED_UPDATER_V700 N3N3_CLARO_PROTECTED_MIGRATION_V740
