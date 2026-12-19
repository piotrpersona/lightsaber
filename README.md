# lightsaber

Miecz świetlny: Arduino Nano, dwie taśmy WS2812B 144 LED/m plecami do siebie, rura poliwęglanowa 25/21 mm i mosiężna rękojeść z hydrauliki 1".

## Zawartość

| Ścieżka | Co to jest |
| --- | --- |
| `firmware/lightsaber/lightsaber.ino` | Kod na Nano (FastLED). Klik zapala i gasi, przytrzymanie 0,6 s zmienia kolor. |
| `docs/assembly.html` | Instrukcja montażu krok po kroku ze schematami. |
| `docs/parts.md` | Lista części. `[x]` mam, `[ ]` do kupienia. |
| `Makefile` | `make build` i `make upload` przez `arduino-cli`. |
| `firmware/striptest/` | Test dwóch połączonych pasków (286 diod: A 144, B 142): ostrze wysuwa się od obu końców, migocze i zmienia kolor co 5 s. `make test`. |
| `cad/hilt.scad` | Rękojeść z rury aluminiowej 35/31 mm (domyślnie, `style = "alu"`): drukujesz `sled`, `pommel`, `emitter`. Podgląd rury z otworami: `part = "tube"`. Warianty w całości drukowane: `style = "luke"` lub `"quigon"`. `make hilt` robi STL-e w `cad/hilt_*.stl` (wymaga OpenSCAD). |

## Piny

| Pin Nano | Do czego |
| --- | --- |
| D6 | taśmy WS2812B, przez rezystor 330 Ω |
| D2 | przycisk do GND (`INPUT_PULLUP`) |

## Uruchomienie

```sh
make build
make upload
make upload POWER_MA=2500
make test
```

Płytka: Arduino Nano, procesor ATmega328P (nowy bootloader). Wymaga biblioteki FastLED.

## Bezpieczeństwo

- Kabel USB wpinaj tylko przy wyłączniku głównym w pozycji OFF.
- Ogniwo 18650 nie ma zabezpieczenia. Ładuj je w zewnętrznej ładowarce.
- `POWER_MA` ogranicza prąd taśm. Domyślnie 400 mA (USB). Na baterii użyj 2500 mA, bo tyle wytrzyma złącze JST SM.

## Materiały

- Tutorial: https://www.youtube.com/watch?v=ZKYb_dgEIXs
