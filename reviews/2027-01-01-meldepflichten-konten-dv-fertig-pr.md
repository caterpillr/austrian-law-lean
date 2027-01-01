# Zweites Review: Kontenregister-DV §§ 2 bis 4 (1. 1. 2027)

Reihenfolge: zuerst die sechs Fragen nur aus dem Verordnungstext beantwortet, dann Module, KontRegG §§ 1 bis 5, Fristrechnung, früheres Review.
Meine Antworten: 1 Nein (genau 25 %), 2 Nein, 3 Ja, 4 Ja, bis 27. 12. 2027, 5 Nein, 6 Ja. Alle stimmen mit dem Modell überein.
Nicht gebaut (Auftrag). Keine Funde der Klasse 1.

## Befunde

1. **Klasse 2**, `AustrianLawLean/KontRegDV/Auskunft.lean`, Abschnitt `## Befunde` und `Abfrager.keinTeilnehmer` (`eigeneAbfrage` gibt `nein`).
   Gesetz darüber, KontRegG § 4 Abs 4: „Betroffene Personen und Unternehmer haben das Recht auf Auskunft, welche sie betreffende Daten in das
   Kontenregister aufgenommen wurden. Die Abfrage kann über FinanzOnline erfolgen.“ Das Modell: „Wer nicht teilnimmt, hat diese Abfrage nicht
   …; ob ein anderer Weg nach dem KontRegG besteht, sagt die Verordnung nicht.“ Das Recht selbst besteht nach dem Gesetz für alle Betroffenen
   und wird nirgends genannt; ein Leser kann `nein` als „kein Auskunftsrecht“ lesen.
   Kleinste Korrektur: im Befund und am Konstruktor ergänzen, dass das Auskunftsrecht nach § 4 Abs 4 KontRegG allen Betroffenen zusteht
   und `nein` nur die Abfrage in FinanzOnline nach § 4 Abs 2 KontReg-DV meint (Zitat prüfen mit `tools/zitate.py`).

2. **Klasse 3**, `AustrianLawLean/KontRegDV/Datenuebermittlung.lean`, `Treugeber.nichtAngeordnet` (Altanderkonten).
   KontRegG § 2 Abs 1 Z 3 nimmt „Treugeber“ bei allen Konten in das Register auf, und § 3 Abs 3 Satz 2 KontReg-DV setzt voraus, dass bei
   Altkonten bekannt gegebene Treugeber zählen. Das Modell sagt nur „Satz 1 ordnet keine Übermittlung der Namen an“ (richtig, aber
   unvollständig). Kleinste Korrektur: ein Satz am Konstruktor, dass sich eine Pflicht aus dem KontRegG daraus nicht verneint.

3. **Klasse 3**, `Datenuebermittlung.lean`, Tag `p2/abs1/satz2` und „Nicht modelliert“. Text: Dienstleister, „den sie dem Bundesminister für
   Finanzen namhaft zu machen haben“. Begründung im Tag: „ohne Termin“; das trägt nicht, die Pflicht wäre mit Eingaben modellierbar wie
   `beendigungGemeldet`. Kein falsches Ergebnis. Korrektur: Begründung schärfen oder bei Berührung ergänzen.

## Ohne Befund geprüft

* § 3 Abs 2: „mehr als 25 %“ als `25 * nenner < 100 * zaehler`, Anderkonto erfasst, andere Konten `nichtGeregelt`, Annahme zum
  wirtschaftlichen Eigentümer genannt.
* § 3 Abs 3: „nach Inbetriebnahme“ (Tag selbst `offen`), die Ausnahmen des Satzes 3 vollständig.
* § 3 Abs 6 Z 3/4: 25., Samstag, Sonntag, Feiertag, Karfreitag; 24. 12. nicht als frei geführt (er steht vor dem 25. ohnehin nicht im Weg);
  Beginn Oktober 2016 als Modellgrenze ausgewiesen; Korrektur-Lesart gekennzeichnet und gezeigt.
* § 2 Abs 1 Satz 3/4: drei Stellen, „unverzüglich“ als Wertung, Lesart zu „davon“ genannt.
* § 4: Beginn 5. 10. 2016 nur für die Abfrage, nicht für die Information; Abs 3 Empfänger, Vollmacht, Technik wie im Text.
* Fassungsangaben zu § 3 (Vorfassung weicht nur in Abs 1 Z 2 ab) und Beginn 27. 4. 2016 gegen den Zwischenspeicher bestätigt.
* Sätze: Hypothesen erfüllbar (Beispiele), Aussagen decken sich mit den Docstrings; Entfaltungssätze sind ausgewiesen bzw. unschädlich.
* Die Korrekturen des früheren Reviews (Befunde 1 bis 4 und 6) sind im Code umgesetzt; Befund 1 oben folgt aus dessen Befund 2.

## Erledigung

1. Behoben: Befund und Konstruktor nennen das Auskunftsrecht nach § 4 Abs 4 KontRegG.
2. Behoben im Docstring von `nichtAngeordnet`.
3. Begründung geschärft.
