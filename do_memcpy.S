// SPDX-License-Identifier: GPL-2.0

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
