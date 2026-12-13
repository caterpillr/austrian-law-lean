Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: Landes-Sonderabgaben, Allaussagen (2026-12-13)

Geprüft: `AustrianLawLean/LandesAbg/SonderabgabenAllaussagen.lean`, `AustrianLawLean/Fragen/Sonderabgaben.lean`, gegen `AustrianLawLean/LandesAbg/Sonderabgaben.lean` (dort keine Definition geändert) und `ORFBeitrG.Beitragspflicht.beitragMonat` (= 1530). Nur gelesen und gerechnet, kein RIS, kein Build.

## Gesamteindruck

Kein Fund der Klassen 1 und 2. Alle Richtungen stimmen mit den Lean-Sätzen überein. Die Rechenproben:

* `prozentAbgabe_nah`: `r = ⌊(b·p+500)/1000⌋·10`, also `100·r ≤ b·p+500` und `b·p < 100·r+500`; "höchstens fünf Cent" und "genau fünf Cent über dem Vielfachen wird aufgerundet" stimmen. 30 % von 1 530 = 459, gerundet 460; 20 % = 306, gerundet 310.
* `orf_kaernten_lt_steiermark`: `r ≤ 459·n+5 < 470·n` für `n ≥ 1`; bei `n = 0` beides 0 (so im Docstring).
* `sport_neu_gt_alt_ab_40`: `25·g/1000 ≥ 1` ab `g = 40`, damit unterscheiden sich die Abrundungen; 40 Cent ergibt 4 gegen 5, 30 Cent ergibt 3 gegen 3 (Beispiel stimmt, "hinreichend, nicht genau" stimmt).
* `sport_bruttonutzen_le_entgelt`: `x·7/10 ≤ x`; Richtung wie im Befund.
* `umweltRahmen_gdw` und `umweltRahmen_scharf`: `100·e ≤ 120·a` ist gleichwertig zu `5·e ≤ 6·a`; `⌊6a/5⌋` ist das Maximum.
* Motorboot: 200 Zehntel kW mal 249/10 = 4 980, mal 374/10 = 7 480, mal 190/10 = 3 800, 400 mal 190/10 = 7 600. Alle Beispiele stimmen. 2026-Werte (125/164, 190/249 je kW) sind für jede Leistung kleiner oder gleich den 2027-Werten (246, 374); die Befreiung ist von der Fassung unabhängig.
* Seuche: `seucheWerte` entspricht dem `let` in `Sonderabgaben.seuche` Zweig für Zweig. `seuche_schritt` bei `l = 3500` gibt 1 500 + 440 = 1 940, bei `l = 3501` gibt es 1 940 und 2 380 (`⌈1/1000⌉ = 1`, `⌈1001/1000⌉ = 2`), also stimmt die Verschiebung um 1 000. 7 500 Liter: 1 500 + 4·440 = 3 260 stimmt.
* Kur: `kurabgabe_none_gdw`, `befreit`, `voll`, `hoechstens` stimmen mit der Definition überein.
* Bau: `2·r ≤ es·(2e+u) < 2·r+2`; `bauabgabe_erdgeschoss_teurer` hat die Richtung "vorher (Fläche übrig) ≤ nachher (Fläche im Erdgeschoss)", die Frage antwortet richtig "Nein". Beispiele 130 400, 65 200, 652 stimmen; 65 852 ≤ 66 504 stimmt.
* Alle in `## Befunde` und im Kopf genannten Bezeichner existieren. Die Zitate im Kopf stimmen wörtlich mit dem Kopf von `Sonderabgaben.lean` überein.
* Fassungen/Stufen: "strenger" für die Einnahmengrenze (2026 grundbetrag 5 000, geltend 6 540, 2027 7 000) ist die richtige Richtung: höhere Grenze, schwerer zu erfüllen. `gewerbsmaessig_ab2027_dann_2026` und `gewerbsmaessig_geltend_dann_grundbetrag` beweisen genau das, und das Gegenbeispiel 6 000 Euro ist im `example` ausgewiesen. "Nie niedriger" für Motorboot und Seuche ist durch die Werte gedeckt (siehe oben); die 2027-Aussagen hängen an der Lesart, dass das Gesetz bzw. die Kundmachung als geltender Wert 2027 vorgeht, und das nennen Kopf und Annahmen ausdrücklich.

## Funde

### Klasse 3 (überzogene Behauptung)

