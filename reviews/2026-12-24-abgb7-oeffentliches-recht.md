# Review: § 7 ABGB im öffentlichen Recht, Verjährung und natürliche Rechtsgrundsätze

Gegenstand: `ABGB/Auslegung.lean`, `Fragen/Auslegung.lean`, `BStMG/VignetteAuslegung.lean`. Zuerst eigene Antworten aus den gespeicherten
RIS-Seiten (Rechtssätze und Trefferlisten), dann Vergleich mit dem Code. RIS nicht abgefragt; `Fragen.Auslegung` und `BStMG.VignetteAuslegung`
mit `--wfail` gebaut (grün).

**Eigene Antworten vorweg.** Der VwGH lässt die Analogie im öffentlichen Recht zu, die Lücke gilt im Zweifel als beabsichtigt (2012/04/0145). Die
natürlichen Rechtsgrundsätze nennt ein allgemeiner Rechtssatz als Mittel der Lückenfüllung (2000/16/0599), gegen eine klare Befristung helfen sie
nicht (1647/63); eine Entscheidung, die einen öffentlich-rechtlichen Fall nach ihnen löst, liegt nicht vor. Verjährung: ohne Bestimmung kein
Rückgriff auf das ABGB (2011/08/0214, Ra 2017/10/0143); Bestimmungen vorhanden, aber keine für den Anspruch: keine Analogie (Ro 2020/12/0003);
anwendbare Bestimmung: ergänzender Rückgriff (Ra 2021/03/0309). Unerwartet: Der Wortlaut des Stammrechtssatzes (‚in Vorschriften des öffentlichen
Rechts‘) ließe den mittleren Fall auch anders lesen; ihn trägt eine Entscheidung.

**Ergebnis:** Ein Fund der Klasse 1 (Zählung zum Analogie-Satz). Die neuen Rechtssätze stimmen Wort für Wort mit den gespeicherten Seiten überein,
ebenso die neuen Zitate in »…«; Geschäftszahlen, Daten, ECLI, die Dokumentnummer zu 2011/08/0214 und die Zahlen 2, 2, 1, 1, 1 der neuen Einträge
stimmen. Die drei Ausgänge von `abgbRueckgriff`, auch `nurFuerAndereAnsprueche`, sind gedeckt und die Lesart ist ausgewiesen.

## Funde

1. **Klasse 1, der Analogie-Satz trägt mindestens 4 Entscheidungen, nicht 1 (`vwghAnalogieOeffentlich`, `geltung_paragraph7_schwelle`,
   `geltung_belegt`, `frage_abgb_im_oeffentlichen_recht`).** Der Wortlaut des Eintrags (Ro 2026/12/0001) steht vollständig als Stammrechtssatz in
   2012/04/0145 und als »GRS wie 2012/04/0145« in Ra 2019/11/0015, Ra 2020/11/0086 und Ro 2020/04/0032; alle vier Seiten sind gespeichert und laut
   Prüfblatt gelesen. Nach der Zählregel aus `Grundlagen/Rechtssatz.lean` ist `entscheidungen` also mindestens 4. Damit sind falsch: `belegt 3
   geltungParagraph7Oeffentlich = false` (als Aussage über den Lesestand), der Docstring »Die stärksten Rechtssätze zu § 7 sind die zur Verjährung mit
   je 2«, der Befund »VwGH-Satz zur Analogie (je eine Entscheidung)« und die Kopftexte in `VignetteAuslegung`. Der alte Wert 1 stammt von vorher; die
   Änderung baut neue Grenzaussagen darauf. Vorschlag: `entscheidungen := 4` mit den vier Geschäftszahlen im Docstring, Schwelle 4 ja, 5 nein, alle
   Texte nachziehen. `luecke_zweifel_oeffentlich_schwelle` (4 ja, 5 nein) bleibt mit 4 wahr, der Satz »Der Zweifelssatz zur Lücke trägt RS0008912 mit
   4« ist dann um den gleich starken VwGH-Satz zu ergänzen.
2. **Klasse 2, Angabe zur Suche stimmt nicht (`ABGB/Auslegung.lean`, Abschnitt zu § 7 beim VwGH).** »Suchworte „natürlichen Rechtsgrundsätze“ ohne
   Norm 7 Treffer, mit Norm „ABGB §7“ keine«: Mit Norm wurden laut den gespeicherten Trefferlisten »natürliche Rechtsgrundsätze« und »natürlichen
   Rechtsgrundsätzen« gesucht, nicht die genannte Form. Gerade die genannte Form steht in 2000/16/0599, der die Norm ABGB § 7 führt; der Satz
   liest sich, als gäbe es keinen solchen Treffer, und widerspricht dem zwei Zeilen davor zitierten Rechtssatz. Vorschlag: die drei Wortformen so
   angeben, wie sie gesucht wurden, und sagen, dass 2000/16/0599 über die Suche ohne Norm gefunden wurde.
