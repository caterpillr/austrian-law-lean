# Review: Strafbestimmungen der sieben Landes-Tierzuchtgesetze (29. 12. 2026)

Geprüft gegen die Texte vom 29. 12. 2026 (K § 19, NÖ § 22, Oö § 20, Sbg § 25, Tir § 19, Vlbg § 26, Wien § 19). Für die Funde 1 bis 3
zusätzlich VStG aus dem lokalen Zwischenspeicher (§ 8 `NOR12063090`, § 16 `NOR12063098`, § 22 `NOR40147707`) und der Wortlaut von § 26 Abs 1
in `AustrianLawLean/VStG/Zustaendigkeit25.lean`. Kein RIS-Abruf, kein Build.

Klassen: 1 = falsches Ergebnis, 2 = falscher Wortlaut oder falsche Quelle, 3 = Prosa.

## Funde

| Nr | Datei, Deklaration | Gesetz | Modell | Klasse |
| --- | --- | --- | --- | --- |
| 1 | `Fragen/Tierzucht.lean`: `frage_ooe_versuch`, `frage_tirol_versuch`; ebenso `versuchStrafbar` in `KTZG`, `NOeTZG`, `OoeTZG`, `TirTZG` | Die Paragraphen schweigen. § 8 Abs 1 VStG: Strafbar ist der Versuch nur, wenn eine Verwaltungsvorschrift ihn ausdrücklich für strafbar erklärt. | Antwort „Offen“. Richtig ist: Nein (kein Paragraph dieser vier Länder erklärt ihn für strafbar). `SbgLBG/Strafen.lean` und `StmkSG/Pflichten.lean` wenden § 8 schon an. | 1 |
| 2 | `Fragen/Tierzucht.lean`: `frage_kaernten_ersatz`, `frage_wien_ersatz`; `Tierzucht/Strafrahmen.lean`: `pruefeErsatzfreiheit` | Die Paragraphen (K, Oö, Tir, Vlbg, Wien) schweigen. § 16 Abs 1 VStG: Eine Ersatzfreiheitsstrafe ist zugleich festzusetzen. Abs 2: höchstens zwei Wochen, wenn nichts anderes bestimmt ist. | „Offen“ bzw. `nichtGeregelt` für jede Dauer, auch für 10 Wochen. Richtig ist: ja, bis zwei Wochen. `ersatzfreiheit_schweigen` beweist das Falsche mit. | 1 |
| 3 | `Fragen/Tierzucht.lean`: `frage_ooe_behoerde` | § 20 Oö: „Bezirksverwaltungsbehörde“. Sie schließt die Bezirkshauptmannschaft nicht aus; diese ist außerhalb der Statutarstädte selbst die Bezirksverwaltungsbehörde. | Antwort: „nicht die Bezirkshauptmannschaft“. Falsch, der Zusatz ist zu streichen. Der Satz beweist ihn auch nicht (nur zwei verschiedene Konstruktoren). | 1 |
| 4 | Kopf von `Tierzucht/Strafrahmen.lean`, `Tierzucht/Vergleich.lean`, `Fragen/Tierzucht.lean`; „Nicht modelliert“ der Länderdateien | Versuch, Ersatzfreiheit, Subsidiarität und Zuständigkeit regelt subsidiär das VStG, ein Bundesgesetz. | Verwiesen wird auf das „Verwaltungsstrafrecht des Landes“, das nicht gelesen sei. Falsche Quelle. | 2 |
| 5 | `Vergleich.subsidiaritaet_genannt` und Kopf; `NOeTZG.frage_noe_subsidiaer` | § 22 Abs 1 VStG: Subsidiarität gilt, soweit nichts anderes bestimmt ist, also auch in den sechs anderen Ländern. | „Die Subsidiarität nennt nur Niederösterreich“ stimmt als Wortlautaussage, legt aber ohne Hinweis auf § 22 VStG einen Unterschied nahe, den es nicht gibt. | 3 |
| 6 | `SlbgTZG/Strafen.lean` („Nicht modelliert“, Behörde) | § 19 Abs 1 Sbg: Behörde im Sinn des Gesetzes ist das Organ der Landwirtschaftskammer, „soweit nicht anderes bestimmt ist“. § 26 Abs 1 VStG: sonst Bezirksverwaltungsbehörde. | `schweigt` ist für § 25 richtig. Die allgemeine Regel desselben Gesetzes ist aber „nicht gelesen“; wer für Strafen zuständig ist, sollte benannt und als offen oder entschieden begründet werden. | 3 |
| 7 | `frage_ooe_versuch`, `frage_tirol_versuch`, `frage_tirol_verfall` | Siehe Fund 1; § 19 Abs 2 Tir nennt auch Samen mit Erbfehlern. | `≠ .wert true` gälte auch bei `.wert false` und zeigt kein „offen“. `verfall = .wert true` zeigt nichts über Erbfehler (gilt genauso für Kärnten, wo der Text sie nicht nennt). | 3 |
| 8 | `Tierzucht/Strafrahmen.lean`, `Tierzucht/Vergleich.lean`, `Fragen/Tierzucht.lean` (Köpfe, Docstrings) | Hausstil: „…“ nur für Normwortlaut. | „Nicht modelliert“, „zulässig“, „ueberschritten“, „schweigt“, „nicht geregelt“, „offen“, „nein“ stehen in „…“ statt in ‚…‘. | 3 |

