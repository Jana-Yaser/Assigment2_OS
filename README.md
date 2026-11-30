# Assignment 2: Basic Forks and C Style Development

Operating Systems (CSE233), Alamein International University.

## Description

Small C programs that demonstrate process creation with `fork()` and building a program from multiple source files.

| File | What it does |
|------|--------------|
| `simple_program.c` | Prints a simple message. |
| `fork.c` | Calls `fork()` to create a child process. The parent and the child each print their own process ID (PID). `fork()` returns 0 in the child, the child's PID in the parent, and -1 on failure. |
| `file1.c` | Defines the `hello()` function. |
| `file2.c` | Contains `main()`, which calls `hello()` from `file1.c`. |

## The Linker

The linker combines object files and libraries into an executable. It resolves symbol references, such as the call to `hello()` in `file2.c`, which is defined in `file1.c`. It also performs relocation, which assigns and adjusts addresses.

## The Loader

The loader prepares an executable to run. It maps its code and data into memory, sets up the stack, loads any required shared libraries with the help of the dynamic linker, and transfers control to the program's entry point.

## Installation

You need Linux with `gcc` and `make`.

```bash
git clone https://github.com/Jana-Yaser/Assigment2_OS.git
cd Assigment2_OS
make
```

## Usage

```bash
./simple_program
./fork
./output_program
```

To remove the compiled programs:

```bash
make clean
```

## Support

To report a problem, open an issue in this repository.

## Contributing

This is a university assignment, so contributions are not expected.

## Author

Jana Yaser

## License

This project is licensed under the [MIT License](LICENSE).

## Project Status

Created as a course assignment.
