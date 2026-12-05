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

.PHONY: test
test:
	arduino-cli compile --upload --fqbn $(FQBN) --port $(PORT) --build-property "compiler.cpp.extra_flags=-DTEST_COLOR=$(COLOR)" firmware/striptest
