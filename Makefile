CC=gcc
CFLAGS=-std=gnu99 -Wall -Wextra -pedantic -lm
LDFLAGS=-pthread

all: done

done: flows.o
	$(CC) $(CFLAGS) $(LDFLAGS) flows.o -o done

main.o: flows.c
	$(CC) $(CFLAGS) -c flows.c

run: done
	./done

run_data: done
	./done data.txt 2 1.0 1.0 1.0 1.0

valgrind: done
	valgrind --leak-check=full --show-leak-kinds=all ./done data.txt 2 1.0 1.0 1.0 1.0

clean:
	rm -f done flows.o
