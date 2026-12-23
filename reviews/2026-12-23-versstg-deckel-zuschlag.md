# Semantische Gegenprüfung: VersStG § 6 Abs 3, Zuschlag auf den Höchstbetrag (KfzBStR 2021 Rz 1695, 1697)

Geprüft: die Ergänzungen in `VersStG/Motorbezogen.lean` und `Fragen/Kfzsteuern.lean` sowie die Registereinträge zu Rz 1695 und 1697 in `quellen/richtlinien/bmf-findok.json`, gegen § 6 VersStG (`NOR40268817`) und den Wortlaut von KfzBStR 2021 Rz 1694, 1695 und 1697. Nichts gebaut; die Beträge wurden von Hand und mit einer Nebenrechnung geprüft.

## Befunde

1. **Klasse 3** – `Fragen/Kfzsteuern.lean`, `frage_lieferwagen_deckel`: Die Frage nennt den Antrieb nicht. Das „Nein, es sind 79,20 Euro“ gilt nur für „anderen Antrieb“ (§ 6 Abs 1 Z 3 lit b sublit bb). Ein rein elektrischer Lieferwagen N1 mit 190 kW und gleichem Zulassungsdatum fällt unter Z 3 lit a: Höchstbetrag 76 Euro, kein Zuschlag nach Abs 3 (`Uebrige.elektro 190`). Ändern: „Lieferwagen mit Verbrennungsmotor (etwa Diesel)“.
2. **Klasse 4** – `VersStG/Motorbezogen.lean`, Modulkopf zu Rz 1697: „verglichen ist nur dieses Beispiel“ stimmt, lässt aber offen, dass die beiden Rechenwege nicht immer denselben Cent ergeben. Gegenbeispiel: 91 kW, halbjährlich. Je Stufe gerundet 43,38 + 0,70 = 44,08 Euro; `inCent` über die Summe 44,07 Euro. Ändern: diesen Unterschied nennen. Dass die Randzahl je Stufe rundet, ist aus ihren ausgewiesenen Zwischenbeträgen erschlossen; eine Rundungsregel spricht sie nicht aus.
3. **Klasse 4** – `frage_lieferwagen_deckel`: „eine Gerichtsentscheidung dazu wurde nicht gefunden“ ist weiter als die Suche. Der Modulkopf belegt nur VwGH-Abfragen zu § 6 (beim ersten Lauf zehn von elf Treffern gesichtet). Ändern: „beim VwGH nicht gefunden“.

## Ohne Befund

* **Rechtsfolge:** Der Höchstbetrag steht in Abs 1; nach Abs 3 „erhöht sich“ diese Steuer. Für 190 kW monatlich also 72 Euro plus 10 % = 79,20 Euro. Rz 1695 rechnet ebenso.
* **Schwellen:** 34 kW: 6,20 / 6,572 / 6,696 / 6,82 Euro; 35 kW: 6,82 / 7,229 / 7,365 / 7,502 Euro; 133 kW: 71,37 / 75,652 / 77,079 / 78,507 Euro; 134 kW: 72 / 76,32 / 77,76 / 79,20 Euro (jährlich / halbjährlich / vierteljährlich / monatlich, auf Tausendstel abgeschnitten).
* **Zitate:** Die beiden neuen Zitate aus Rz 1695 stehen wörtlich im Registerwortlaut. Die Beträge und Beispiele aus Rz 1695 (864 und 912 Euro) und Rz 1697 (65,32 und 391,92 Euro) stimmen.
* **Sätze:** `uebrige_zuschlag_kfzbstr_rz1695`, `uebrige_alt_mit_zuschlag_deckel_gdw` (echte Äquivalenz) und `deckel_nach_zuschlag_leer` sagen nicht mehr als ihre Docstrings; die Gegenlesart ist als solche gekennzeichnet.
* **Einordnung:** Die Richtlinie steht im Modulkopf und in der Frage als Verwaltungspraxis, nicht als Gesetz.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Antrieb in der Frage) | `frage_lieferwagen_deckel` nennt jetzt den Diesel und die abweichende Regel für Elektrofahrzeuge. |
| 2 (Rundung je Stufe) | Modulkopf von `VersStG/Motorbezogen.lean`: Rundung je Stufe als Lesung der Zwischenbeträge formuliert, abweichendes Beispiel 91 kW genannt. |
| 3 (Reichweite der Suche) | Die Frage sagt „des VwGH“. |
