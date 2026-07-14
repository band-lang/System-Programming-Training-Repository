# asm_learning

A collection of small x86-64 assembly (NASM) programs written while learning
Linux syscalls and low-level programming on x86-64.

Each subfolder is a self-contained mini-project with its own `.asm` source
file. Programs use raw Linux syscalls directly (no libc), assembled with
NASM and linked with `ld`.

## Projects

| Project | Description |
|---|---|
| [`hello_asm`](./hello_asm) | Classic "Hello, World!" using the `write` and `exit` syscalls. |
| [`strrev`](./strrev) | Reads a line of input from stdin and prints it back reversed, in place, using the `read`, `write`, and `exit` syscalls. |

## Requirements

- Linux, x86-64
- [NASM](https://www.nasm.us/) (`sudo apt install nasm`)
- `ld` (GNU binutils, usually already installed)

## Building and running

Each project follows the same two-step build process: assemble to an
object file with NASM, then link it into an executable with `ld`.

```bash
cd hello_asm
nasm -f elf64 hello.asm -o hello.o
ld hello.o -o hello
./hello
```

```bash
cd strrev
nasm -f elf64 strrev.asm -o strrev.o
ld strrev.o -o strrev
./strrev
```

## Notes

- These programs talk to the kernel directly via the `syscall` instruction
  (no C runtime, no libc) — see comments in each `.asm` file for the
  syscall numbers and register conventions used (`rax` = syscall number,
  `rdi`/`rsi`/`rdx`/... = arguments, per the x86-64 System V ABI).
- Compiled objects and binaries are intentionally not committed; see
  `.gitignore`.

## License

This project is licensed under the MIT License — see [LICENSE](./LICENSE)
for details.
