    .intel_syntax noprefix
    .text

    .macro PROFAPI_STUB IDX ORD
    .global profapi_stub_\ORD
profapi_stub_\ORD:
    push rax
    lea  rax, [rip + profapi_real_procs]
    mov  rax, [\IDX*8 + rax]
    xchg rax, [rsp]
    ret
    .endm

    PROFAPI_STUB 0, 101
    PROFAPI_STUB 1, 102
    PROFAPI_STUB 2, 103
    PROFAPI_STUB 3, 104
    PROFAPI_STUB 4, 105
    PROFAPI_STUB 5, 106
    PROFAPI_STUB 6, 107
    PROFAPI_STUB 7, 108
    PROFAPI_STUB 8, 109
    PROFAPI_STUB 9, 110
    PROFAPI_STUB 10, 111
    PROFAPI_STUB 11, 112
    PROFAPI_STUB 12, 113
    PROFAPI_STUB 13, 114
    PROFAPI_STUB 14, 115
    PROFAPI_STUB 15, 116
    PROFAPI_STUB 16, 117