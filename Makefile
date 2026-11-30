CC = gcc
CFLAGS = -Wall -Wextra
MULTI_SRCS = file1.c file2.c
MULTI_TARGET = output_program
SINGLE_SRCS = $(filter-out $(MULTI_SRCS),$(wildcard *.c))
SINGLE_PROGS = $(SINGLE_SRCS:.c=)
PROGS = $(SINGLE_PROGS) $(MULTI_TARGET)

.PHONY: all run clean

all: $(PROGS)

$(MULTI_TARGET): $(MULTI_SRCS) ; $(CC) $(CFLAGS) $(MULTI_SRCS) -o $@

%: %.c ; $(CC) $(CFLAGS) $< -o $@

run: all ; @for p in $(PROGS); do echo "== $$p =="; ./$$p || exit 1; done

clean: ; rm -f $(PROGS)
