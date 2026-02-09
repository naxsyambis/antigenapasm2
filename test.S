What does asm2(0x8, 0x20) return? 
Submit the flag as a hexadecimal value (starting with 0x).


asm2:

<+0>:  push   ebp

<+1>:  mov    ebp, esp

<+3>:  sub    esp, 0x10



<+6>:  mov    eax, DWORD PTR [ebp+0xc]

<+9>:  mov    DWORD PTR [ebp-0x4], eax



<+12>: mov    eax, DWORD PTR [ebp+0x8]

<+15>: mov    DWORD PTR [ebp-0x8], eax



<+18>: jmp    check



loop:

<+20>: add    DWORD PTR [ebp-0x4], 0x1

<+24>: add    DWORD PTR [ebp-0x8], 0x30



check:

<+28>: cmp    DWORD PTR [ebp-0x8], 0x810

<+35>: jle    loop



<+37>: mov    eax, DWORD PTR [ebp-0x4]

<+40>: leave

<+41>: ret