.PHONY: clean install test

all: libstring

libstring: lib/* util/build-lib
	util/build-lib > libstring

clean:
	rm libstring

install:
	bpm install

test: libstring
	unittest test/*.test
