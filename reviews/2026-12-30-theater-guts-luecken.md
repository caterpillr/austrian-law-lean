# Review: TAG (§§ 8, 18, 21, 41, 46) und GutsAngG (§§ 21–23, 27, 22a, 29–31, 34)

**K1: 0 · K2: 2 · K3: 2 · K4: 5**

In den nachgerechneten Grenztagen kein Fehler. Inoffiziell, keine Rechtsauskunft.

## Vorgehen

Zuerst nur Gesetzestext (Themenordner), die Fragen ohne Beweise und die Signaturen gelesen; Antworten und Grenztage vor den Modulen selbst bestimmt (nicht als Datei abgelegt). Danach Skill, Module, Prüfblatt, Rechtssatzdatei und `NOR40123192`. `tools/zitate.py` über die fünf Fachmodule: OK. Drei Eingaben (K2-1, K2-2, K3-1) mit `lake env lean` auf einer Datei in `/tmp` gegen den vorhandenen Bau nachgerechnet. Kein `lake build`, keine RIS-Abfrage, kein Gate; Trefferzahlen der Judikatursuche nicht geprüft.

## Eigene Grenztage gegen das Modell

| Fall | selbst bestimmt (letzter Tag) | Modell |
| --- | --- | --- |
| Abholung, Aufführung 2. 3. / 7. 3. 2026 | 9. 3. / 16. 3. | gleich |
| Tod 9. 3. 2026, mit / ohne Haushalt; Tod 31. 1. 2027 mit | 9. 4. / 23. 3.; 1. 3. 2027 | gleich |
| Auflösung 9. 3. 2026 ohne / mit; 11. 3. ohne | 12. 3. / 23. 3.; 16. 3. | gleich |
| Karenzende 15. 9. 2026, ab / unter drei Monaten | 15. 6. / 15. 7. | gleich |
| Karenzende 14. 9. 2026 | 12. 6. sicher, 14. 6. offen, 15. 6. spät | gleich |
| Übernahme 2. 3. 2026, acht Wochen | 27. 4. | gleich |
| § 34, erhebbar 2. 3. / 5. 3. 2027 | 2. 9. / 6. 9. 2027 | gleich |
| Geburt 15. 3. 1962, Ende am 14. 3. 2027 | offen | gleich |

Die zehn Fragen habe ich ebenso beantwortet, mit den Vorbehalten K3-2 und K4-1. `hoechstesEnde` hatte ich nicht vorab bestimmt.

## K2

**K2-1 `TAG/Beschaeftigung.lean:98, 117`: Ergebnisse für Gäste, obwohl § 41 Abs 4 die Bestimmung ausschließt.**
§ 8 Abs 2 und 3 und § 18 gelten bei Gastverträgen nicht. Keine der beiden Funktionen hat dafür eine Eingabe, auch die Docstrings nennen die Annahme „kein Gastvertrag“ nicht (nur der Dateikopf, Z. 48). Ein Gast erhält `aufloesungZulaessig ⟨2026,9,1⟩ false true .ja true .ja true = some .ja` und `monatlicheGewaehrleistung … none = some 15`. Vorschlag: Eingabe `gastvertrag` (dann `none`), oder die Annahme in beide Docstrings.

**K2-2 `GutsAG/Dienstwohnung.lean:120`: `hoechstesEnde` nimmt jede Zahl von Verlängerungsmonaten.**
§ 23 Abs 2 erlaubt höchstens zwei, ausnahmsweise einen weiteren Monat. `hoechstesEnde ⟨2026,3,9⟩ true 12 = some (.am 9. 4. 2027)`, laut Docstring „das späteste Ende, bis zu dem das Gericht verlängern darf“. Vorschlag: `n > 3` ergibt `none`, oder statt `n` die Wertung aus `hoechstMonate` übergeben.

## K3

**K3-1 `GutsAG/Dienstwohnung.lean:122`: ohne eigenen Haushalt ist eine Lesart fest verdrahtet.**
Tod 7. 3. 2026, n = 2: Modell `.am 21. 5.` (ab dem unverschobenen 21. 3.). Ab dem verschobenen Fristende 23. 3. wäre es der 26. 5. (23. 5. Samstag, 25. 5. Pfingstmontag). Der Dateikopf nennt die Wahl (Z. 35), ein Satz zum Unterschied fehlt, und das Ergebnis ist nicht `offen`.

