all:
		gcc quine.c -o quine

test:
		@chmod +x test.sh
		@./test.sh

clean:
		rm -f quine output.c
