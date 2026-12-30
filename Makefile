# Rebuild all STL files. Needs OpenSCAD 2021.01 or newer.
OPENSCAD ?= openscad
SRC := case/framework_lte_card.scad
PARTS := base lid_pod lid_card print_all

all: $(PARTS:%=stl/%.stl)

stl/%.stl: $(SRC)
	@mkdir -p stl
	$(OPENSCAD) -o $@ -D 'part="$*"' $<

clean:
	rm -f stl/*.stl

.PHONY: all clean
