"""
`nxpprog` is a deviation of:
- Repo: https://github.com/kammce/nxpprog.git
- Commit: 2856cef8c3ae72abc477309b68d2df23ac1984c3
- Changes: sys.exit(1) -> raise Exception(1)
           sys.exit(0) -> return 0  

`serial` package is a copy of:
- Repo: https://github.com/pyserial/pyserial.git
- Commit: 7aeea35429d15f3eefed10bbb659674638903e3a
- Changes: modified the needed submodules to use path relative to flash.py
"""
