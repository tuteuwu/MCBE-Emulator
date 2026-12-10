CC = gcc
CFLAGS = -Wall -Wextra -g

SRC = main.c \
      $(wildcard Compiler/*.c) \
      Emulator/cpuEmu.c \
      Emulator/memEmu.c \
      lib/forgeflags/forgeFlags.c \
      lib/forgeflags/decodeFlags.c

TARGET = mcbe

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: all clean
