CC = gcc
CFLAGS = -Wall -Wextra


.PHONY: all  clean

all: fork output_program simple_program
fork: fork.c
  $(CC) $(CFLAGS) fork.c -o fork
output_program: file1.c file2.c
  $(CC) $(CFLAGS) file1.c file2.c -o output_program
simple_program: simple_program.c
  $(CC) $(CFLAGS) simple_program.c -o simple_program

clean: 
  rm -f fork output_program simple_program
