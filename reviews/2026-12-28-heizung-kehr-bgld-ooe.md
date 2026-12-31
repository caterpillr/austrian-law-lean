# Review Feuerpolizei/Heizung (w1228-100), unabhängige Gegenprüfung

Format: Datei:Zeile – Klasse (1 falsches Ergebnis / 2 zu sicheres Ergebnis / 3 Formulierung / 4 Prosa) – Text – Modell – Vorschlag. Pfade ab AustrianLawLean/.

1. BgldHKV/Ueberpruefung.lean:55-57 (auch :24, ueber_70kw_beides) – Klasse 2, schwer – § 42a Abs 1 VO: „alle zwölf Jahre … entsprechend dem 6a. Abschnitt des Bgld. HKG“. Das Gesetz selbst (20001217, § 36a Abs 1, 2): über 70 kW alle FÜNF Jahre ab Baujahr, über 290 kW alle drei Jahre; § 36b nimmt Vertrag/Versorger (bei Gleichwertigkeit) und Gebäudeautomation aus – Modell: `.jahre 12` für jede Anlage über 70 kW, Gesetz „nicht modelliert“, Widerspruch nirgends genannt – Vorschlag: `.offen` (oder § 36a/36b mitmodellieren, Gesetz vor Verordnung), Widerspruch 12 gegen 5/3 als Befund.
2. OoeLuftEG/Ueberpruefung.lean:58-59 (Befunde :27-28, biogen_offen, ww_offen; Fragen/FeuerpolizeiHeizung.lean:43-47; site/befunde.md letzter Punkt) – Klasse 1 (PLAUSIBEL, m. E. stark) – Z 3 lit b nennt Warmwasserbereiter ab 26 kW und „sonstige“ Anlagen unter 50 kW mit nicht standardisierter Biomasse „jährlich“. Ginge Z 1/Z 2 vor, wäre lit b ganz leer (ab 50 kW gilt schon lit a); also speziellere Regel. Auch kumulativ gelesen ist jährlich zu prüfen – Modell: `.offen`, „der Text sagt nicht, welche vorgeht“ – Vorschlag: `.jaehrlich`, Sätze, Frage und Befunde anpassen.
3. WHLKG/Ueberpruefung.lean:48-53 (Nicht modelliert :26-31; Fragen :29-33) – Klasse 2 – § 30 Abs 7: die Überprüfungen nach Abs 1 „müssen dann nicht durchgeführt werden, wenn die Kriterien des § 23a eingehalten werden“ (§ 23a Abs 8 verweist auf § 14b Abs 2/4, Gebäudeautomatisierung) – Modell: immer `.jahre 3`/`.jahre 12`; Abs 7 wird nirgends erwähnt, Frage „13 kW: Ja“ ohne Vorbehalt – Vorschlag: Eingabe (Kriterien erfüllt, ggf. `.offen`, weil der Verweis auf „Kriterien des § 23a“ unscharf ist) oder mindestens Vorbehalt in Kopf und Frage.
4. Fragen/FeuerpolizeiHeizung.lean:85-90 – Klasse 1 – Wien § 30 erfasst nur Klimaanlagen und kombinierte Klima-/Lüftungsanlagen, keine Wärmepumpen als solche – Antwort prüft eine „Wärmepumpe“ mit `WHLKG.klimaDreiJahre` und begründet „Wien nicht“ mit „mehr als 12 kW“ – Vorschlag: Frage auf „Klimaanlage“ ändern.
5. Fragen/FeuerpolizeiHeizung.lean:24 – Klasse 3 – „mehr als 12 kW“ ist bei genau 12 kW eindeutig nicht erfüllt, nichts ist offen – Docstring antwortet „Offen“, Satz sagt `nichtGeregelt` – Vorschlag: „Nach § 30 Abs 1 nicht (keine Pflicht aus dieser Bestimmung)“.
6. SbgHeizV/Inspektion.lean:26 (Kopf :5, Code :54) – Klasse 3 (PLAUSIBEL) – `vorStichtag` betrifft den Zeitpunkt des Sachverhalts; § 38 Abs 3 betrifft das Alter der Anlage. Laut Kopf hat die Fassung 15.8.2019-31.5.2020 Abs 1 wortgleich und keinen Abs 3, dort wäre also „zehn Jahre“ – Modell: `offen`, begründet mit „Anwendung auf ältere Anlagen“ – Vorschlag: Begründung berichtigen (frühere Fassungen nicht modelliert) oder diesen Zeitraum ausrechnen.
7. OoeLuftEG/Ueberpruefung.lean:5,19,80 – Klasse 4 – `LOO40021774` galt laut Cache vom 11.12.2020 bis 30.4.2026 – Kopf nennt sie „Fassung vom 1. Juni 2025“, Stichtag 1.6.2025 ist nur ein Abrufdatum; 2020-2025 bleibt unnötig `offen` – Vorschlag: Geltungszeitraum nennen, Stichtag 11.12.2020.
8. OoeLuftEG/Kehrpflicht.lean:23 – Klasse 3 – § 32 Abs 3 regelt, wie oft geprüft wird – Befund: Fang „ist doppelt so lange gültig“ – Vorschlag: „wird nur halb so oft geprüft“.
9. OoeLuftEG/Kehrpflicht.lean:47 – Klasse 2, gering – Pflicht nur für „benützte Fänge“; Abs 4 erlaubt der Behörde, die Zahl der Überprüfungen zu ändern – `dichtheitJahre` hat keine Eingabe `benuetzt` – Vorschlag: Eingabe oder Annahme im Docstring (Abs 4 steht schon unter „Nicht modelliert“).
10. Fragen/FeuerpolizeiHeizung.lean:50 – Klasse 4 – § 31a Abs 1a (Vertrag/Versorger) kann ebenfalls ausnehmen – Antwort „Ja“ nennt nur Abs 1b als Vorbehalt – Vorschlag: ergänzen.

