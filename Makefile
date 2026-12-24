FQBN := arduino:avr:nano:cpu=atmega328
SKETCH := firmware/lightsaber
PORT ?= $(firstword $(wildcard /dev/cu.usbserial-*))
POWER_MA ?= 400

.PHONY: build upload

build:
	arduino-cli compile --fqbn $(FQBN) --build-property "compiler.cpp.extra_flags=-DPOWER_MA=$(POWER_MA)" $(SKETCH)

upload: build
	arduino-cli upload --fqbn $(FQBN) --port $(PORT) $(SKETCH)

BRIGHTNESS ?= 70
MAX_MA ?= 400

.PHONY: test
test:
	arduino-cli compile --upload --fqbn $(FQBN) --port $(PORT) --build-property "compiler.cpp.extra_flags=-DTEST_BRIGHTNESS=$(BRIGHTNESS) -DTEST_MAX_MA=$(MAX_MA)" firmware/striptest

HILT_PARTS := sled pommel emitter tip
USB ?= 1

.PHONY: hilt
hilt:
	for p in $(HILT_PARTS); do openscad -D "usb=$(USB)" -D "part=\"$$p\"" -o cad/hilt_$$p.stl cad/hilt.scad || exit 1; done

STYLES := luke quigon

.PHONY: styles
styles:
	for s in $(STYLES); do for p in lower upper pommel; do openscad -D "usb=$(USB)" -D "style=\"$$s\"" -D "part=\"$$p\"" -o cad/hilt_$${s}_$$p.stl cad/hilt.scad || exit 1; done; done

TIPS := 19:2 15:1.9
TIP_STEMS := 7

.PHONY: tips
tips:
	for t in $(TIPS); do h=$${t%:*}; for s in $(TIP_STEMS); do openscad -D "part=\"tip\"" -D "tip_h=$$h" -D "tip_round=$${t#*:}" -D "tip_stem=$$s" -o cad/hilt_tip_h$${h}_stem$${s}.stl cad/hilt.scad || exit 1; done; done
