#include <FastLED.h>

#ifndef POWER_MA
#define POWER_MA 400
#endif

constexpr uint8_t LED_PIN = 6;
constexpr uint8_t BUTTON_PIN = 2;
constexpr uint16_t NUM_LEDS = 288;
constexpr uint16_t BLADE_LEDS = NUM_LEDS / 2;
constexpr uint16_t MAX_MA = POWER_MA;
constexpr uint16_t STEP = 8;
constexpr unsigned long LONG_PRESS_MS = 1000;
constexpr unsigned long DOUBLE_CLICK_MS = 600;
constexpr unsigned long DEBOUNCE_MS = 50;

CRGB leds[NUM_LEDS];
const CRGB colors[] = {
    CRGB::Green,
    CRGB::Blue,
    CRGB::Cyan,
    CRGB::Red,
    CRGB::Purple,
    CRGB(255, 45, 0),
    CRGB(235, 170, 0),
    CRGB(150, 255, 0),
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

void setup() {
  FastLED.addLeds<WS2812B, LED_PIN, GRB>(leds, NUM_LEDS);
  FastLED.setMaxPowerInVoltsAndMilliamps(5, MAX_MA);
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

  fill_solid(leds, NUM_LEDS, CRGB::Black);
  fill_solid(leds, length, colors[colorIndex]);
  fill_solid(leds + NUM_LEDS - length, length, colors[colorIndex]);
  FastLED.show();
  delay(5);
}
