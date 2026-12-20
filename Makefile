SRC=main.typ
OUT=dFunktavla.pdf

ifeq ($V,1)
C=
else
C=@
endif

TYPFLAGS?=--ignore-system-fonts --ignore-embedded-fonts
TYPFLAGS+=--font-path=./fonts

ifneq ($(VIEWER),)
TYPFLAGS+=--open $(VIEWER)
endif

.PHONY: all
all: $(OUT)

.PHONY: clean
clean:
	$Crm $(OUT)

$(OUT): $(SRC)
	$Ctypst compile $(TYPFLAGS) $< $@

.PHONY: watch
watch: $(SRC)
	$Ctypst watch $(TYPFLAGS) $< $(OUT)