Zu den Funden 1 und 2: `Geregelt.schweigt` darf für den Strafparagraphen selbst bleiben. Die Antworten und Prüfungen brauchen dann die
VStG-Auffangregel (mit Import oder Zitat). Folgeänderungen: Vergleich (Kopf), `site/befunde.md` („nicht geregelt, nie nein“).

## Geprüft und richtig

- Höchstbetrag 7.300 Euro in allen sieben Ländern; kein Verordnungsvorbehalt und keine Anpassung des Betrags in den Strafparagraphen.
- Behörden: K, NÖ, Oö, Tir Bezirksverwaltungsbehörde, Vlbg Bezirkshauptmannschaft, Wien Magistrat, Sbg § 25 nennt keine.
- Ersatzfreiheitsstrafe ausdrücklich nur NÖ (3 Wochen) und Sbg (2 Wochen).
- Versuch ausdrücklich nur Sbg (Abs 3), Vlbg (Abs 3), Wien (Abs 2). Verfall im Strafparagraphen nur K und Tir (Abs 2, Befugnis; Tir mit Erbfehlern).
- Subsidiaritätsklausel im Strafparagraphen nur NÖ. NÖ Abs 3 (Strafgelder) und Vlbg Abs 4 richtig wiedergegeben.
- `schweigt` steht nur, wo der Strafparagraph wirklich nichts sagt.
- Die Zitate aus den Strafparagraphen in den sieben Länderdateien stehen wörtlich in den Texten.
- `inkraft` und Dokumentnummern der sieben Strafparagraphen stimmen mit dem Verzeichnis (`INDEX.md`) überein; dort keine früheren Fassungen.
- Anzahl der Ziffern bzw. Buchstaben (K 31, NÖ 27, Sbg 25, Wien 26, Vlbg a bis x) stimmt.
- Übrige Antworten in `Fragen/Tierzucht.lean` (Geldstrafe K und Wien, NÖ Ersatz und Subsidiarität, Sbg, Tir Verfall, Vlbg): folgen dem Text.
- Befund in `site/befunde.md` zu Höchstbetrag, Ersatzfreiheitsnennung und Versuch: wortlautgetreu (Vorbehalt Fund 1 und 2).

## Erledigung

| Nr | Erledigung |
| --- | --- |
| 1 | Geändert: die Fragen zum Versuch (`frage_ooe_versuch`, `frage_tirol_versuch`) prüfen jetzt den Wert `.schweigt "…"` statt `≠ .wert true`. Die Antworten nennen § 8 VStG (Bund) und sagen, dass das Landes-VStG nicht gelesen ist. Das Modell bleibt bei „nicht geregelt“, weil das anwendbare Landes-VStG nicht geprüft ist. |
| 2 | Geändert: die Fragen zur Ersatzfreiheitsstrafe (`frage_kaernten_ersatz`, `frage_wien_ersatz`) nennen § 16 Abs 2 VStG (Bund: höchstens zwei Wochen) mit Vorbehalt auf das Landes-VStG. Der Satz `ersatzfreiheit_schweigen` beweist nur „nicht geregelt“, nicht „nein“. |
| 3 | Geändert: die Antwort zur Oberösterreich-Behörde (`frage_ooe_behoerde`) nennt die Bezirksverwaltungsbehörde und die Bezirkshauptmannschaft außerhalb der Statutarstädte. |
| 4 | Offen: das Landes-Verwaltungsstrafrecht ist nicht gelesen. Im Kopf der Module steht es als „nicht gelesen“; im PR als offener Punkt. |
| 5–8 | Nicht geändert (Prosa, Hausstil): Subsidiarität über § 22 VStG, Zuständigkeit Sbg, Erbfehler-Wortlaut und „…“ für eigene Begriffe bleiben als offene Punkte. |