**K3-2 `Fragen/TheaterUndGutsdienst.lean:50`: Voraussetzung fehlt in der Frage.**
„Karenz endet am 15. September … reicht eine Erklärung am 1. Juli? Nein.“ Bei einer Karenz unter drei Monaten reicht sie (Frist 15. 7.). Die Dauer steht nur in der Antwort. Vorschlag: „Ihre mindestens dreimonatige Karenz …“.

## K4

- **K4-1** `Fragen/…:36`: Die Antwort lässt weg, dass die Verlängerung nur für Angehörige im gemeinsamen Haushalt gilt (§ 23 Abs 2). Das „Ja, räumen“ nennt weder Abs 3 (Teil sofort) noch Abs 4 (Kranke, Wöchnerinnen).
- **K4-2** `GutsAG/Selbstkuendigung.lean:56–62`: Der Austritt innerhalb der Schutzfrist (§ 22a Abs 3 Z 1) ist weder gerechnet noch unter „Nicht modelliert“ genannt; der `@key` auf `abs3` (Z. 150) deckt ihn still mit ab. Das Kindesalter der Z 2 ist keine Eingabe (Z. 191).
- **K4-3** `TAG/Beschaeftigung.lean:35, 133`: „in dem gleichen Betrag“ als festgesetzte Vergütung ist eine Lesart ohne Hinweis im Docstring und ohne Unterschiedsbeispiel (Vergütung 10 000, Jahresbezüge 36 000: 10 000 oder 36 000).
- **K4-4** `TAG/Beschaeftigung.lean:140`: § 21 Abs 2 sagt „nur, wenn“. `haftungBesondererWert true false = true` liest sich als „haftet“, obwohl nur eine notwendige Bedingung erfüllt ist.
- **K4-5** `TAG/Beschaeftigung.lean:117`: Ob in der Nachfrist angemessen beschäftigt wurde, ist eine Wertung (§ 18 Abs 1), steckt aber im `Bool` `fristFruchtlosAbgelaufen`.

## Prüfblatt (Stichprobe)

- TAG §§ 1–4, 6 „ändern kein gerechnetes Ergebnis“: nicht ganz richtig. § 3 Abs 2 gibt selbst einen Anspruch (angemessenes Entgelt), § 1 entscheidet über die Anwendbarkeit; besser „nicht modelliert“.
- TAG § 24 (Ende durch Zeitablauf, nicht modelliert) und GutsAngG § 19 (Schriftform, nicht modelliert): Begründung trifft zu.
- Rechtsprechungszeile §§ 29–34: RS0105213 führt in der Rechtssatzdatei auch § 29 und fehlt (betrifft die vertragliche Abfertigung, kein Ergebnis ändert sich). RS0028477 steht dort unter § 22, das Modul erklärt das.

## Sonst

`TAG/Gastvertrag.lean` (beide Fassungen, Übergang, Rundung, Sätze), `GutsAG/Ersatz.lean` und die Rechtssatzzitate: kein Befund.

## Erledigung

* K2-1: behoben, Eingabe `gastvertrag` in `monatlicheGewaehrleistung` und `aufloesungZulaessig` (dann `none`).
* K2-2: behoben, `hoechstesEnde` gibt bei mehr als drei Monaten `none`.
* K3-1: behoben, rechnerisches und verschobenes Ende werden gerechnet, bei Abweichung `offen` (Beispiel Tod 7. 3. 2026).
* K3-2, K4-1: Fragen ergänzt.
* K4-2: unter „Nicht modelliert“ genannt.
* K4-3: Lesart im Docstring genannt; ein Unterschiedsbeispiel gibt es nicht.
* K4-4: `haftungBesondererWert` ist eine `Wertung` (`nein` oder `offen`, nie `ja`).
* K4-5: `fristFruchtlosAbgelaufen` ist eine `Wertung`.
* Prüfblatt: Zeile zu §§ 1–4, 6 und RS0105213 berichtigt bzw. ergänzt.
