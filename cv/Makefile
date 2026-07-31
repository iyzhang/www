
.PHONY: all generate clean

all: generate pdf

generate: pubs_generated.tex service_generated.tex

pdf: pubs_generated.tex service_generated.tex
	./latexmk.pl -pdf cv.tex
	rm -f *.aux *.log *.out

pubs_generated.tex: ../publications/pubs.bib gen_pubs.py
	python3 gen_pubs.py

service_generated.tex: ../_pages/service.md gen_service.py
	python3 gen_service.py

clean: 
	./latexmk.pl -c
	rm -f pubs_generated.tex service_generated.tex
