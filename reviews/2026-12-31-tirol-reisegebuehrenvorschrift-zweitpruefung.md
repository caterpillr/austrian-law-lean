# Review: Tiroler Reisegebührenvorschrift (10000218), 31. 12. 2026

Geprüft: `AustrianLawLean/TirolRGV/Reisegebuehr.lean`, `AustrianLawLean/Fragen/TirolRGV.lean` (Diff), Übergabe, Prüfblatt, PR-Text gegen den RIS-Text (Zwischenspeicher). Erst Normtext, dann Modell. Kein Build.

## Ergebnis

Kein falscher Lean-Satz, keine verdrehte Ungleichung im Code. Die Grenzen (2 000 m; Reste 4, 7, 10 Stunden; 90 und 120 Minuten; Tag 30/31; Tag 15/16; dritter Folgemonat samt Jahreswechsel) stimmen. Die wörtlichen Zitate stimmen. § 8 Abs 1 bis 5 ist in `LTI40033097` (2012 bis 2023) gleich. Ein Fund der Klasse 1 und zwei der Klasse 2 liegen in der Prosa.

## Klasse 1 (verdrehte Aussage)

1. `uebergabe.json`, `befund`: „Die Tagesgebühr steigt mit der Dienstreisedauer nie“. Das ist das Gegenteil von `tagesgebuehrDrittel_monoton` (sie sinkt nie) und käme so in `site/befunde.md`.
   Behebung: „Die Tagesgebühr sinkt mit längerer Dienstreise nie“.

## Klasse 2 (sachlich falsch)

2. `Fragen/TirolRGV.lean`, Z. 31 bis 37 (`frage_tirol_nachtigung_90_minuten`): Die Frage nennt nur die Entfernung vom Wohnort und antwortet „Bei 91 Minuten gibt es sie“. Nach § 8 Abs 3 genügt, dass der Dienstort **oder** der Wohnort in höchstens 90 Minuten erreichbar ist. Gegenbeispiel: Wohnort 91, Dienstort 30 Minuten: keine Gebühr.
   Behebung: „Bei 91 Minuten sowohl zum Wohnort als auch zum Dienstort gibt es sie“ (dazu: keine Schlafstelle ersetzt, Unterkunft nicht gestellt).
3. `Reisegebuehr.lean`, Z. 72 bis 75 (Befunde): „Nach dem 45. Tag der Verhinderung gibt die Pauschale keine Auskunft“. Falsch: `pauschaleDreissigstel 46 5 = some 25`. `none` gibt es nur, wenn in **einem Monat** mehr als 30 Tage gekürzt werden (31 gekürzte Tage).
   Behebung: „Werden in einem Monat 31 Tage gekürzt, gibt die Pauschale keine Auskunft“; der Satz „ergibt mehr als 30 Dreißigstel“ bleibt sinngemäß.

## Klasse 3 (überzogen oder unvollständig)

4. `trennungsProzent` (Z. 262 bis 266) und `zuteilungsProzent`: 100 bzw. 50 auch dann, wenn die kurze Fahrt vorliegt. Dann gebührt „anstelle“ etwas anderes (§ 13 Abs 3, § 14 Abs 6 Satz 3). Behebung: im Docstring „nur wenn nicht `kurzeFahrtStattZuteilung`“ sagen oder als Eingabe führen.
5. § 14 Abs 7 (Dienstreise, Dienstzuteilung, Urlaub, Abwesenheit: § 13 Abs 4 bis 6 sinngemäß) ist weder modelliert noch unter „Nicht modelliert“ oder im Prüfblatt genannt. Ergänzen.
6. § 10: `tagesgebuehrGesamt` gibt bei einer Dienstreise in den Wohnort auch für die Aufenthaltszeit Tagesgebühr. Das Prüfblatt sagt, § 10 laufe über `dienstreise = false`; das trifft die Reise nicht, denn nur der Aufenthalt fällt heraus. „Nicht modelliert“ nennt § 10 nur als Zahl. Behebung: im Docstring von `tagesgebuehrGesamt` und im Kopf der Fragen sagen: `minuten` ohne Aufenthalt im Wohnort (bei Dienstzugeteilten auch im Dienstort); Prüfblatt berichtigen.
7. `fristergebnis` mit `fristEndeWerktag = false`: jede Einreichung im ganzen Folgemonat ist `nichtGeregelt`, auch am Monatsende, wo jede Lesart „verspätet“ ergäbe. Das folgt aus der Monatsrechnung; im Kopf (Lesart § 16 Abs 1) und in der Antwort zu Frage 4 sagen.

## Klasse 4 (kleinere Unschärfen)

8. Unmögliche Eingaben werden beantwortet: `zuteilungsProzent 0 = 100`; `pauschaleDreissigstel 0 32 = some 13`. Im Docstring nennen oder `none`.
9. Z. 77 bis 78: „nicht bis Ende November 2027“ erklärt nichts; streichen. Z. 121: nur § 9 Abs 1 genannt; bei Dienst- oder Privatfahrzeug gilt die tatsächliche Dauer (Abs 3).
10. `naechtigungsErsatzGrenze` gibt eine Obergrenze auch, wenn die Nächtigungsgebühr nach § 8 Abs 3 oder 4 entfällt; im Docstring „setzt den Anspruch voraus“ ergänzen.
11. `uebergabe.json`, `offen`: „§ 13 Abs 1 und 4 bis 7“; § 13 hat sechs Absätze. PR-Text: „Neun Bestimmungen“ (es sind sechs Paragraphen) und „Fassung ab 31. Dezember 2026“ (richtig: Stichtag; Fassungen ab 2012 bzw. 19. 8. 2023).

## Prüfblatt, „no effect“

§ 5, § 6 und § 7 nachgelesen: Wegkosten und Begriffe, keine Wirkung auf die berechneten Ergebnisse (bestätigt). § 10 Satz 2 (Wohnung als Dienststelle) gehört zu Fund 6.

Keine Rechtsauskunft.

## Erledigung

* Klasse 1 behoben (Befundtext: die Tagesgebühr sinkt mit längerer Dienstreise nie).
* Klasse 2 behoben (90-Minuten-Frage nennt Wohnort und Dienstort; Pauschale: mehr als 30 gekürzte Tage in einem Monat).
* Klasse 3 und 4 offen gelassen: fehlende Fälle (§ 13 Abs 3, § 14 Abs 7, § 10 Aufenthalt im Wohnort) sind Grenzen des Modells.
