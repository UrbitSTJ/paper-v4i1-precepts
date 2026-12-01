# KnowhutImean?
TARGET = mss
BIBFILE = mss

all: $(TARGET).pdf

STYLES = ustj.sty listings-rust.sty nockmark.sty

$(TARGET).pdf: $(TARGET).tex $(BIBFILE).bib $(STYLES)
	xelatex -interaction=nonstopmode $(TARGET)
	biber $(TARGET)
	xelatex -interaction=nonstopmode $(TARGET)
	xelatex -interaction=nonstopmode $(TARGET)

clean:
	rm -f $(TARGET).pdf *.aux *.bbl *.bcf *.blg *.log *.out *.run.xml *.toc

.PHONY: all clean
