# hello_asm

The classic "Hello, World!" written in x86-64 NASM assembly, using raw
Linux syscalls (no libc).

## What it does

1. Writes `Hello, World!` to stdout using the `write` syscall (`rax = 1`).
2. Exits cleanly using the `exit` syscall (`rax = 60`) with status code `0`.

## Build & run

```bash
nasm -f elf64 hello.asm -o hello.o
ld hello.o -o hello
./hello
```

Expected output:

```
Hello, World!
```
