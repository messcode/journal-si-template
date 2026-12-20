.PHONY: all pdf clean distclean

all: pdf

pdf:
	latexmk

clean:
	latexmk -c

distclean:
	latexmk -C
