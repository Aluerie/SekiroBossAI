"""Read FromSoftware DCX-compressed files and BND4 archives."""

import ctypes
import struct
import zlib
from functools import cache
from pathlib import Path

from gamedata.paths import OODLE


@cache
def _oodle():
    dll = ctypes.WinDLL(str(OODLE))
    fn = dll.OodleLZ_Decompress
    fn.restype = ctypes.c_longlong
    fn.argtypes = [
        ctypes.c_char_p,
        ctypes.c_longlong,
        ctypes.c_char_p,
        ctypes.c_longlong,
        ctypes.c_int,
        ctypes.c_int,
        ctypes.c_int,
        ctypes.c_void_p,
        ctypes.c_longlong,
        ctypes.c_void_p,
        ctypes.c_void_p,
        ctypes.c_void_p,
        ctypes.c_longlong,
        ctypes.c_int,
    ]
    return fn


def read_dcx(path):
    """Return the decompressed contents of a .dcx file (zlib DFLT or Oodle KRAK)."""
    raw = Path(path).read_bytes()
    if raw[:4] != b"DCX\0":
        return raw
    size, packed = struct.unpack_from(">II", raw, 0x1C)
    method = raw[0x28:0x2C]
    data = raw[raw.index(b"DCA\0", 0x30) + 8 :][:packed]
    if method == b"DFLT":
        return zlib.decompress(data)
    if method == b"KRAK":
        out = ctypes.create_string_buffer(size)
        done = _oodle()(data, len(data), out, size, 1, 0, 0, None, 0, None, None, None, 0, 3)
        if done != size:
            raise ValueError(f"{path}: Oodle returned {done} bytes, expected {size}")
        return out.raw
    raise ValueError(f"{path}: unknown DCX compression {method!r}")


def read_bnd4(data):
    """Return {full file name: bytes} from a BND4 archive with UTF-16 names."""
    if data[:4] != b"BND4":
        raise ValueError("not a BND4 archive")
    count = struct.unpack_from("<i", data, 0xC)[0]
    header_size = struct.unpack_from("<q", data, 0x20)[0]
    if header_size != 0x24:
        raise ValueError(f"unsupported BND4 file header size {header_size:#x}")
    files = {}
    for i in range(count):
        pos = 0x40 + i * header_size
        size = struct.unpack_from("<q", data, pos + 8)[0]
        offset, _, name = struct.unpack_from("<Iii", data, pos + 0x18)
        end = name
        while data[end : end + 2] != b"\0\0":
            end += 2
        files[data[name:end].decode("utf-16le")] = data[offset : offset + size]
    return files


def open_bnd(path):
    """Return {file name without folders: bytes} from a .dcx-compressed BND4 file."""
    return {name.replace("/", "\\").split("\\")[-1]: blob for name, blob in read_bnd4(read_dcx(path)).items()}
