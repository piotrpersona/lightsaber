#include <FastLED.h>

constexpr uint8_t LED_PIN = 6;
constexpr uint16_t STRIP_A_LEDS = 144;
constexpr uint16_t STRIP_B_LEDS = 142;
constexpr uint16_t NUM_LEDS = STRIP_A_LEDS + STRIP_B_LEDS;
#ifndef TEST_BRIGHTNESS
#define TEST_BRIGHTNESS 70
#endif

#ifndef TEST_MAX_MA
#define TEST_MAX_MA 400
#endif

constexpr uint8_t BRIGHTNESS = TEST_BRIGHTNESS;
constexpr uint16_t MAX_MA = TEST_MAX_MA;
constexpr unsigned long COLOR_MS = 5000;
constexpr uint8_t FLICKER_DEPTH = 80;
constexpr uint8_t SPIKE_DEPTH = 100;
constexpr uint8_t SPIKE_CHANCE = 50;
constexpr uint8_t FLICKER_MIN_FRAMES = 3;
constexpr uint8_t FLICKER_MAX_FRAMES = 7;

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
constexpr uint8_t COLOR_COUNT = sizeof(colors) / sizeof(colors[0]);

void setup() {
  FastLED.addLeds<WS2812B, LED_PIN, GRB>(leds, NUM_LEDS);
  FastLED.setMaxPowerInVoltsAndMilliamps(5, MAX_MA);
  FastLED.setBrightness(BRIGHTNESS);
  pinMode(LED_BUILTIN, OUTPUT);
  digitalWrite(LED_BUILTIN, HIGH);
}

void loop() {
  static uint8_t dimming = 0;
  static uint8_t dimmingTarget = 0;
  static uint8_t dimmingFrames = 0;

  if (dimmingFrames == 0) {
    dimmingFrames = random8(FLICKER_MIN_FRAMES, FLICKER_MAX_FRAMES);
    dimmingTarget = random8() < SPIKE_CHANCE ? random8(FLICKER_DEPTH, SPIKE_DEPTH) : random8(FLICKER_DEPTH);
  }
  dimmingFrames--;
  dimming = (dimming * 2 + dimmingTarget) / 3;

  fill_solid(leds, NUM_LEDS, colors[(millis() / COLOR_MS) % COLOR_COUNT]);
  fadeToBlackBy(leds, NUM_LEDS, dimming);
  FastLED.show();
  delay(5);
}
