# Lista części

`[x]` – mam, `[ ]` – do kupienia.

## 1. Rękojeść – złączki mosiężne i hardware (1" i 3/4")
- [ ] Zakończenie od góry (emiter): np. tuleja zaciskowa z przelotem pod ostrze 25 mm / 1" (np. ER40), dysza 3/4"–1" lub korek mosiężny 1" GZ z nawierconą dyszą M10×1 (zależnie od tego, czy miecz ma mieć ostrze, czy być statycznym propem).
- [ ] Zakończenie od dołu (pommel): zaślepka mosiężna 1" GW (lub kolanko 45° 1" GW×GW + korek 1" GZ + uszczelka 1").
- [ ] Detale zewnętrzne: dysze M10×1 (2–3 szt.), śruby imbusowe M3 / M4 (kilka szt.) oraz 2× śruba dociskowa robaczkowa M4×6 (blokowanie ostrza w emiterze).
- [x] Przedłużka mosiężna 1" (GZ × GW), dł. 80–100 mm – 1 szt. (korpus chwytu).
- [x] Mufa mosiężna 1" (GW × GW) – 1–2 szt. (łączenie segmentów / gniazdo emitera).
- [x] Redukcja mosiężna 1" × 3/4" (GW × GW lub GZ × GW) – 1–2 szt.
- [x] Nypel mosiężny 3/4" (GZ × GZ) – 1 szt.

## 2. Ostrze NeoPixel (100% DIY)
- [ ] Pianka polietylenowa (pakowa) biała, gr. 1–2 mm – arkusz lub mała rolka (dyfuzor i amortyzator wokół sklejonych plecami taśm).
- [ ] Folia celofanowa przezroczysta lub biała kalka techniczna – do zwinięcia wewnątrz rury przy ściance.
- [ ] Krążek z przezroczystego/mlecznego PC lub PMMA 25 mm (albo czubek blade tip 25 mm) + klej epoksydowy dwuskładnikowy przezroczysty.
- [x] 2× taśma LED adresowalna WS2812B – 144 LED/m, 5V, szerokość 10 mm, IP20 lub IP30 (bez żelu/silikonu), po 1 m na stronę (łącznie 2 m).
- [x] Rura z poliwęglanu litego (PC) bezbarwna – średnica zewnętrzna 25 mm, ścianka 2 mm (25/21 mm) lub 3 mm (25/19 mm), długość 100 cm (nie PMMA/pleksi).

## 3. Elektronika i zasilanie (18650)
- [ ] Moduł TP4056 z USB-C i zabezpieczeniem (pady `B+ B- OUT+ OUT-`) – 1 szt., siedzi w sankach pod Nano.
- [ ] Płytka z gniazdem USB-C żeńskim (pady VBUS, D-, D+, GND, z rezystorami 5,1 kΩ na CC) – 1 szt. na port (`usb = 1`: 1, `usb = 2`: 2).
- [ ] Wtyk USB-C męski do lutowania, płaski (obudowa maks. 6,5 mm) – tyle samo co gniazd, plus ok. 15 cm przewodu na każdy.
- [x] Arduino Nano (ATmega328P, USB-C lub Mini-USB, najlepiej bez wlutowanych goldpinów) – 1 szt.
- [x] Złącze 3-pinowe JST-SM (wtyk + gniazdo z przewodami) – 1 szt. (do wypinania ostrza).
- [x] Przewód silikonowy linka AWG 22 lub AWG 24 – po 1 m w 3 kolorach (czerwony, czarny, zielony/żółty).
- [x] Przełącznik suwakowy lub kołyskowy mini (ON-OFF) – 1 szt. (główny wyłącznik zasilania).
- [x] Przycisk chwilowy (monostabilny NO) wandaloodporny metalowy 12 mm – 1 szt.
- [x] Kondensator elektrolityczny 470 µF lub 1000 µF (min. 6,3 V / 10 V) – 1 szt. (równolegle na zasilaniu taśmy LED).
- [x] Rezystor 330 Ω lub 470 Ω (0,25 W) – 1 szt. (na linię danych LED).
- [x] Koszyk na 1 ogniwo 18650 (pojedynczy, z przewodami) – 1 szt.
- [x] Ogniwo Li-Ion 18650 wysokoprądowe (min. 10–15 A) – 1 szt. (np. Samsung 30Q, Sony/Murata VTC5A, Molicel P28A).

## 4. Chassis (sanki), montaż i wykończenie
- [ ] Rura aluminiowa 35 mm, ścianka 2 mm (środek 31 mm), dł. 290 mm. Z `cad/hilt.scad` drukujesz `sled`, `pommel`, `emitter` (PETG, nie PLA – ogniwo się grzeje). Śruby M3×8 (2 szt., pommel i emiter przez ściankę rury), M4 do ostrza, 2 kawałki filamentu 1,75 mm jako kołki za gniazdami w pommelu.
- [ ] Koszulka termokurczliwa 25–30 mm (10 cm do zaizolowania Arduino Nano) + cienkie koszulki 2–4 mm na przewody.
- [ ] Opaski zaciskowe (trytytki) mini 2,5×100 mm – paczka.
- [ ] Postarzanie / malowanie mosiądzu: papier ścierny wodny P600–P800 oraz P1500–P2000 / wełna stalowa 0000, odtłuszczacz (IPA / benzyna ekstrakcyjna), podkład do metali kolorowych w sprayu, czarny lakier w sprayu (satyna/półmat) + taśma malarska na gwinty.

## 5. Narzędzia
- [ ] Wiertła do metalu HSS: 3,3 mm (pod M4), 9 mm (pod M10×1), 12 mm (lub stopniowe pod przycisk).
- [ ] Gwintowniki: M4 (śruba ostrza) oraz opcjonalnie M10×1.
- [ ] Punktak, imadło, kombinerki/szczypce precyzyjne, nożyk techniczny.
- [x] Lutownica + cyna z topnikiem (np. Sn60Pb40).
