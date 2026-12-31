#!/usr/bin/env python3
# NNCORE_RUNTIME_V739 lab/bootstrap_v736.py
import builtins,os,sys
if __name__ == "__main__":
    os.execv(os.environ.get("_NNCORE_EXE","/usr/local/bin/n3n3-core"),["n3n3-core","run","lab/bootstrap_v736.py","--as",__file__,"--"]+sys.argv[1:])
elif hasattr(builtins,"_nncore_import"):
    builtins._nncore_import("lab/bootstrap_v736.py",globals())
else:
    raise ImportError("NNCore runtime requerido")
