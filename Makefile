FQBN := arduino:avr:nano:cpu=atmega328old
SKETCH := firmware/lightsaber
PORT ?= /dev/cu.usbserial-0001

.PHONY: build upload

build:
	arduino-cli compile --fqbn $(FQBN) $(SKETCH)

upload: build
	arduino-cli upload --fqbn $(FQBN) --port $(PORT) $(SKETCH)
