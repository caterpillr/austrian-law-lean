# Review: K-StrG 2017 §§ 4, 16, 25 bis 27, 33, 60, 63a und Vorarlberger Straßengesetz § 40

Gelesen: Normtexte der geltenden und früheren Fassungen (RIS-Zwischenspeicher), Fragen und Signaturen vor dem Modell; dann die
Module `KtnStrG/Kostentragung.lean`, `KtnStrG/Einreihung.lean`, `KtnStrG/Tunnel.lean`, `VbgStrG/Tunnel.lean` und
`Fragen/StrassenKosten.lean`. Die Lärm-Module (§§ 66 bis 69) waren nicht Gegenstand. Eine Judikaturabfrage wiederholt
(`LStG Krnt 2017 §60`, VwGH: Ra 2021/06/0098 und Ro 2018/06/0001, deckt sich mit dem Modulkopf). Die §§ 72 bis 74 haben für die
geprüften Bestimmungen keine Wirkung (bestätigt). Kein Build ausgeführt.

Kein Fund der Klasse 1 oder 2.

## Klasse 3 (überzogen oder nicht bedacht)

1. **Haltestelle im Ortsgebiet, Erhaltung** (`Kostentragung.haltestelleGemeinde`, `haltestelle_ohne_einigung`,
   `Fragen.StrassenKosten.frage_ktn_haltestelle`). § 26 Abs 2 nennt „Fahrflächen für Haltestellen“ als Ortsbedürfnis, und nach
   § 27 Abs 3 obliegt die Erhaltung solcher Ausgestaltungen (§ 26) der Gemeinde. § 16 Abs 4 teilt dagegen Herstellung und
   Erhaltung. Im Ortsgebiet kann die Gemeinde die Erhaltung also nach § 27 Abs 3 ganz treffen; das Modell sagt ohne Eingabe zum
   Ortsgebiet immer die Hälfte, und die Frage antwortet „Nein“. Vorschlag: das Verhältnis der beiden Regeln als Wortlautfrage
   nennen und Funktion samt Frage auf „außerhalb des Ortsgebiets“ oder auf die Herstellung beschränken, oder für die Erhaltung
   im Ortsgebiet `none` geben.
2. **Vorarlberg, Unkenntlichmachen** (`frage_vbg_loeschen`, `VbgStrG.Tunnel.speicherung`). Dass § 40 Abs 5 nur das Löschen nennt,
   stimmt. Ob ein vollständiges Anonymisieren datenschutzrechtlich als Löschen gilt (DSG, DSGVO), ist damit nicht entschieden
   (die Datenschutzbehörde hat das in einem Bescheid bejaht; hier nicht nachgelesen). Die Frage nach nur unkenntlich gemachten
   Gesichtern ist auch wegen der Kennzeichen zu verneinen, die Begründung „Vorarlberg nennt nur das Löschen“ trägt aber nicht
   allein. Vorschlag: in die Wortlautfragen des Moduls aufnehmen und in der Antwort auf den Wortlaut beschränken.

## Klasse 4 (Text)

3. `frage_ktn_ortsmehrkosten`: „davor trug sie sie ganz“. Die frühere Fassung (`LKT40011358`) erlaubte dem Land einen Beitrag bis
   50 vH der Baukosten einer einfachen Ausführung (`landesbeitragAlt`) und nahm Gehsteige auf Brücken bis 1,5 m aus. Ergänzen:
   „vorbehaltlich eines freiwilligen Landesbeitrags“.
4. Sätze nur für einen Stichtag, Docstring allgemein: `radweg_ohne_einigung` (1. 6. 2026; „seit 1. 7. 2023“; die Voraussetzung
   „keine andere Straßenkategorie“, § 16 Abs 2 Satz 3, fehlt im Docstring und im Befund), `haltestelle_ohne_einigung`,
   `ortsmehrkosten_seit_2023_halb` (nur 1. 7. 2023), `ortsmehrkosten_vor_2023_ganz` (nur 30. 6. 2023), `nach_72_stunden_weg`,
   `bis_72_stunden_erlaubt`, `vbg_nur_loeschen`, `gemeindestrasse_nur_vorarlberg` (nur 1. 6. 2026). Stichtag nennen oder mit
   Datumshypothese allgemein beweisen.
5. § 32 (Verpflichtungen aus besonderem Rechtstitel bleiben unberührt; §§ 16 Abs 1 und 25 Abs 1 behalten ihn vor) steht in
   `Kostentragung.lean` weder als Annahme noch unter „Nicht modelliert“.
6. `gehwegZahltGemeinde`: „außerhalb des Ortsgebiets“ und „kein Radverkehrsweg“ sind Voraussetzungen ohne Eingabe und stehen nur im
   Docstring. Als Annahme im Kopf nennen oder als Eingaben führen.
7. § 27 in der Fassung bis 30. 6. 2023 (`LKT40011360`) ist nicht „auch Bezirksstraßen, sonst gleich“: Abs 3 hatte einen zweiten
   Satz (Gemeinden erhalten und betreiben im Ortsgebiet die aus verkehrstechnischen Gründen errichtete Beleuchtung auf eigene
   Kosten). Er ist weder modelliert noch als Unterschied genannt.
8. Vorarlberg § 40 alt (`LVB40009698`) enthielt Abs 9 (Übertragung an Dritte), die geltende Fassung nicht. Die Aussage im
   Modulkopf zur Speicherung stimmt; „inhaltlich gleich“ für den ganzen Paragraphen stimmt nicht.

## Geprüft ohne Fund

Grenztage 30. 6./1. 7. 2023, 30-vH-Deckel, 72 Stunden und 72 Stunden 1 Minute, Sechsmonatsfrist des § 60 (1. 12. und
3. 12. 2026; 2. 11. 2026 offen), Zuständigkeit nach § 33 Abs 5, Parteistellung nach Ra 2021/06/0098, Befreiung nach § 33 Abs 6.


## Erledigung

| Fund | Was geschah |
|---|---|
| 3.1 | Wortlautfrage Haltestellen im Ortsgebiet im Kopf; Funktion, Befund und Frage auf die Herstellung bezogen. |
| 3.2 | Wortlautfrage zum Unkenntlichmachen in `VbgStrG/Tunnel`; Antwort „nach dem Wortlaut“. |
| 4.3 | Antwort nennt den Landesbeitrag und die Brückengehsteige. |
| 4.4 | Docstrings nennen den Stichtag; Befund nennt die andere Straßenkategorie. |
| 4.5, 4.7 | § 32 und die alte Fassung des § 27 Abs 3 unter „Nicht modelliert“. |
| 4.6 | Keine Änderung: die Eingrenzung steht als Annahme im Docstring. |
| 4.8 | Betrifft nur eine Arbeitsnotiz; der Modulkopf ist richtig. |
