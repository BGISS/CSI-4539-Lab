# M6 — version impérative C du moniteur. Construit sous Linux/GCC et Windows/GCC (MinGW).
CC      ?= gcc
CFLAGS  ?= -Wall -Wextra -std=c11

test_monitor: monitor.c test_two_instances.c monitor.h
	$(CC) $(CFLAGS) monitor.c test_two_instances.c -o test_monitor

run: test_monitor
	./test_monitor

clean:
	rm -f test_monitor test_monitor.exe
