#!/usr/bin/env python3
# NNCORE_RUNTIME_V739 Modulos/n3n3_user_list.py
import builtins,os,sys
if __name__ == "__main__":
    os.execv(os.environ.get("_NNCORE_EXE","/usr/local/bin/n3n3-core"),["n3n3-core","run","Modulos/n3n3_user_list.py","--as",__file__,"--"]+sys.argv[1:])
elif hasattr(builtins,"_nncore_import"):
    builtins._nncore_import("Modulos/n3n3_user_list.py",globals())
else:
    raise ImportError("NNCore runtime requerido")

# N3N3_USER_LIST_SAFE_V718 N3N3_CONNECTION_VIEWS_V722 N3N3_SSH_PASSWORD_OPTIONAL_METADATA_V727 N3N3_HEADER_ALWAYS_NUMERIC_V732 N3N3_ALPHA_LIST_V733 N3N3_HEADER_EXCESS_V723 N3N3_COMPACT_LISTS_V725 N3N3_GENERAL_COLORS_V726
