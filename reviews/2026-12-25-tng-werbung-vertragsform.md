# Review: TNG 2011, Werbung, Vertragsform, Sprache, Drittstaatsrecht (§§ 3 bis 7, 17, 18 Abs 1)

Gegenstand: `TNG/Werbung.lean`, `TNG/Vertrag.lean`, `TNG/Drittstaat.lean`, die neuen Fragen in `Fragen/Teilzeitnutzung.lean` und die
Änderung im Kopf von `TNG/Begriffe.lean`. Zuerst eigene Antworten aus §§ 3 bis 7 und 17 bis 19 TNG 2011 (ohne den Code), dann Vergleich.
Gebaut: `Fragen/Teilzeitnutzung.lean` samt den neuen Modulen (`--wfail`, ohne Fehler), dazu `tools/zitate.py` (ohne Fund) und
`tools/stellen.py` (Fund 5). Nicht die ganze Bibliothek und nicht das ganze Gate.

## Eigene Antworten (vor dem Vergleich)

* Geldanlage im März 2027: nach § 3 Abs 2 verboten. § 18 Abs 1 Z 2 nennt ‚bewirbt oder verkauft‘, nicht ‚angeboten‘.
* Tauschsystemvertrag: von § 3 Abs 2 nicht genannt.
* Einladung ohne Hinweis auf den Verkauf: Verstoß gegen § 4 Abs 1, wenn dort persönlich angeboten werden soll.
* Italienerin mit Wohnsitz in Österreich: Italienisch wählbar (§ 7 Abs 1).
* Ferienwohnung in Italien, Vertrag nur deutsch: zusätzlich beglaubigte Übersetzung ins Italienische (§ 7 Abs 2), nicht ins Deutsche.
* Nur der Unternehmer hat unterschrieben (Juli 2027): nicht wirksam (§ 6 Abs 1).
* Gesonderte Unterschrift fehlt: § 18 Abs 1 Z 5 erfasst sie nicht sicher, Z 4 offen.
* Änderung ohne Hinweis im Vertrag, trotz Zustimmung: unwirksam (§ 6 Abs 2).
* Drittstaatsrecht, Wohnung im Drittstaat: keine Rechte aus § 17 (Z 2 gilt nicht für Verträge unmittelbar über eine unbewegliche Sache).
* Grenztage: Vertrag am 22. 2. 2011 nicht, am 23. 2. 2011 erfasst (§ 19). Am 30. 6. und 1. 7. 2016 gilt für die Unterschrift dasselbe
  Erfordernis; `NOR40126619` nennt nur die Signatur nach dem SigG.

**Ergebnis:** Die Antworten aller neuen Fragen und die Grenztage stimmen mit dem Code überein. Ein Fund der Klasse 1, keiner der Klasse 2,
fünf der Klasse 3, drei der Klasse 4.

## Funde

1. **Klasse 1, Formblatt ohne die vorgeschriebenen Informationen (`tatbestandZ3`, `Formblatt`, `formblattGenuegt`).** § 18 Abs 1 Z 3 erfasst
   das Unterlassen, ‚ein Formblatt mit den darin vorgeschriebenen Informationen‘ auszuhändigen; § 5 Abs 1 verlangt, dass sie darin erteilt
   werden. Keine der beiden Funktionen hat dafür eine Eingabe. Fall: Formblatt nach Anhang I, rechtzeitig, kostenfrei, in der gewählten
   Sprache, aber nicht ausgefüllt: `tatbestandZ3 true true .nein true true = .nein` und `formblattGenuegt .teilzeitnutzung musterFormblatt =
   .ja`. Ebenso fehlen `tatbestandZ3` der Datenträger und die Verständlichkeit, die `formblattGenuegt` prüft: Ein mit `traeger := .nein`
   ungenügendes Formblatt erfüllt den Tatbestand nach `tatbestandZ3` nicht. Vorschlag: Feld `vollstaendig : Wertung` in `Formblatt`;
   `tatbestandZ3` um Vollständigkeit und Datenträger ergänzen (fehlt eines fest, `ja`), die Verständlichkeit mindestens als `offen` führen.
2. **Klasse 3, Sprache in § 18 Abs 1 Z 4 fehlt (`Mangel`, `strafziffer`).** Z 4 nennt auch das Vertragsdokument ‚in der gemäß § 7 Abs. 1 vom
   Verbraucher gewählten Sprache‘ und das Zurverfügungstellen selbst. `Mangel` kennt weder die falsche Sprache noch das fehlende Dokument: Ein
   nur deutsches Dokument bei Wahl von Italienisch hat `maengel = []`, und `spracheGewahrt` führt zu keiner Ziffer. Der Tag
   `@key 20007145/p18/abs1/z4` deckt nur die erste Hälfte. Vorschlag: `tatbestandZ4` (ausgehändigt, Mängel, Sprache) wie `tatbestandZ3`.
3. **Klasse 3, Felder ohne Wirkung (`Dokument.dauerhaft`, `Dokument.ausfertigung`).** Weder `maengel` noch eine andere Funktion liest sie:
   `maengel { musterDokument with dauerhaft := .nein, ausfertigung := .nein } = []`, obwohl § 6 Abs 1 Satz 2 und Abs 6 verletzt sind.
   `ausfertigungErhalten` hat eigene Parameter. Vorschlag: die Felder auswerten oder streichen.