1. **Datei:** `AustrianLawLean/LandesAbg/SonderabgabenAllaussagen.lean`, Kopf `## Befunde` (Zeilen 40 bis 41) sowie Docstrings von `gewerbsmaessig_gdw`, `gewerbsmaessig_ab2027_dann_2026`, `gewerbsmaessig_geltend_dann_grundbetrag`. **Behauptung:** "Wo eine ausschließlich gewerbsmäßige Verwendung nach der Fassung 2027 anzunehmen ist, ist sie es auch nach der Fassung 2026"; `gewerbsmaessig_gdw`: "ist genau dann anzunehmen". **Lean:** `gewerbsmaessigAnzunehmen` ist nach dem Docstring in `Sonderabgaben.lean` nur die **notwendige** Bedingung (Wortlaut: "nur dann anzunehmen", Konzession, Absicht, Einnahmen, 70 Stunden; Aufzeichnung und Nachweis nach Abs 3, vgl. VwGH 2013/17/0137, nicht modelliert). Der Satz beweist daher nur: Sind die Bedingungen der Z 1 bis 3 nach 2027 erfüllt, dann auch nach 2026. Dass die Verwendung "anzunehmen" ist, folgt daraus rechtlich nicht. **Vorschlag:** im Befund und in den Docstrings "sind die Voraussetzungen der Z 1 bis 3 (notwendige Bedingung, ohne Aufzeichnung und Nachweis nach Abs 3) erfüllt" statt "anzunehmen"; "genau dann" nur für das Modellprädikat.

2. **Datei:** `AustrianLawLean/LandesAbg/SonderabgabenAllaussagen.lean`, Kopf `## Befunde` (Kurabgabe, Zeilen 44 bis 45). **Behauptung:** "alle anderen zahlen genau Satz mal Nächte". **Lean:** `kurabgabe_voll` gilt für Alter ab 15 ohne Hauptwohnsitz im Kurort. `Sonderabgaben.lean` führt weitere Befreiungen (Aufenthalt über ein Jahr "u. a.", § 2 Abs 2) und die Ermäßigung für Sozialversicherungsträger als nicht modelliert. Im Gesetz zahlen also nicht "alle anderen" genau Satz mal Nächte. **Vorschlag:** "alle anderen im Modell (ohne die übrigen Befreiungen und Ermäßigungen des § 2 Abs 2, siehe Nicht modelliert)". Das Vorspannwort "im Modell" steht nur im Kopf der Befunde, nicht in diesem Punkt.

### Klasse 4 (kleinere Unschärfen)

3. **Datei:** `SonderabgabenAllaussagen.lean`, letztes `example` (Docstring Zeile 416). Der Text "101 m² übrige Geschosse und 1 m² mehr im Erdgeschoss: 65 200 Cent, 130 400 Cent" passt nicht: 65 200 und 130 400 sind die Werte für 100 m², der Beispielsatz vergleicht 101 m² übrige Geschosse (65 852 Cent) mit 1 m² Erdgeschoss plus 100 m² übrige (66 504 Cent). Das `example` ist richtig, der Docstring falsch.

4. **Datei:** `AustrianLawLean/Fragen/Sonderabgaben.lean`, `frage_bau_erdgeschoss`. Die Frage spricht von "Wohnfläche vom Obergeschoss". Das Gesetz knüpft an die Bruttogeschoßfläche an (Erdgeschoss zur Gänze, übrige Geschosse zur Hälfte), nicht an die Wohnfläche. Fragen müssen den Fachbegriff des Gesetzes verwenden (AGENTS.md, Notiz AP 10). Auch "Obergeschoss" ist enger als "übrige Geschosse" (Keller, Dachgeschoss, Tiefgarage).

5. **Datei:** `Fragen/Sonderabgaben.lean`, `frage_seuche_stufen`. Frage und Antwort sprechen von "jeder weitere angefangene Block von 1.000 Litern" und nennen für 2027 5,00 Euro. Der Lean-Satz in der Frage beweist nur die Verschiebung um genau 1 000 Liter (`l ≥ 3500`) für 2026 und `geltend`; innerhalb eines angefangenen Blocks (z. B. 3 501 bis 4 500) bleibt der Betrag gleich, und die Zahl 5,00 Euro steht in keinem Satz der Frage. Dazu steht der "Ja"-Antwort die Annahme von 2026 (nur der geltende Wert) zugrunde. `seuche_schritt` gilt für alle Fassungen und Stufen. **Vorschlag:** Wortlaut auf "um 1.000 Liter mehr" bringen, 2027 entweder als Satz in der Frage (`seuche_schritt .ab2027 .geltend`) beweisen oder weglassen.

