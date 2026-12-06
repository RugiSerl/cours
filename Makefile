# Compilation des cours Typst en PDF.
#
#   make              compile tous les documents
#   make clean        supprime les PDF générés
#   make L2/s1/automates/automates.pdf   compile un seul document

TYPST ?= typst

# Tous les documents, sauf le template partagé de common/.
SOURCES := $(shell find . -name '*.typ' -not -path './common/*' -not -path './.git/*')
PDFS    := $(SOURCES:.typ=.pdf)

.PHONY: all clean

all: $(PDFS)

# Un PDF par document ; on recompile aussi si le template partagé change.
%.pdf: %.typ common/template.typ
	$(TYPST) compile --root . "$<" "$@"

clean:
	rm -f $(PDFS)
