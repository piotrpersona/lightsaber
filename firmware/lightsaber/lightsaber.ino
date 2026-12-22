#include <FastLED.h>

#ifndef POWER_MA
#define POWER_MA 400
#endif

constexpr uint8_t LED_PIN = 6;
constexpr uint8_t BUTTON_PIN = 2;
constexpr uint16_t STRIP_A_LEDS = 144;
constexpr uint16_t STRIP_B_LEDS = 142;
constexpr uint16_t NUM_LEDS = STRIP_A_LEDS + STRIP_B_LEDS;
constexpr uint16_t BLADE_LEDS = max(STRIP_A_LEDS, STRIP_B_LEDS);
constexpr uint16_t MAX_MA = POWER_MA;
constexpr uint16_t STEP = 9;
constexpr uint8_t FLICKER_DEPTH = 80;
constexpr uint8_t SPIKE_DEPTH = 100;
constexpr uint8_t SPIKE_CHANCE = 50;
constexpr uint8_t FLICKER_MIN_FRAMES = 3;
constexpr uint8_t FLICKER_MAX_FRAMES = 7;
constexpr unsigned long LONG_PRESS_MS = 500;
constexpr unsigned long DOUBLE_CLICK_MS = 900;
constexpr unsigned long DEBOUNCE_MS = 50;

CRGB leds[NUM_LEDS];
const CRGB colors[] = {
    CRGB::Green,
    CRGB(0, 0, 255),
    CRGB::Red,
    CRGB(255, 15, 0),
    CRGB(255, 160, 0),
    CRGB(255, 255, 255),
    CRGB(0, 255, 192),
    CRGB(0, 255, 64),
    CRGB(100, 0, 255),
    CRGB(48, 0, 255),
};
const uint8_t colorCount = sizeof(colors) / sizeof(colors[0]);

uint8_t colorIndex = 0;
bool bladeOn = false;
uint16_t length = 0;
bool rawPressed = false;
bool stablePressed = false;
unsigned long rawChangedAt = 0;
bool wasPressed = false;
bool longHandled = false;
bool clickPending = false;
unsigned long pressedAt = 0;
unsigned long releasedAt = 0;
uint8_t dimming = 0;
uint8_t dimmingTarget = 0;
uint8_t dimmingFrames = 0;

void setup() {
  FastLED.addLeds<WS2812B, LED_PIN, GRB>(leds, NUM_LEDS);
  pinMode(BUTTON_PIN, INPUT_PULLUP);
  FastLED.clear(true);
}

void loop() {
  const bool raw = digitalRead(BUTTON_PIN) == LOW;
  const unsigned long now = millis();
  if (raw != rawPressed) {
    rawPressed = raw;
    rawChangedAt = now;
  }
  if (now - rawChangedAt >= DEBOUNCE_MS) {
    stablePressed = rawPressed;
  }
  const bool pressed = stablePressed;

  if (pressed && !wasPressed) {
    pressedAt = now;
    longHandled = false;
  }
  if (pressed && bladeOn && !longHandled && now - pressedAt >= LONG_PRESS_MS) {
    bladeOn = false;
    clickPending = false;
    longHandled = true;
  }
  if (!pressed && wasPressed && !longHandled) {
    if (!bladeOn) {
      bladeOn = true;
    } else if (clickPending && now - releasedAt <= DOUBLE_CLICK_MS) {
      colorIndex = (colorIndex + 1) % colorCount;
      clickPending = false;
    } else {
      clickPending = true;
      releasedAt = now;
    }
  }
  if (clickPending && now - releasedAt > DOUBLE_CLICK_MS) {
    clickPending = false;
  }
  wasPressed = pressed;

  const uint16_t target = bladeOn ? BLADE_LEDS : 0;
  if (length < target) {
    length = (length + STEP < target) ? length + STEP : target;
  } else if (length > target) {
    length = (length > STEP) ? length - STEP : 0;
  }

  if (dimmingFrames == 0) {
    dimmingFrames = random8(FLICKER_MIN_FRAMES, FLICKER_MAX_FRAMES);
    dimmingTarget = random8() < SPIKE_CHANCE ? random8(FLICKER_DEPTH, SPIKE_DEPTH) : random8(FLICKER_DEPTH);
  }
  dimmingFrames--;
  dimming = (dimming * 2 + dimmingTarget) / 3;

  fill_solid(leds, NUM_LEDS, CRGB::Black);
  const uint16_t lengthA = min(length, STRIP_A_LEDS);
  const uint16_t lengthB = min(length, STRIP_B_LEDS);
  fill_solid(leds, lengthA, colors[colorIndex]);
  fill_solid(leds + NUM_LEDS - lengthB, lengthB, colors[colorIndex]);
  const uint8_t brightness = calculate_max_brightness_for_power_vmA(leds, NUM_LEDS, 255, 5, MAX_MA);
  fadeToBlackBy(leds, NUM_LEDS, dimming);
  FastLED.show(brightness);
  delay(5);
}
