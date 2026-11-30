CC = gcc
CFLAGS = -Wall

all: process_creation output_program simple_program

process_creation: process_creation.c
	$(CC) $(CFLAGS) process_creation.c -o process_creation

output_program: file1.c file2.c
	$(CC) $(CFLAGS) file1.c file2.c -o output_program

simple_program: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o simple_program

run: all
	./process_creation
	./output_program
	./simple_program
	ldd simple_program

# Exercises 2-4: background process, kill, pause/resume
processes:
	@sleep 300 & echo "Started sleep, PID: $$!"; \
	PID=$$!; \
	ps aux | grep "[s]leep 300$$"; \
	kill -STOP $$PID; echo "Paused"; ps -o pid,stat,cmd -p $$PID; \
	kill -CONT $$PID; echo "Resumed"; ps -o pid,stat,cmd -p $$PID; \
	kill $$PID; sleep 0.2; echo "After kill:"; ps aux | grep "[s]leep 300$$" || echo "sleep is gone"

clean:
	rm -f process_creation output_program simple_program

.PHONY: all run processes clean
