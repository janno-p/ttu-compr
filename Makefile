# Makefile
#
# Makefile for the compression application
#
# @author Janno Põldma
# @version 04.11.2008 01:12

OBJFILES = main.o bitstream.o tree.o compression.o

# Remove # in the following if you want debug info compiled
DEBUG = # -O0 -ggdb
OS = unix

# Operating system dependent section
ifeq ($(OS), win)
  DEFINES =
  REMOVE = del
  OUTFILE = compr.exe
else
  DEFINES = -D UNIX
  REMOVE = rm -f
  OUTFILE = compr
endif

all: $(OUTFILE)

$(OUTFILE): $(OBJFILES)
	gcc $(OBJFILES) -o $@ $(DEBUG) -Wall

main.o: main.c
	gcc $(DEFINES) main.c -c -o $@ $(DEBUG) -Wall

bitstream.o: bitstream.h bitstream.c
	gcc bitstream.c -c -o $@ $(DEBUG) -Wall

tree.o: tree.h tree.c
	gcc tree.c -c -o $@ $(DEBUG) -Wall

compression.o: compression.h compression.c tree.h bitstream.h
	gcc compression.c -c -o $@ $(DEBUG) -Wall

clean:
	$(REMOVE) $(OUTFILE)
	$(REMOVE) *.o
