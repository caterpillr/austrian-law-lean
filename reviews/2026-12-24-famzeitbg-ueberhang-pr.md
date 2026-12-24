# Review: FamZeitbG, Familienzeit über den Bezugszeitraum hinaus (24. 12. 2026, zweite Gegenprüfung)

Unabhängige Prüfung nach `.agents/skills/semantische-pruefung`, nur gegen gespeicherte RIS-Seiten. Keine Rechtsauskunft.

## Antworten aus den Quellen (vor dem Vergleich)

* Freistellung länger als der Bezug: wenige Tage unschädlich (RS0132552); länger: nicht entschieden, kein Verlust angeordnet.
* Spätere Wiederaufnahme beim selben Dienstgeber (auch nach Arbeitslosengeld oder Karenzen): unschädlich.
* Beendigung ohne Wiederaufnahme: nach 10 ObS 10/19x (Punkt 5.4) und 88/26b (Rz 10) Verlust, nach 68/26m (Rz 17) offen.
* Gegenfall: Freistellung vier Tage länger, in diesen Tagen (nach dem Bezug) Krankengeld oder andere Arbeit. § 2 Abs 1 Z 3
  verlangt Familienzeit „im gesamten Anspruchszeitraum“; ein Verlust wegen Einkünften danach ist nirgends entschieden.

## Geprüft und zutreffend

Gerichte, Daten, ECLI, Randzahlen und wörtliche Zitate zu 10 ObS 10/19x (Punkte 5.3, 5.4, 8, 9), 68/26m (Rz 16, 17),
88/26b (Rz 13), 157/21t (Rz 39), RS0132552 und OLG Linz 11 Rs 82/26x (‚wohl‘, Revision nicht zugelassen); das Zitat aus
den Erläuterungen; die Trefferzahlen 4 und 5; die Tageszahlen der drei Fälle und Tag 425. Die Sätze haben keine leeren
Hypothesen. Vom Prüfblatt wiederholt: § 12 Abs 7, § 2 Abs 1 Z 5 und die Zeile ohne Frist, Strafe und Abgabe.

## Funde

Keine Funde der Klassen 1 und 2.

### Klasse 3

1. `AustrianLawLean/FamZeitbG/Anspruch.lean`, `bisTag_ist_das_vereinbarte_ende`: Der Docstring sagt, wer Tag 425 eingibt,
   bekommt `offen`. Das gilt nur mit der Wertung `offen` oder `nein`; mit `ueberhangGering := .ja` ist
   `pruefen 10 31` für `⟨10, 425, false, .ja, …⟩` gleich `ja`. Auch der Name behauptet mehr als der Satz: Er vergleicht
   zwei Eingaben und beweist nicht, was `bisTag` bedeutet. Vorschlag: die Bedingung nennen, als ausgewiesen kennzeichnen.
2. Ebd., Feld `Familienzeit.schaedlicheEinkuenfte` („In der Unterbrechung …“): Mit dem neu beschriebenen langen Überhang
   gibt, wer eine Arbeit oder Krankengeld erst nach dem Bezug bejaht, `true` ein und erhält `nein` (Gegenfall oben).
   10 ObS 10/19x (Punkt 1.3) spricht vom Unterbleiben „während des Bezugszeitraums“. Vorschlag: das Feld auf den Bezug
   beschränken oder den Überhang unter `## Nicht modelliert` als nicht entschieden nennen.
3. Ebd., Spannung ‚Die Erwerbstätigkeit „im Anschluss“ weiterführen‘: „Modell: folgt der Rechtsprechung: Der Anschluss
   ändert nichts“ ist zu weit. Nach derselben Stelle soll Beendigung oder eine andere Erwerbstätigkeit zum Verlust führen;
   das Modell folgt nur für die abgebildeten Verläufe. 88/26b (Rz 10) wiederholt die Deutung zur Beendigung am selben Tag
   wie 68/26m; die Spannung und `## Nicht modelliert` nennen dafür nur 10/19x.

### Klasse 4

4. Ebd., Beispiel nach `ueberhang_10ObS10_19x`: „im Anlassfall ab dem Tag 10 nach der Geburt gerechnet“. Im Anlassfall
   begannen Freistellung und Bezug am Tag der Geburt (12. 5. 2017), also Tag 0: `⟨0, 31, …⟩ 0 28`.
5. Ebd., `ueberhang_nein_wie_offen`: entfaltet nur die Definition (`pruefen` fragt allein nach `.ja`), ist nicht als
   ausgewiesen gekennzeichnet und steht als Schlüsselsatz in `-- Modultabelle:` und `## Befunde` (AGENTS.md 3.2).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Docstring nennt die offene Wertung und dass es ein Beispiel ist; der Satzname bleibt. |
| 2 | Feld `schaedlicheEinkuenfte` meint die Zeit des Bezugs; Einkünfte erst im Überhang stehen unter „Nicht modelliert“. |
| 3 | Spannung sagt: für die abgebildeten Verläufe. |
| 4 | Beispielkommentar berichtigt. |
| 5 | Satz als ausgewiesen gekennzeichnet, aus Befund und Modultabelle genommen. |
