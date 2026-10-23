/*
 * z.dll  --  OVITO Pro 3.17.0 licence-gate neutraliser, DLL-hijack edition.
 *
 * ovito.exe statically imports z.dll (zlib).  Dropping this file in place of
 * the shipped z.dll means:
 *
 *   - Windows loads it while resolving ovito.exe's imports, i.e. before
 *     main() and before any licence check -> no injector, no launcher;
 *   - all 96 zlib entry points are static trampolines (gen\z_stubs.asm) into
 *     the renamed original z_orig.dll, which the loader pulls in as a normal
 *     import dependency (no LoadLibrary inside DllMain, so no loader-lock
 *     deadlock);
 *   - DllMain patches four sites in the main image.
 *
 * Build (x64):
 *   lib /nologo /def:gen\z_orig.def /machine:x64 /out:z_orig.lib
 *   ml64 /nologo /c gen\z_stubs.asm /Fo:z_stubs.obj
 *   cl /nologo /LD /O2 /GS- z_hijack.c z_stubs.obj z_orig.lib gen\z_exports.def /Fe:z.dll
 */
#include <windows.h>
#include <string.h>
#include <wchar.h>

#define OVITO_MIN_IMAGE_SIZE 0x02000000u   /* ovito.exe: 0x02032000 */

typedef struct _SITE {
    DWORD       rva;
    DWORD       len;
    const BYTE *expect;
    const BYTE *patch;
} SITE;

/* 0x140841DB5: mov edx,[rsp+70h] -> xor edx,edx  (ValidationResult::status = 0) */
static const BYTE s1_exp[] = { 0x8B, 0x54, 0x24, 0x70 };
static const BYTE s1_new[] = { 0x31, 0xD2, 0x90, 0x90 };

/* 0x140842038: status jump table -> every entry points at case 0 (valid) */
static const BYTE s2_exp[32] = {
    0xD9, 0x1D, 0x84, 0x00, 0x33, 0x1E, 0x84, 0x00,
    0x8A, 0x1E, 0x84, 0x00, 0x8A, 0x1E, 0x84, 0x00,
    0x8A, 0x1E, 0x84, 0x00, 0x8A, 0x1E, 0x84, 0x00,
    0x33, 0x1E, 0x84, 0x00, 0xAE, 0x1E, 0x84, 0x00
};
static const BYTE s2_new[32] = {
    0xD9, 0x1D, 0x84, 0x00, 0xD9, 0x1D, 0x84, 0x00,
    0xD9, 0x1D, 0x84, 0x00, 0xD9, 0x1D, 0x84, 0x00,
    0xD9, 0x1D, 0x84, 0x00, 0xD9, 0x1D, 0x84, 0x00,
    0xD9, 0x1D, 0x84, 0x00, 0xD9, 0x1D, 0x84, 0x00
};

/* 0x140833AA0: expiry normaliser -> ret */
static const BYTE s3_exp[] = { 0x8B };
static const BYTE s3_new[] = { 0xC3 };

/* 0x1408418BF: mov [qword_141EA10B8],rax -> nop x7 */
static const BYTE s4_exp[] = { 0x48, 0x89, 0x05, 0xF2, 0xF7, 0x65, 0x01 };
static const BYTE s4_new[] = { 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90 };

static const SITE g_sites[] = {
    { 0x841DB5, 4,  s1_exp, s1_new },
    { 0x842038, 32, s2_exp, s2_new },
    { 0x833AA0, 1,  s3_exp, s3_new },
    { 0x8418BF, 7,  s4_exp, s4_new },
};

#define SITE_COUNT (sizeof(g_sites) / sizeof(g_sites[0]))

static char  g_log[700];
static DWORD g_loglen;

static void log_str(const char *s)
{
    while (*s && g_loglen < sizeof(g_log) - 2)
        g_log[g_loglen++] = *s++;
}

