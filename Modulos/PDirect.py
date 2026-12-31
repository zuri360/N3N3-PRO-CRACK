#!/usr/bin/env python3
# NNCORE_RUNTIME_V739 Modulos/PDirect.py
import builtins,os,sys
if __name__ == "__main__":
    os.execv(os.environ.get("_NNCORE_EXE","/usr/local/bin/n3n3-core"),["n3n3-core","run","Modulos/PDirect.py","--as",__file__,"--"]+sys.argv[1:])
elif hasattr(builtins,"_nncore_import"):
    builtins._nncore_import("Modulos/PDirect.py",globals())
else:
    raise ImportError("NNCore runtime requerido")

# N3N3_PDIRECT_KEEPALIVE_V743
