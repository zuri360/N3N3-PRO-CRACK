#!/usr/bin/env python3
# NNCORE_RUNTIME_V739 Modulos/n3n3_connection_limiter.py
import builtins,os,sys
if __name__ == "__main__":
    os.execv(os.environ.get("_NNCORE_EXE","/usr/local/bin/n3n3-core"),["n3n3-core","run","Modulos/n3n3_connection_limiter.py","--as",__file__,"--"]+sys.argv[1:])
elif hasattr(builtins,"_nncore_import"):
    builtins._nncore_import("Modulos/n3n3_connection_limiter.py",globals())
else:
    raise ImportError("NNCore runtime requerido")

# N3N3_CONNECTION_LIMITER_V722 N3N3_SSH_LIVENESS_V744