6. **Datei:** `Fragen/Sonderabgaben.lean`, `frage_motorboot_2027`. Die Frage lautet "für irgendein Boot niedriger", beantwortet wird der Monatsbetrag im Modell. Die Antwort "Nein" hängt an der Lesart, dass das Gesetz ab 2027 gegenüber der noch nicht außer Kraft getretenen Verordnung LGBl. Nr. 93/2024 als geltender Wert vorgeht (nach der Verordnung allein blieben es 2,49 Euro je kW, also derselbe Wert wie 2026). Der Kopf der Fragen-Datei nennt die Lesart pauschal, die Antwort selbst nicht. **Vorschlag:** in der Antwort den Zusatz "nach der Lesart, dass der Betrag des Gesetzes ab 2027 gilt" aufnehmen, und "für irgendein Boot" auf "den Monatsbetrag" einschränken.

7. **Datei:** `SonderabgabenAllaussagen.lean`, `example` zu `gewerbsmaessig_ab2027_dann_2026` (Zeile 291). Der Docstring sagt "in der Fassung 2027 anzunehmen und damit auch 2026 (Grundbetrag und geltender Wert)". Das Beispiel prüft nur `.stichtag2026 .geltend` für 7 001 Euro, nicht `.stichtag2026 .grundbetrag` für 7 001 Euro (der 6 000-Euro-Fall prüft den Grundbetrag zwar, aber nicht im Zusammenhang mit der 2027-Aussage). Kleine Lücke im Beispiel.

8. **Datei:** `SonderabgabenAllaussagen.lean`, `motorboot_2027_nicht_niedriger` und `seuche_2027_nicht_niedriger`. Docstring: "der geltende Wert 2026". Der Satz ist stärker (beliebige Stufe 2026 auf der linken Seite, jede 2027-Stufe rechts); beim Grundbetrag der Seuchenvorsorge ist der Wert 2027 mit dem Wert 2026 gleich (1 500/440), die Aussage "für kein Volumen niedriger" ist dort trivial wahr. Das ist keine Fehlaussage, aber der Docstring könnte beide Stufen nennen; dass `seuche .ab2027 .grundbetrag` die Beträge des Gesetzes (nicht der Kundmachung) trägt, sollte dort stehen.

9. **Datei:** `SonderabgabenAllaussagen.lean`, Kopf `## Befunde`, "bis 3.500 Liter gilt der Sockel" (`seuche_bis_3500`). Der Satz verlangt `1 ≤ l`; bei Volumen null ist die Abgabe null. Im Befund fehlt "über null" (steht im Docstring des Satzes).

## Zahl der Funde je Klasse

* Klasse 1: 0
* Klasse 2: 0
* Klasse 3: 2
* Klasse 4: 7

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3: Gewerbsmäßigkeit „anzunehmen“ gegen notwendige Bedingung | Docstrings und Befunde sprechen von der (notwendigen) Bedingung, „nur dann anzunehmen“, Nachweis nach Abs 3 nicht modelliert (`LandesAbg/SonderabgabenAllaussagen.lean`) |
| Klasse 3: Kurabgabe „alle anderen zahlen genau …“ | Befund nennt „im Modell“ und die nicht modellierten Befreiungen und Ermäßigungen |
| Klasse 4: Docstring des Bauabgabe-Beispiels | Werte berichtigt (101 m²: 65 852 Cent gegen 66 504 Cent) |
| Klasse 4: „Wohnfläche“ | Bruttogeschoßfläche (`Fragen/Sonderabgaben.lean`) |
| Klasse 4: `frage_seuche_stufen` | Antwort sagt, was bewiesen ist; 2027-Betrag gestrichen |
| Klasse 4: `frage_motorboot_2027` | Lesart zu 2027 in der Antwort, Reichweite „jede Leistung, jede Antriebsart“ |
| Klasse 4: übrige (Gewerbs-Beispiel, Docstrings „2027 nicht niedriger“, „über null“) | Docstrings angeglichen; die Beispiele bleiben, sie prüfen die Aussagen der Sätze an konkreten Werten |
