CC=gcc
CFLAGS=-Wall -Wextra -Iinclude
OBJS=src/packet_filter.o
TARGET=zero_copy_userspace_packet_filter

.PHONY: all test clean

all: ${TARGET}

test: ${TARGET}
	./${TARGET}

clean:
	rm -f ${TARGET} ${OBJS}

${TARGET}: ${OBJS}
	${CC} ${CFLAGS} -o $@ $^