Stichprobe Zitate (§ 39, § 42a, § 25 Z 3, § 31a Abs 1b, § 32 Abs 3, Sbg § 28, Wien § 30): wortgetreu.
Blind (Schritt 1) deckten sich die Grenzen 11 999/12 000, 15 000/15 001, 49 999/50 000, 70 000/70 001 und die Kombinationen Automation/Vertrag bzw. Nichtwohn/Wohn mit dem Modell; Abweichungen nur bei Punkt 1 bis 4.
Ergebnis: 10 Befunde (wesentlich: 1 bis 4).

## Erledigung

| Nr | Erledigung |
| --- | --- |
| 1 | Spannung zum Gesetz (Bgld. HKG § 36a: fünf Jahre ab Baujahr, über 290 kW drei) im Befund `BgldHKV/Ueberpruefung.lean` festgehalten; die Verordnungsfrist bleibt als Wortlaut der Verordnung, nicht als Lesart; offen gelassen. |
| 2 | Nicht entschieden: Z 3 lit b und „sonstige“ bleiben `offen` (Lesart im Befund benannt). |
| 3 | Wien § 30 Abs 7 (Entfall bei § 23a-Kriterien) in „Nicht modelliert“ und in der Frage aufgenommen; Ergebnisse gelten ohne die Ausnahme. |
| 4 | Frage von „Wärmepumpe“ auf „Klimaanlage“ geändert; Vergleich nennt die Wärmepumpen als Unterschied. |
| 5 | Antwort der Wien-12-kW-Frage auf „Nein“ mit Begründung (mehr als 12 kW). |
| 6 | Begründung für `offen` vor dem Stichtag (Sbg § 28) präzisiert: Vorgängerfassung ohne Abs 3 ergäbe „zehn Jahre“, welche Fassung gilt, ist nicht geklärt. |
| 7 | Geltungszeitraum von `LOO40021774` (11. 12. 2020 bis 30. 4. 2026) im Kopf genannt. |
| 8 | „doppelt so lange gültig“ durch „nur halb so oft geprüft“ ersetzt. |
| 9 | Annahme „benützter Fang“ und Abs 4 im Docstring genannt. |
| 10 | Antwort der Oö-Klimafrage nennt den Vertrag nach Abs 1a als offen. |
