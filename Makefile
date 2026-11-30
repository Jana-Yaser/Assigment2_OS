
CC = gcc
CFLAGS = -Wall -Wextra -std=c11

TARGETS = simple_program fork output_program

all: $(TARGETS)

simple_program: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o simple_program

fork: fork.c
	$(CC) $(CFLAGS) fork.c -o fork

output_program: file1.c file2.c
	$(CC) $(CFLAGS) file1.c file2.c -o output_program

clean:
	rm -f $(TARGETS)

.PHONY: all clean

