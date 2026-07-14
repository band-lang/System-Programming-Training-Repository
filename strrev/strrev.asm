section .bss
    buffer resb 64


section .text
    global _start


_start:
    mov rax, 0
    mov rdi, 0
    mov rsi, buffer
    mov rdx, 64

    syscall

    mov r12, rax ; For stdout with correct length
    mov rsi, buffer
    mov rdi, buffer
    add rdi, rax
    sub rdi, 2

    jmp swap_loop


swap_loop:
    cmp rsi, rdi
    jge end


    mov al, [rsi]
    mov bl, [rdi]
    mov [rsi], bl
    mov [rdi], al
    
    inc rsi
    dec rdi
    jmp swap_loop


end:
    mov rax, 1
    mov rdi, 1
    mov rsi, buffer
    mov rdx, r12

    syscall

    mov rax, 60
    mov rdi, 0
    
    syscall