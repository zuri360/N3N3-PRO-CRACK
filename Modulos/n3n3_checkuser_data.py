#!/usr/bin/env python3
# NNCORE_RUNTIME_V739 Modulos/n3n3_checkuser_data.py
import builtins,os,sys
if __name__ == "__main__":
    os.execv(os.environ.get("_NNCORE_EXE","/usr/local/bin/n3n3-core"),["n3n3-core","run","Modulos/n3n3_checkuser_data.py","--as",__file__,"--"]+sys.argv[1:])
elif hasattr(builtins,"_nncore_import"):
    builtins._nncore_import("Modulos/n3n3_checkuser_data.py",globals())
else:
    raise ImportError("NNCore runtime requerido")

# N3N3_CHECKUSER_DATA_V721 N3N3_CHECKUSER_DATA_V722 N3N3_SESSIONS_V722
