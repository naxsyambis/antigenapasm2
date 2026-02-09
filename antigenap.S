
#Apa yang dikembalikan oleh asm2(0x350)? Kirimkan bendera sebagai nilai heksadesimal (dimulai dengan 0x). 
#CATATAN: Pengiriman Anda untuk pertanyaan ini TIDAK akan dalam format bendera normal.

asm2:
	<+0>:	push   ebp
	<+1>:	mov    ebp,esp
	<+3>:	cmp    DWORD PTR [ebp+0x8],0x400
	<+10>:	jg     0x612 <asm2+37>
	<+12>:	cmp    DWORD PTR [ebp+0x8],0x300
	<+19>:	jne    0x60a <asm2+29>
	<+21>:	mov    eax,DWORD PTR [ebp+0x8]
	<+24>:	add    eax,0xf
	<+27>:	jmp    0x629 <asm2+60>
	<+29>:	mov    eax,DWORD PTR [ebp+0x8]
	<+32>:	sub    eax,0xf
	<+35>:	jmp    0x629 <asm2+60>
	<+37>:	cmp    DWORD PTR [ebp+0x8],0x550
	<+44>:	jne    0x623 <asm2+54>
	<+46>:	mov    eax,DWORD PTR [ebp+0x8]
	<+49>:	sub    eax,0xf
	<+52>:	jmp    0x629 <asm2+60>
	<+54>:	mov    eax,DWORD PTR [ebp+0x8]
	<+57>:	add    eax,0xf
	<+60>:	pop    ebp
	<+61>:	ret 

