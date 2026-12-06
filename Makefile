FQBN := arduino:avr:nano:cpu=atmega328
SKETCH := firmware/lightsaber
PORT ?= $(firstword $(wildcard /dev/cu.usbserial-*))
POWER_MA ?= 400

.PHONY: build upload

build:
	arduino-cli compile --fqbn $(FQBN) --build-property "compiler.cpp.extra_flags=-DPOWER_MA=$(POWER_MA)" $(SKETCH)

upload: build
	arduino-cli upload --fqbn $(FQBN) --port $(PORT) $(SKETCH)

COLOR ?= Green
RGB ?=
BRIGHTNESS ?= 70
MAX_MA ?= 400

.PHONY: test
test:
	arduino-cli compile --upload --fqbn $(FQBN) --port $(PORT) --build-property "compiler.cpp.extra_flags=$(if $(RGB),-DTEST_RGB=$(RGB),-DTEST_COLOR=$(COLOR)) -DTEST_BRIGHTNESS=$(BRIGHTNESS) -DTEST_MAX_MA=$(MAX_MA)" firmware/striptest

HILT_PARTS := tube sled lower upper pommel

.PHONY: hilt
hilt:
	for p in $(HILT_PARTS); do openscad -D "part=\"$$p\"" -o cad/hilt_$$p.stl cad/hilt.scad || exit 1; done

STYLES := luke quigon

.PHONY: styles
styles:
	for s in $(STYLES); do for p in lower upper pommel; do openscad -D "style=\"$$s\"" -D "part=\"$$p\"" -o cad/hilt_$${s}_$$p.stl cad/hilt.scad || exit 1; done; done
