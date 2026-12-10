# Generates the PDFs from the HTML files.
# Usage: make        -> generates both PDFs in dist/
#        make es     -> Spanish version only
#        make en     -> English version only
# If your Chrome has a different name: make CHROME=chromium

CHROME ?= google-chrome
FLAGS  = --headless --disable-gpu --no-pdf-header-footer

all: es en

es: dist/CV_Swann_Julien_es.pdf
en: dist/CV_Swann_Julien_en.pdf

dist/CV_Swann_Julien_es.pdf: cv_es.html styles.css foto.jpg | dist
	$(CHROME) $(FLAGS) --print-to-pdf=$@ cv_es.html

dist/CV_Swann_Julien_en.pdf: cv_en.html styles.css | dist
	$(CHROME) $(FLAGS) --print-to-pdf=$@ cv_en.html

dist:
	mkdir -p dist

clean:
	rm -rf dist

.PHONY: all es en clean