3. **Klasse 2, veralteter Befund in `site/befunde.md`** (Eintrag »Die Auslegung ist im Modell eine Frage der Rangfolge der Methoden«): »für § 7 gibt
   es nur Erkenntnisse des VfGH von 1950 bis 1972 und einen Satz des VwGH zur Analogie (`geltung_paragraph7_schwelle`)«. Nach der Änderung (und
   Fund 1) falsch. Mit den Modulen nachziehen.
4. **Klasse 3, WI-3/49 sagt nichts über öffentliches Recht (Kopf von `Auslegung`, `frage_abgb_im_oeffentlichen_recht`; schon vor der Änderung).**
   Die Frage schreibt die Worte „auch für den Bereich des öffentlichen Rechtes geltende allgemeine Auslegungsregel“ B54/72 **und** WI-3/49 zu. Der
   Auszug im Modul (`vfghWI3_49`) enthält nur »nach der allgemeinen Auslegungsregel des § 7 ABGB«. Vorschlag: Wortlaut nur B54/72 zuschreiben.
5. **Klasse 3, 2000/16/0599 (`geltungParagraph7Oeffentlich`, `geltungGrundsaetzeOeffentlich`).** Der Rechtssatz ist allgemein gefasst, stützt sich
   auf privatrechtliche Literatur und sagt kein Wort zum öffentlichen Recht; dorthin gehört er nur nach Index und Verfahren. Er »wendet« § 7 auch
   nicht an, wie der Docstring der Liste sagt. Die Frage und der Befund (»nennt«) sind korrekt; in den Docstrings ergänzen: ‚allgemeiner Satz aus
   einem öffentlich-rechtlichen Verfahren‘.
6. **Klasse 3, Beispiel zu 1647/63 (`example` mit `stufenfolge`).** Die Zuordnung »Die Frist entscheidet schon nach den Worten (erste Stufe)« steht
   nicht im Rechtssatz, sie ist eine Lesart und nicht als solche bezeichnet; die Zeichenketten `"verfristet"` und `"nachsehen"` sind frei gewählt, das
   Beispiel prüft nur `stufe1_geht_vor`. Auch »Wiedereinsetzung trotz Versäumung« ist ungenau: Versäumt war nach dem Klammerzusatz die Frist für den
   Wiedereinsetzungsantrag. Vorschlag: ‚Lesart‘ dazuschreiben und die Frist benennen, oder das Beispiel streichen.
7. **Klasse 4, Form und Kopf.** (a) Suchworte und Normfeld stehen in „…“; nach dem Hausstil ist das dem Normwortlaut vorbehalten, hier ‚…‘.
   (b) Kopfzeile »Rechtsprechung (RIS) am 10. Dezember 2026 abgefragt«, Abschnitt `## Rechtsprechung` und die Zeile `-- Modultabelle:` nennen die
   neuen Abfragen und Rechtssätze nicht. (c) Die Bemerkung, dass `normen` nur die Suchnorm nennt, steht nur bei `vwghVerjaehrungErgaenzung`; sie gilt
   ebenso für `vwghVerjaehrungEpidemie` und `vwghKeineAnalogieAzhg`, soweit die gespeicherten Seiten kein Normfeld zeigen.

## Prüfblatt

Die Zahlen stimmen mit den gespeicherten Listen überein: 31 Treffer (14 Seiten gespeichert), 0 und 0 mit Norm, 7 ohne Norm (7 Seiten), 65 Treffer
zu »§§ 6 und 7 ABGB«, 7 beim VfGH. Nicht genannt ist die dritte Abfrage ohne Treffer (‚Lücke öffentlichen Rechtes‘ mit Norm). Von den 31 Treffern
sind 17 nicht gelesen; die Aussagen zur Verjährung und zu den natürlichen Rechtsgrundsätzen sind entsprechend Lesestand.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 (Klasse 1, Zählung der Analogie) | Stammrechtssatz 2012/04/0145 als `vwghAnalogieStamm` mit 4 Entscheidungen ergänzt; `geltung_paragraph7_schwelle`, `geltung_belegt`, die Frage und die Texte auf 4 ja, 5 nein. `vwghAnalogieOeffentlich` bleibt (eigener Rechtssatz zu Ro 2026/12/0001, Seite nicht gelesen, ob Folgesatz). |
| 2 (Suchangabe) | Berichtigt: die Formen ohne Treffer mit Norm sind genannt. |
| 3 (`site/befunde.md`) | Eintrag nachgezogen. |
| 4 (WI-3/49) | Die Worte nur noch B54/72 zugeschrieben (Frage und Dateikopf). |
| 5 (2000/16/0599) | Docstring von `geltungParagraph7Oeffentlich` sagt, dass der Satz selbst nicht vom öffentlichen Recht spricht. |
| 6 (Beispiel zu 1647/63) | Beispiel entfernt. |
| 7 (Form) | Suchworte in ‚…‘, Kopf, Modultabelle-Zeile und Hinweise zu `normen` nachgeführt. |
| Prüfblatt | Dritte Abfrage ohne Treffer: Suchworte ‚Lücke öffentlichen Rechtes‘ mit Norm ‚ABGB §7‘. Von 31 Treffern sind 17 nicht gelesen. |
