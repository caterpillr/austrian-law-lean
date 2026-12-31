# Review (PR-Stand): NÖ Gemeinde-Verwaltungsabgabentarif 2026 und 2027

Unabhängige Prüfung gegen den Tarif 2026 (`LNO40083566`), die Kundmachung LGBl. Nr. 71/2026 und das NÖ LGVwAbgG (Gesetzesnummer 20000568,
Stand 31. 12. 2026), erst nur der Text, dann die Module. Ohne RIS-Abfragen und ohne Lake-Build: Zahlen und Grenztage sind am Code von Hand
nachgerechnet. Die wörtlichen Rechtssätze (LVwG-AV-412/001-2026, Ra 2019/02/0041) liegen nicht im Zwischenspeicher dieses Arbeitsbaums und
sind hier nicht neu geprüft.

Klasse 1 = falsches Ergebnis, 2 = falsche oder überzogene Aussage, 3 und 4 = klein.

## Beträge, Stichtag, allgemeine Regeln

* Alle festen Ansätze beider Jahre, der Höchstbetrag (1.417 / 1.462 Euro), die Mindestbeträge der Posten 29 und 37, der Höchstbetrag der Post 17
  lit b und die Entfälle (21, 23, 36, ab 2027 auch 32) stimmen mit den Texten überein.
* Geltung: Der Tarif 2027 gilt ab 1. 1. 2027. Eine Übergangsbestimmung enthält die Kundmachung nicht. Über alt oder neu entscheidet daher der Tag, an
  dem die Pflicht entsteht (§ 4 Abs 1: rechtskräftige Verleihung oder Vornahme der Amtshandlung; bei Post 20 das Ende der Beschau). So rechnet das Modell.
* §§ 1 Abs 1 und 3, 4 Abs 2, 5 und 8 sowie die Sätze zu den Posten 11, 17, 20, 34, 35 und 37 entsprechen dem Text in den ausgewiesenen Lesarten.
* Klasse 1: kein Fund.

## Befunde

1. **Klasse 2.** `Fragen/NoeGemeindeabgaben.lean`, `frage_unterhalt`: Die Frage lautet, ob „eine Bewilligung der Gemeinde kostenlos“ ist, die
   Antwort „Ja, soweit …“. § 8 betrifft nur die Verwaltungsabgabe nach diesem Gesetz. Andere Kosten derselben Bewilligung (etwa Bundesgebühren) sind
   weder geprüft noch modelliert, und `einzuheben` rechnet nur die Verwaltungsabgabe. Vorschlag: „Muss die Verwaltungsabgabe der Gemeinde gezahlt werden,
   wenn …“, Antwort „Insoweit nicht“.
2. **Klasse 2.** `frage_haus`, ebenso `frage_nachtraeglich`: „Sie bauen … ein Haus … Das sind 124 Euro“ gilt nur für die Post 29. Der Dateikopf von
   `Berechnung` sagt selbst, dass ein Gebäude im vereinfachten Verfahren auch unter Nr. 31 (2027: 51 Euro) fallen könnte und die Zuordnung Eingabe
   ist. Die Antwort nennt diese Bedingung nicht, der Satz `neubau .j2027 15000` setzt sie voraus. Vorschlag: „im gewöhnlichen Bewilligungsverfahren
   (Post 29)“ in die Frage aufnehmen. In `frage_nachtraeglich` außerdem den Deckel als Lesart nennen („nach der Lesart des Modells je einzelner
   Abgabe“).
3. **Klasse 3.** `Berechnung.angefangeneMonate` / `strassenarbeiten`, Monatsende: Vom 29. 1. 2027 (ebenso 30. und 31. 1.) bis 28. 2. 2027 zählt das
   Modell zwei angefangene Monate (122 Euro). Grund: `plusMonate` klemmt auf den 28. 2., und `bis.lt` verlangt einen Tag davor. Fehlt der entsprechende
   Tag im Zielmonat, ist ebenso vertretbar, dass der Monat erst mit dem 28. 2. endet (so § 902 Abs 2 ABGB für Fristen: letzter Tag des Monats; dann ein
   Monat, 61 Euro). Die Annahme im Dateikopf nennt nur den ersten Tag der Befristung. Vorschlag: diesen Fall `offen` geben oder als Lesart mit
   Beispiel nennen.
4. **Klasse 3.** `frage_noegemeindeabgaben_gemeinsam`: „jeder von Ihnen haftet für den ganzen Betrag“ beweist der Satz nicht (nur „einmal“). Bei
   `gemeinsamGesamt` ist das ausgewiesen, in der Frage nicht. Ebenso ist „ab 1219 Quadratmetern schon weniger als das Doppelte“ in `frage_nachtraeglich`
   nicht Teil des Satzes (inhaltlich richtig, `deckel_schwellen` zeigt nur die Schwelle).
5. **Klasse 4.** `Totenbeschau`, Befund „Feiertag vor Sonntag“: Dieselbe Überschneidung trifft auch einen Feiertag nach einem Feiertag (26. 12.
   tagsüber ist im Modell immer `offen`, weil die Nacht des 25. 12. bis zum nächsten Werktag reicht). Das folgt aus den Lesarten, der häufigste Fall
   fehlt aber im Befund.

## Nicht im Diff, beim Zusammenführen ansehen

`fleet/state/work/noe-gemeindetarif-2027/UEBERSICHT.md` nennt den Satz `NoeGemeindeAbgabentarif.jahreswechsel`; er heißt
`noegemeindeabgabentarif_jahreswechsel`.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: Frage zur Verwaltungsabgabe, Antwort „Nein, soweit …“. |
| 2 | Behoben: gewöhnliches Verfahren in der Frage, Deckel als Lesart genannt. |
| 3 | Behoben: `monatsendeOffen`, der Fall 29. 1. bis 28. 2. ist `offen`, mit Beispiel und Annahme. |
| 4 | Deckelbeispiel bei 1219 m² im Satz; die Haftung steht als „nach dem Gesetz“ (§ 5), das Modell rechnet nur, dass einmal zu zahlen ist. |
| 5 | Im Befund ergänzt. |
| UEBERSICHT | Die Übersichtszeile ist an den richtigen Satz gebunden. |
