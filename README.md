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
| `cad/hilt.scad` | Rękojeść z rury aluminiowej 35/31 mm (domyślnie, `style = "alu"`): drukujesz `sled`, `pommel`, `emitter`. Podgląd rury z otworami: `part = "tube"`. Warianty w całości drukowane: `style = "luke"` lub `"quigon"`. `make hilt` robi STL-e w `cad/hilt_*.stl` (wymaga OpenSCAD). `make tips` robi 2 tipy do rury 21 mm: kopułka 19 lub 15 mm, czop 7 mm. |

## Piny

| Pin Nano | Do czego |
| --- | --- |
| D6 | taśmy WS2812B, przez rezystor 330 Ω |
| D2 | przycisk do GND (`INPUT_PULLUP`) |

## Porty w pommelu

| `usb` | Porty | Eksport |
| --- | --- | --- |
| 1 (domyślnie) | ładowanie | `make hilt` |
| 2 | ładowanie i programowanie | `make hilt USB=2` |

W pommelu są tylko gniazda USB-C. Nano i TP4056 siedzą w sankach z wpiętymi wtykami męskimi. TP4056 wsuwasz pod Nano od strony pommela (drukuj od nowa także `sled`).

Przed drukiem zmierz płytki i popraw `chg_board` i `port_board` w `cad/hilt.scad`. Płytkę z gniazdem wsuwasz od tyłu pommela, gniazdem w stronę otworu, i blokujesz kawałkiem filamentu 1,75 mm. Śruba M3 pommela wchodzi z boku (90° od przycisku). Styl `luke` nie ma portów.

Okablowanie:

- ogniwo do `B+` i `B-` modułu TP4056,
- `OUT+` do wyłącznika, `OUT-` do masy układu,
- ładowanie: VBUS i GND z gniazda w pommelu do wtyku w TP4056,
- programowanie (`usb = 2`): VBUS, D-, D+, GND z gniazda do wtyku w Nano, 1:1.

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
- Ogniwo 18650 nie ma zabezpieczenia. Ładuj je tylko przez TP4056 z zabezpieczeniem albo w zewnętrznej ładowarce.
- Ładowanie przez pommel też tylko przy wyłączniku w pozycji OFF.
- `POWER_MA` ogranicza prąd taśm. Domyślnie 400 mA (USB). Na baterii użyj 2500 mA, bo tyle wytrzyma złącze JST SM.

## Materiały

- Tutorial: https://www.youtube.com/watch?v=ZKYb_dgEIXs
