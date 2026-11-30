# CSE233 Lab 5 - Process Management, Linker and Loader

Small C programs and shell exercises from the Operating Systems course (Alamein University) that demonstrate process creation, process control, and the roles of the linker and loader.

## Description

This project covers:

- **Process creation** with `fork()` (`process_creation.c`)
- **Background processes and signals**: `sleep &`, `jobs`, `kill`, `kill -STOP`, `kill -CONT` (`make processes`)
- **The linker**: two source files linked into one program (`file1.c`, `file2.c`)
- **The loader**: inspecting dynamic libraries with `ldd` (`simple_program.c`)

Written answers and explanations are in `answers.txt`.

## Requirements

- Linux (or WSL)
- GCC: `sudo apt install gcc`
- Make: `sudo apt install make`

## Installation

```bash
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>
make
```

## Usage

| Command | What it does |
|---|---|
| `make` | Compiles all programs |
| `make run` | Runs all programs and `ldd simple_program` |
| `make processes` | Runs the background/kill/stop/continue demo |
| `make clean` | Removes compiled binaries |

## Project Structure

```
.
├── process_creation.c   # Exercise 1
├── file1.c, file2.c     # Exercise 5
├── simple_program.c     # Exercise 6
├── Makefile
├── answers.txt
├── LICENSE
└── README.md
```

## License

Released under the [MIT License](LICENSE).

## Author

<YOUR NAME>
