section .data
    msg db "Hello, World!", 0xA
    len equ $ - msg


section .text
    global _start ; 


_start:
    mov rax, 1 ; system call write (number 1)
    mov rdi, 1 ; stdout
    mov rsi, msg
    mov rdx, len

    syscall ; do this code

    mov rax, 60 ; 60 - code of shutdown program
    mov rdi, 0 ; code 0 - program was completed without errors.

    syscall ; do this code