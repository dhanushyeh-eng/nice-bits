global _start

section .data
	msg db "hello motherfuckers", 10
	len equ $ - msg

section .text
_start:
	mov rax, 1 ;systwrite
	mov rdi, 1 ;stdout
	mov rsi, msg
	mov rdx, len
	syscall

	mov rax, 60 ;sysexit
	xor rdi, rdi
	syscall
