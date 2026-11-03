// 17 exported stubs forwarding to the real profapi.dll (Win11 24H2).
// Real DLL exports 17 functions BY ORDINAL ONLY (101-117, no names).

#include <windows.h>

extern "C" {

// Array of resolved real proc addresses, filled by profapi_init_stubs().
// ASM stubs reference this by C symbol name.
void* profapi_real_procs[17];

// Resolves the real profapi.dll's 17 ordinal exports.
// Called once from smoke_api::init().
void profapi_init_stubs() {
    HMODULE real = LoadLibraryExW(L"C:\\Windows\\System32\\profapi.dll", nullptr, LOAD_LIBRARY_SEARCH_SYSTEM32);
    if (!real) {
        real = LoadLibraryW(L"C:\\Windows\\System32\\profapi.dll");
    }
    if (!real) return;
    for (int i = 0; i < 17; ++i) {
        profapi_real_procs[i] = reinterpret_cast<void*>(GetProcAddress(real, MAKEINTRESOURCEA(101 + i)));
    }
}

} // extern "C"
