

| Istilah        | Artinya                         |
| -------------- | ------------------------------- |
| function       | blok kode yang bisa dipanggil   |
| argument (arg) | nilai yang dikirim ke fungsi    |
| cdecl          | aturan pemanggilan fungsi       |
| stack          | tempat menyimpan data sementara |
| ebp            | penanda posisi stack            |
| eax            | register untuk return value     |
| local variable | variabel milik fungsi           |
| loop           | pengulangan                     |
| cmp + jle      | kondisi if / while              |

dward , word = 16 jadi deoble word 16X32
cmp compare
jle jump if less or equal




What does asm2(0x8, 0x20) return? //8 desimal dan 32 desimal
Submit the flag as a hexadecimal value (starting with 0x).

asm2:

//fungsi

<+0>:  push   ebp // menyimpanan nilai ebp lama ke stack 

<+1>:  mov    ebp, esp // buat stack baru, esp akan berupah dan ebp itu tetap
<+3>:  sub    esp, 0x10  //alokasi variabelnya



//argument
<+6>:  mov    eax, DWORD PTR [ebp+0xc]

<+9>:  mov    DWORD PTR [ebp-0x4], eax //0x20



<+12>: mov    eax, DWORD PTR [ebp+0x8]

<+15>: mov    DWORD PTR [ebp-0x8], eax //0x8



<+18>: jmp    check 



loop:

<+20>: add    DWORD PTR [ebp-0x4], 0x1 //A + 1

<+24>: add    DWORD PTR [ebp-0x8], 0x30 //B + 0x30 desimal 48

// nah B itu kan nilai awalnya 8 dan target loop terjadi jika 0x810 desimal 2064
jadi butuh 2056 - 8 = 2056

2056/48 = 42,83 jadi 43 putaran agar menjadi 2064

Hitung nilai akhir A
0x20 (32) dan A + 1
total kenaikan 32 + 43 = 75

karna diminta di format 0x jadi 
75 / 16 = 4 sisa 11

11 dalam hex adalah B

jadi hasil 0x4b

check:

<+28>: cmp    DWORD PTR [ebp-0x8], 0x810 //desimal 2064

<+35>: jle    loop



<+37>: mov    eax, DWORD PTR [ebp-0x4]

<+40>: leave

<+41>: ret