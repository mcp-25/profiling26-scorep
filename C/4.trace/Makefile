CC = scorep --mpp=mpi --user mpiicc
CFLAGS = -O3
EXE = exe
SRC = arraymalloc.c boundary.c cfd.c cfdio.c jacobi.c
OBJ = $(SRC:%.c=.build/%.o)

.PHONY: all clean
all: $(EXE)

$(EXE): $(OBJ)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -lm

.build/%.o: %.c $(wildcard *.h) Makefile
	@mkdir -p .build
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

clean:
	rm -f -- *.plt exe *.dat *.o	
