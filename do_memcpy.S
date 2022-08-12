#ifdef __x86_64__
	.globl do_memcpy
	.type   do_memcpy, @function
do_memcpy:
	.cfi_startproc
	mov %edx, %ecx
	rep movsb %ds:(%rsi),%es:(%rdi)
	mov    $0x0,%eax
	retq
	.cfi_endproc
	.size   do_memcpy, .-do_memcpy

#elif __aarch64__
	.globl do_memcpy
do_memcpy:
	ret
#endif

