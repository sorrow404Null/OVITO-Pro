#!/usr/bin/env python3
"""
Read OVITO's obfuscated licence-expiry global from a running ovito.exe.

    python probe_state.py [pid]

Patched state  -> decodes to "now + 20 years" (e.g. 2046-...)
Unpatched      -> 0x8d55e716cba42bcc (decodes to timestamp 1)
"""
import ctypes
import ctypes.wintypes as wt
import datetime
import struct
import subprocess
import sys

MUL = 0xF1DE83E19937733D          # inverse of 0x9E3779B97F4A7C15, used by the gate code
XOR = 0x8E7E0EA79A9F139D
MASK = (1 << 64) - 1

G_EXPIRY = 0x1EA10B8
G_STATE = 0x1EA1098

k32 = ctypes.WinDLL("kernel32", use_last_error=True)
k32.OpenProcess.restype = wt.HANDLE
k32.OpenProcess.argtypes = [wt.DWORD, wt.BOOL, wt.DWORD]
k32.ReadProcessMemory.restype = wt.BOOL
k32.ReadProcessMemory.argtypes = [wt.HANDLE, ctypes.c_void_p, ctypes.c_void_p,
                                  ctypes.c_size_t, ctypes.POINTER(ctypes.c_size_t)]


class PBI(ctypes.Structure):
    _fields_ = [("Reserved1", ctypes.c_void_p), ("PebBaseAddress", ctypes.c_void_p),
                ("Reserved2_0", ctypes.c_void_p), ("Reserved2_1", ctypes.c_void_p),
                ("UniqueProcessId", ctypes.c_void_p), ("Reserved3", ctypes.c_void_p)]


def read(pid, addr, size):
    h = k32.OpenProcess(0x0410, False, pid)
    if not h:
        return None
    try:
        buf = ctypes.create_string_buffer(size)
        got = ctypes.c_size_t()
        if not k32.ReadProcessMemory(h, ctypes.c_void_p(addr), buf, size, ctypes.byref(got)):
            return None
        return buf.raw[:got.value]
    finally:
        k32.CloseHandle(h)


def image_base(pid):
    ntdll = ctypes.WinDLL("ntdll")
    h = k32.OpenProcess(0x0410, False, pid)
    if not h:
        return None
    try:
        pbi = PBI()
        if ntdll.NtQueryInformationProcess(ctypes.c_void_p(h), 0, ctypes.byref(pbi),
                                           ctypes.sizeof(pbi), None) != 0:
            return None
        raw = read(pid, pbi.PebBaseAddress + 0x10, 8)
        return struct.unpack("<Q", raw)[0] if raw else None
    finally:
        k32.CloseHandle(h)


def find_pids():
    try:
        out = subprocess.check_output(["tasklist", "/FO", "CSV"],
                                      text=True, errors="replace")
    except OSError:
        return []
    pids = []
    for line in out.splitlines()[1:]:
        parts = line.split(",")
        if len(parts) < 2:
            continue
        if parts[0].strip('"').lower().startswith("ovito"):
            pids.append(int(parts[1].strip('"')))
    return pids


def main():
    pids = [int(sys.argv[1])] if len(sys.argv) > 1 else find_pids()
    if not pids:
        print("ovito.exe is not running")
        return 1
    pid = pids[0]
    base = image_base(pid)
    if not base:
        print("cannot read PEB image base for pid %d" % pid)
        return 1
    raw = read(pid, base + G_EXPIRY, 8)
    if raw is None:
        print("cannot read licence global (access denied?)")
        return 1
    stored = struct.unpack("<Q", raw)[0]
    secs = ((stored * MUL) & MASK) ^ XOR
    print("pid           : %d" % pid)
    print("image base    : %#x" % base)
    print("expiry global : %#018x" % stored)
    print("decoded secs  : %d" % secs)
    if 0 < secs < 4102444800:
        print("decoded UTC   : %s" % datetime.datetime.fromtimestamp(secs, datetime.timezone.utc))
    else:
        print("decoded UTC   : <out of sane range>")
    st = read(pid, base + G_STATE, 4)
    if st:
        print("state n3      : %d" % struct.unpack("<i", st)[0])
    return 0


if __name__ == "__main__":
    sys.exit(main())
