PYTHON=python3.12
BIBTEX=bibtex
JEKYLL=jekyll

# targets that aren't filenames
.PHONY: all clean deploy cv

all: _site/index.html

BUILDARGS :=

_site/index.html: cv
	$(JEKYLL) build

cv: cv/cv.tex
	$(MAKE) -C cv
	cp cv/cv.pdf irene-zhang-cv.pdf

clean:
	$(RM) -r _site
	$(MAKE) -C cv clean

HOST := irene@geoduck.ambulatoryclam.net

deploy: clean _site/index.html
	rsync --compress --recursive --checksum --itemize-changes --delete -e ssh _site/ $(HOST):schemeprincess
