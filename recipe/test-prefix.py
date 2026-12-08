from ctypes import CDLL
from pathlib import Path
import sys

import fsspec_rs

prefix = Path(sys.base_prefix)
if sys.platform == "win32":
    prefix = prefix / "Library"

assert Path(fsspec_rs.get_prefix()) == prefix
assert (Path(fsspec_rs.get_include()) / "fsspec" / "fsspec.h").is_file()

names = {"darwin": "libfsspec.dylib", "win32": "fsspec.dll"}
name = names.get(sys.platform, "libfsspec.so")
assert not (Path(fsspec_rs.__file__).parent / "lib" / name).exists()
library = Path(fsspec_rs.get_library_dirs()[0]) / name
assert CDLL(str(library)).fsspec_abi_version() == 1
if sys.platform == "win32":
    assert any((Path(directory) / "fsspec.lib").is_file() for directory in fsspec_rs.get_library_dirs())
