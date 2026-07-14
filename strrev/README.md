# strrev

Reads up to 64 bytes from stdin and prints the input back reversed,
written in x86-64 NASM assembly using raw Linux syscalls (no libc).

## What it does

1. Reads input into a 64-byte buffer using the `read` syscall (`rax = 0`).
2. Reverses the bytes in place with a two-pointer swap loop (one pointer
   from the start, one from the end, moving toward each other).
3. Writes the reversed buffer to stdout using the `write` syscall (`rax = 1`),
   using the exact number of bytes that were read.
4. Exits cleanly using the `exit` syscall (`rax = 60`) with status code `0`.

## Build & run

```bash
nasm -f elf64 strrev.asm -o strrev.o
ld strrev.o -o strrev
./strrev
```

Then type a line of text and press Enter. Example:

```
$ ./strrev
hello
olleh
```

## Notes

- The buffer is fixed at 64 bytes (`resb 64`), so input longer than that
  will be truncated.
- `r12` is used to preserve the number of bytes read (`rax` from the
  `read` syscall) across the swap loop, since `rax` gets reused for the
  `write` syscall at the end.
