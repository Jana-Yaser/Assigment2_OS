CC     = gcc
CFLAGS = -Wall

all: process_creation output_program simple_program

# Exercise 1
process_creation: process_creation.c
	$(CC) $(CFLAGS) process_creation.c -o process_creation

# Exercise 5: two source files compiled and linked together
output_program: file1.o file2.o
	$(CC) file1.o file2.o -o output_program

file1.o: file1.c
	$(CC) $(CFLAGS) -c file1.c

file2.o: file2.c
	$(CC) $(CFLAGS) -c file2.c

# Exercise 6
simple_program: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o simple_program

run: all
	@echo "--- Exercise 1: fork ---"
	./process_creation
	@sleep 1
	@echo "--- Exercises 2-4: process commands ---"
	./process_commands.sh
	@echo "--- Exercise 5: linker ---"
	./output_program
	@echo "--- Exercise 6: loader ---"
	./simple_program
	ldd simple_program

clean:
	rm -f process_creation output_program simple_program *.o

.PHONY: all run clean
