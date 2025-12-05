CC = gcc

all: volatile const

volatile:
	$(CC) -S -O0 sensor.c -o safe.s
	$(CC) -S -O3 sensor.c -o broken.s

const:
	$(CC) -Wno-discarded-qualifiers lock.c -o lock_hack
	./lock_hack

clean:
	rm -f *.s lock_hack
