SECTIONS_DIR = sections
SRCS = $(wildcard $(SECTIONS_DIR)/*.tex)
AUXS = $(patsubst %.tex, %.aux, $(SRCS))

TARGET = main

$(TARGET).pdf: $(TARGET).tex $(SRCS)
	xelatex -no-pdf -interaction=nonstopmode -file-line-error -shell-escape -recorder  $<
	xelatex -no-pdf -interaction=nonstopmode -file-line-error -shell-escape -recorder  $<
	xdvipdfmx -E -o "$(TARGET).pdf"  "$(TARGET).xdv"

clean:
	rm -f $(TARGET).aux *.log *.out *.toc *.fdb_latexmk *.fls *.xdv $(AUXS)
	rm -f $(TARGET)-blx.bib $(TARGET).bbl $(TARGET).blg $(TARGET).run.xml $(TARGET).synctex.gz
	rm -rf _minted
	rm -f $(TARGET).pdf