static void log_hex(DWORD v)
{
    static const char hx[] = "0123456789ABCDEF";
    int i;
    for (i = 7; i >= 0; --i)
        if (g_loglen < sizeof(g_log) - 1)
            g_log[g_loglen++] = hx[(v >> (i * 4)) & 0xF];
}

static void log_flush(void)
{
    char path[MAX_PATH];
    DWORD n;
    HANDLE h;
    n = GetTempPathA(MAX_PATH, path);
    if (!n || n + 19 >= MAX_PATH)
        return;
    memcpy(path + n, "ovito_unlock_z.log", 19);
    h = CreateFileA(path, GENERIC_WRITE, FILE_SHARE_READ, NULL,
                    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
    if (h == INVALID_HANDLE_VALUE)
        return;
    WriteFile(h, g_log, g_loglen, &n, NULL);
    CloseHandle(h);
}

static BOOL same_bytes(const BYTE *a, const BYTE *b, DWORD n)
{
    DWORD i;
    for (i = 0; i < n; ++i)
        if (a[i] != b[i])
            return FALSE;
    return TRUE;
}

static BOOL target_looks_like_ovito(BYTE *base)
{
    IMAGE_DOS_HEADER *dos = (IMAGE_DOS_HEADER *)base;
    IMAGE_NT_HEADERS64 *nt;
    wchar_t path[MAX_PATH];

    if (!base)
        return FALSE;
    if (dos->e_magic != IMAGE_DOS_SIGNATURE || dos->e_lfanew <= 0 || dos->e_lfanew > 0x1000)
        return FALSE;
    nt = (IMAGE_NT_HEADERS64 *)(base + dos->e_lfanew);
    if (nt->Signature != IMAGE_NT_SIGNATURE)
        return FALSE;
    if (nt->OptionalHeader.Magic != IMAGE_NT_OPTIONAL_HDR64_MAGIC)
        return FALSE;
    /* keeps us from touching RVAs that do not exist in a smaller image */
    if (nt->OptionalHeader.SizeOfImage < OVITO_MIN_IMAGE_SIZE)
        return FALSE;
    if (!GetModuleFileNameW(NULL, path, MAX_PATH))
        return FALSE;
    return wcsstr(path, L"ovito") != NULL;
}

static void apply_patches(void)
{
    BYTE *base = (BYTE *)GetModuleHandleW(NULL);
    DWORD i, j;
    int done = 0, skipped = 0;

    if (!target_looks_like_ovito(base)) {
        log_str("host is not ovito.exe, nothing to do\r\n");
        return;
    }
    for (i = 0; i < SITE_COUNT; ++i) {
        const SITE *s = &g_sites[i];
        BYTE *at = base + s->rva;
        DWORD oldprot = 0;

        log_str("site ");
        log_hex(s->rva);
        log_str("  ");
        if (same_bytes(at, s->patch, s->len)) {
            log_str("already patched\r\n");
            ++done;
            continue;
        }
        if (!same_bytes(at, s->expect, s->len)) {
            log_str("MISMATCH, skipped\r\n");
            ++skipped;
            continue;
        }
        if (!VirtualProtect(at, s->len, PAGE_EXECUTE_READWRITE, &oldprot)) {
            log_str("VirtualProtect failed\r\n");
            ++skipped;
            continue;
        }
        for (j = 0; j < s->len; ++j)
            at[j] = s->patch[j];
        VirtualProtect(at, s->len, oldprot, &oldprot);
        FlushInstructionCache(GetCurrentProcess(), at, s->len);
        log_str("patched\r\n");
        ++done;
    }
    log_str("summary: ok=");
    log_hex((DWORD)done);
    log_str(" skipped=");
    log_hex((DWORD)skipped);
    log_str("\r\n");
}

BOOL WINAPI DllMain(HINSTANCE hinst, DWORD reason, LPVOID reserved)
{
    (void)reserved;
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hinst);
        apply_patches();
        log_flush();
    }
    return TRUE;
}
