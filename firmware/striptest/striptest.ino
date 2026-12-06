#include <FastLED.h>

#ifdef TEST_RGB
#define TEST_CRGB CRGB(TEST_RGB)
#else
#ifndef TEST_COLOR
#define TEST_COLOR Green
#endif
#define TEST_CRGB CRGB::TEST_COLOR
#endif

constexpr uint8_t LED_PIN = 6;
constexpr uint16_t NUM_LEDS = 288;
constexpr int16_t TEST_LEDS = NUM_LEDS / 2;
#ifndef TEST_BRIGHTNESS
#define TEST_BRIGHTNESS 70
#endif

#ifndef TEST_MAX_MA
#define TEST_MAX_MA 400
#endif

constexpr uint8_t BRIGHTNESS = TEST_BRIGHTNESS;
constexpr uint16_t MAX_MA = TEST_MAX_MA;
constexpr int16_t STEP = 6;

CRGB leds[NUM_LEDS];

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

  length = constrain(length + direction, 0, TEST_LEDS);
  if (length == 0 || length == TEST_LEDS) {
    direction = -direction;
  }

  fill_solid(leds, NUM_LEDS, CRGB::Black);
  fill_solid(leds, length, TEST_CRGB);
  fill_solid(leds + NUM_LEDS - length, length, TEST_CRGB);
  FastLED.show();
  delay(length == 0 || length == TEST_LEDS ? 1000 : 5);
}
