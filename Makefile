# Compilation des cours Typst en PDF et du site web.
#
#   make              compile tous les documents
#   make site         construit le site web (Astro)
#   make clean        supprime les PDF et le site générés
#   make L2/s1/automates/automates.pdf   compile un seul document

TYPST ?= typst

# Tous les documents, sauf le template partagé de common/.
SOURCES := $(shell find . -name '*.typ' -not -path './common/*' -not -path './site/*' -not -path './.git/*')
PDFS    := $(SOURCES:.typ=.pdf)

.PHONY: all clean site

all: $(PDFS)

# Un PDF par document ; on recompile aussi si le template partagé change.
%.pdf: %.typ common/template.typ
	$(TYPST) compile --root . "$<" "$@"

site:
	cd site && npm run build

clean:
	rm -f $(PDFS)
	rm -rf site/dist site/src/generated
