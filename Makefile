CC = gcc
CFLAGS = -Wall -Wextra
SRCS = $(wildcard *.c)
PROGS = $(SRCS:.c)
.PHONY: all run clean
all: $(PROGS)
%: %.c
  $(CC) $(CFLAGS) $< -O $@
run: all
  @for p in $(PROGS); do echo "== $$p =="; ./$$p; done
clean:
rm -f $(PROGS)