4. **Klasse 3, Tags ohne Abbildung (`strafbarAbs1`, `uebersetzungNach7`).** `@key .../p18/abs1/z1` steht an `strafbarAbs1`, das nur die
   Subsidiaritätsklausel abbildet; für Z 1 gibt es keinen Tatbestand (keine Funktion verbindet `werbeMaengel`, `einladungsPflicht` und
   `informationsPflicht` mit Z 1). `@key .../p18/abs1/z6` steht an `uebersetzungNach7`, das nur die Pflicht des § 7 Abs 2 bestimmt, nicht ihr
   Unterlassen. Vorschlag: kleine Funktionen `tatbestandZ1` und `tatbestandZ6` oder die Tags auf das Abgebildete beschränken; die
   Modultabelle von `TNG/Werbung.lean` entsprechend.
5. **Klasse 3, § 18 Abs 2 ohne Zuordnung (Gate).** `tools/stellen.py` meldet für `TNG/Vertrag.lean` und `TNG/Werbung.lean` den Fehler ‚§ 18
   Abs 2 (20007145/p18/abs2) ohne Zuordnung‘, dazu Warnungen zu Einleitungssatz und Schlussteil. Vorschlag: `@nicht-modelliert` mit Grund oder
   `@key` an der Stelle in `TNG/Zahlung.lean`, die die Höchstbeträge führt.
6. **Klasse 3, Geltungsbeginn zu weit behauptet (Köpfe).** `TNG/Werbung.lean`: ‚Jede Funktion nimmt den Tag‘; `tatbestandZ2` und
   `strafbarAbs1` nehmen keinen. `TNG/Vertrag.lean`: ‚Die Funktionen zum Vertrag nehmen den Tag des Abschlusses und sagen für frühere Verträge
   nichts‘; das tut nur `unterschriftenFormGewahrt`. `aenderungWirksam`, `maengel`, `formblattGenuegt`, `uebersetzungNach7` und `tatbestandZ3`
   antworten auch für einen Vertrag von 2009. Vorschlag: die Sätze einschränken (nur ab dem 23. 2. 2011 anzuwenden) oder den Tag ergänzen.
7. **Klasse 4, § 4 ohne die Veranstaltung im Parameter (`einladungsPflicht`, `informationsPflicht`, `Pflichtstand.keinePflicht`).**
   `persoenlichAngebotenSoll` sagt nicht, dass auf einer Werbe- oder Verkaufsveranstaltung angeboten werden soll; ein persönliches Angebot beim
   Hausbesuch ergäbe nach dem Namen und dem Docstring eine Pflicht. Vorschlag: im Docstring und Namen die Veranstaltung nennen.
8. **Klasse 4, Befunde und Satznamen.** ‚Eine Änderung braucht immer Hinweis im Vertrag und gesonderte Mitteilung‘ nennt nur
   `aenderung_ohne_hinweis` (die zweite Hälfte ist `aenderung_ohne_mitteilung`). Zur Reihenfolge der Anhänge steht
   `formblatt_anhang_injektiv`, das nur die Verschiedenheit beweist. `schutz_waechst_mit_objekten` spricht über `objektInUnion`, nicht über
   `schutz`.
9. **Klasse 4, Definitionsentfaltungen nicht ausgewiesen.** `ohne_eu_bezug_keine_wahl` und `angaben_aendern_form_nicht` sind `rfl`, stehen
   unter ‚Befunde‘ (der erste auch in der Modultabelle) und sind im Docstring nicht als ausgewiesen gekennzeichnet (AGENTS.md,
   Kernlogik-Regeln).

## Nachgelesen

* `NOR40126619` (§ 6 bis 30. 6. 2016), § 1, § 16, § 20, § 21 und der Kopf (§ 0) im RIS; Art 3, 5 und 12 der Richtlinie 2008/122/EG.
  §§ 0, 20 und 21 haben, wie angenommen, keine Folge für die neuen Module.
* Judikaturabfragen wiederholt (Justiz): ‚TNG 2011‘ ohne Treffer, ‚TNG‘ mit RS0115410 und RS0111258, wie in den Köpfen angegeben.
* Offen vor dem Einreichen, kein Fund am Modell: Einträge in `stand/` (`tools/integrieren.py --eintraege`) und
  `tools/module_erzeugen.py`; die neuen Module fehlen noch in `AustrianLawLean.lean`.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Vollständigkeit des Formblatts) | `Formblatt.vollstaendig` ergänzt; `formblattGenuegt` und `tatbestandZ3` werten Vollständigkeit und Datenträger aus, Undeutlichkeit und Entgelt bleiben bei Z 3 offen |
| 2 (Z 4 nur halb) | `tatbestandZ4` ergänzt (Dokument nicht ausgehändigt, falsche Sprache, fehlende Inhalte) |
| 3 (ungelesene Felder) | `Dokument.dauerhaft` und `Dokument.ausfertigung` gehen in `tatbestandZ4` ein |
| 4 (Schlüssel Z 1 und Z 6) | `tatbestandZ1` und `tatbestandZ6` ergänzt, Schlüssel dorthin verlegt |
| 5 (§ 18 Abs 2) | als nicht modelliert mit Verweis auf `TNG/Zahlung.lean` eingetragen |
| 6 (Stichtag) | die Prüfungen nehmen nun den Tag (`none`/`vorGeltung` davor); die Köpfe nennen die Zuordnungen ohne Tag |
| 7 (Veranstaltung) | Parameter `aufVeranstaltungAnzubieten`, im Docstring erklärt |
| 8 (Namen und Befunde) | `formblatt_anhang_reihenfolge` ergänzt, `aenderung_ohne_mitteilung` im Befund genannt, `objektInUnion_waechst` umbenannt |
| 9 (entfaltende Sätze) | als ausgewiesen gekennzeichnet und aus Befunden und Modultabelle genommen |
