#include <FastLED.h>

constexpr uint8_t LED_PIN = 6;
constexpr uint16_t STRIP_A_LEDS = 144;
constexpr uint16_t STRIP_B_LEDS = 142;
constexpr uint16_t NUM_LEDS = STRIP_A_LEDS + STRIP_B_LEDS;
constexpr int16_t TEST_LEDS = max(STRIP_A_LEDS, STRIP_B_LEDS);
#ifndef TEST_BRIGHTNESS
#define TEST_BRIGHTNESS 70
#endif

#ifndef TEST_MAX_MA
#define TEST_MAX_MA 400
#endif

constexpr uint8_t BRIGHTNESS = TEST_BRIGHTNESS;
constexpr uint16_t MAX_MA = TEST_MAX_MA;
constexpr int16_t STEP = 6;
constexpr unsigned long COLOR_MS = 5000;
constexpr uint8_t FLICKER_DEPTH = 60;
constexpr uint8_t SPIKE_DEPTH = 160;
constexpr uint8_t SPIKE_CHANCE = 30;
constexpr uint8_t FLICKER_MAX_FRAMES = 3;

CRGB leds[NUM_LEDS];
const CRGB colors[] = {
    CRGB::Green,
    CRGB::Blue,
    CRGB::Red,
    CRGB(255, 15, 0),
    CRGB(255, 160, 0),
    CRGB(0, 255, 192),
    CRGB(57, 0, 237),
    CRGB(160, 0, 255),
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
  static int16_t length = 0;
  static int16_t direction = STEP;
  static uint8_t dimming = 0;
  static uint8_t dimmingFrames = 0;

  length = constrain(length + direction, 0, TEST_LEDS);
  if (length == 0 || length == TEST_LEDS) {
    direction = -direction;
  }

  if (dimmingFrames == 0) {
    dimmingFrames = random8(1, FLICKER_MAX_FRAMES + 1);
    dimming = random8() < SPIKE_CHANCE ? random8(FLICKER_DEPTH, SPIKE_DEPTH) : random8(FLICKER_DEPTH);
  }
  dimmingFrames--;

  const CRGB color = colors[(millis() / COLOR_MS) % COLOR_COUNT];
  fill_solid(leds, NUM_LEDS, CRGB::Black);
  const int16_t lengthA = min(length, static_cast<int16_t>(STRIP_A_LEDS));
  const int16_t lengthB = min(length, static_cast<int16_t>(STRIP_B_LEDS));
  fill_solid(leds, lengthA, color);
  fill_solid(leds + NUM_LEDS - lengthB, lengthB, color);
  fadeToBlackBy(leds, NUM_LEDS, dimming);
  FastLED.show();
  delay(length == 0 || length == TEST_LEDS ? 1000 : 5);
}
