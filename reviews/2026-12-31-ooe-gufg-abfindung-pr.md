# Review: Oö. Abfindung von Versehrtenrenten (Verordnung 10000096, § 29 Oö. GUFG)

Geprüft: `OoGemUnfallVO/Abfindung.lean`, `OoGemUnfallVO/Voraussetzungen.lean`, `Fragen/OoGemUnfallVO.lean` gegen
`LOO12001071` bis `LOO12001073`, `LOO12000984`, `LOO40004726`, `LOO40009783` und die Gesamtfassung 10000089.
Nicht gebaut (`decide`-Beispiele nicht nachgerechnet). Keine Rechtsauskunft.

## Ergebnis

Klasse 1 (falsches Ergebnis): **kein Fund**. Alle Tabellenzahlen (10 Zeilen, 6 Spalten, vier Zahlen „unter 25“),
14 × Monatsbetrag, Alters- und Zeitklassen, Schwellen 25 % (inklusive), „mehr als 10 v.H.“ gegen „mindestens 10%“,
Stichtage 3. 2. 1972, 30. 9./1. 10. 2009 und die Listen der unberührten Ansprüche stimmen mit dem Text. Die Antworten
in `Fragen` passen zu den Sätzen. Klasse 3 (Fehlendes): kein Fund.

## Klasse 2 (irreführend, zu stark)

**2.1 Entfaltende Sätze als Schlüsselsatz.** `massstab_wechsel` (Voraussetzungen) und `abfindungCent_seit_2009`
(Abfindung) sind im Docstring selbst als „Ausgewiesen (entfaltet die Definition)“ bezeichnet, stehen aber in der
Zeile `-- Modultabelle:` und unter `## Befunde` als Beleg. AGENTS.md (Namen, Überschriften und Befunde) schließt das aus.
`massstab_wechsel` belegt insbesondere nicht, dass die Ermächtigung entfallen ist und die Abs 1 und 2 heute die
Neufestsetzung regeln; das zeigt nur der Gesetzestext.
Vorschlag: beide Sätze aus Modultabelle und Befund-Klammern nehmen; den Befund mit den Fundstellen
(`LOO40004726`, `LOO40009783`) belegen.

**2.2 Befund zu 10 Prozentpunkten ohne seine Annahmen.** `Voraussetzungen.lean`, `## Befunde`, zweiter Punkt
(`genau_zehn_punkte`): „war nach den früheren Fassungen nicht wesentlich …, nach der geltenden ist er es“. Das gilt
nur unter der im Kopf ausgewiesenen Lesart „Prozentpunkte, nicht Prozent der bisherigen Minderung“ (Text neu:
„um mindestens 10%“, alt: „um mehr als 10 v.H.“) und nur bei einer Dauer von mehr als drei Monaten.
Vorschlag: „Ein Zuwachs von genau 10 Prozentpunkten (Lesart) durch mehr als drei Monate …“.

## Klasse 4 (kosmetisch, klein)

- `zeitklasse`, `altersklasse`: keine Grenzbeispiele. Ergänzen: Unfall 1. 1. 2005, Stichtag 1. 1. 2007 → `bis2`,
  2. 1. 2007 → `bis4` (ebenso 10 Jahre → `bis10`/`mehr10`); Alter 24/25 und 64/65.
- Docstring `faktorZehntel`: Satz verstümmelt („… nichts nennt der Stichtag vor dem Unfall …“); Komma bzw. „oder“ fehlt.
- `Voraussetzungen.lean`, `## Modell`: „Sie lauten in allen drei Fassungen gleich“ – inhaltlich ja, aber den Antrag
  nach Abs 4 stellt heute „die bzw. der Anspruchsberechtigte“, früher der Beamte bzw. Bedienstete (Funktionär).
- `abfindungCent`: Bei teilweiser Abfindung (früher Abs 2, „ganz oder teilweise“) ist `monatsbetragCent` der
  Monatsbetrag des abgefundenen Rententeils; im Docstring nennen.
- `## Rechtsprechung` (Voraussetzungen): Die RIS-Abkürzung ist `GdUFG OÖ 1969`; die Abfrage `GdUFG OÖ 1969 §29`
  (Vwgh) ergibt ebenfalls 0 Treffer. So angeben. Für Vertragsbedienstete und Funktionäre entscheiden nach § 49 Abs 4
  die Gerichte; dass auch Justiz ohne Treffer ist, dazuschreiben (nach der Abfrage zum ganzen Gesetz).
- `Abfindbarkeit`: statt nur des eigenen Satzes `abfindbar_monoton` die Schnittstelle `Monoton` aus
  `Grundlagen.WertungSchnittstelle` anbieten (AGENTS.md, Offen-Ausgänge).

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | Die beiden ausgewiesenen Sätze stehen nicht mehr in Modultabelle und Befunden; Befund mit Dokumentnummern belegt. |
| 2 | Befund nennt Lesart und Dauer. |
| Klasse 4 | Nicht geändert: Beispiele und Formulierungen ohne Einfluss auf ein Ergebnis. |
