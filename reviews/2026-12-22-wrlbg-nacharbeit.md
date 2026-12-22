# Review: Wiener Leichen- und Bestattungsgesetz, Nacharbeit zum Review vom 17. 12. 2026

Gutachter: Claude. Geprüft: `AustrianLawLean/WrLBG/{Totenbeschau,Obduktion,Bestattung,Urne}.lean`, `AustrianLawLean/Fragen/Bestattung.lean`,
`AustrianLawLean/Faelle/Bestattung.lean` gegen den Wortlaut im Zwischenspeicher (§§ 1, 2, 10, 12, 13, 18, 19, 25, 25a, 27, 28, 30, 36).
Wochentage und Feiertage der Docstrings, Fragen und des Falls sind nachgerechnet und stimmen.

## Funde des früheren Reviews

* Behoben: 2.1 (zwei Felder, `lesartOffen`), 2.2, 3.1, 3.2 (`pflichtigeLeiterAllein`, `lesarten_abs4_weichen_ab`), 3.3,
  3.4 (§ 12 gelesen; Rest unten 3.3), 3.5 (Feiertage aus dem Datum), 3.6 (`lesarten_nur_am_samstag`), 3.9, 4.1, 4.3 bis 4.11.
* 3.7: behoben (Tagesauflösung, Abs 3 als Eingabe), in der neuen Fassung aber neuer Fehler (unten 2.1).
* 3.8: Satz 2 behoben (`stadtAnteil`), Satz 1 weiterhin weder modelliert noch als nicht modelliert genannt (unten 3.1).
* 4.2: nur teilweise (unten 4.1).

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine.

## Klasse 2: sachliche Widersprüche

**2.1 `Bestattung.lean`, `enterdigungsweg`, `enterdigungsweg_aufgelassen`.** Am Tag, an dem sechs Monate erreicht sind, gibt die Funktion für
aufgelassene Anlagen `some .anzeige`. Nach der eigenen Lesart hängt an diesem Tag an der Uhrzeit, ob der Tod „weniger als“ ein halbes Jahr
zurückliegt, und für „weniger als“ antwortet das Modell bei aufgelassenen Anlagen `none` (Verhältnis von Abs 1 „aus Grabstellen aller Art“ zu
Abs 3 nicht geregelt). Beispiel: Tod 13. 6. 2026 abends, Enterdigung 13. 12. 2026 früh. Dort muss ebenfalls `none` stehen; Docstring
(„auch an dem Tag selbst“), Satz und Befund („Ab dem halben Jahr“) sind nachzuziehen.

## Klasse 3: überzogene Behauptungen, fehlende Voraussetzungen

**3.1 `Bestattung.lean`, `magistratMussVeranlassen`; § 30 Abs 3 Satz 1.** „Der Magistrat hat die Feuerbestattung der Leichen nach Abs. 2 zu
veranlassen“, ohne Frist und ohne Rücksicht auf Angehörige. Die Funktion hat keinen Seucheneingang und gibt auch für eine Seuchenleiche vor
Fristablauf oder nach Veranlassung durch andere `false`. Weder der Kopf („Nicht modelliert“ nennt Abs 1, 4 bis 7) noch der Docstring sagt das.
Vorschlag: Eingabe `seuche` oder Docstring auf § 19 Abs 6 beschränken und Satz 1 nennen.

**3.2 `Urne.lean`, `verwendungZulaessig .beisetzung .privatbegraebnisstaette = true`; `Fragen/Bestattung.lean`, `frage_asche_verstreuen`.**
§ 25 Abs 4: „Jede Bestattung von Leichenasche in einer nach Abs. 1 bewilligten Privatbegräbnisstätte bedarf der Bewilligung des Magistrats.“
Diese Voraussetzung fehlt; die Frage liest sich, als genüge die bewilligte Stätte („solange dort keine … bewilligt ist“). Der Kopf führt sie nur
unter „Nicht modelliert“. Vorschlag: im Docstring und in der Antwort nennen (`true` heißt nur, § 30 Abs 5 steht nicht entgegen) oder Eingabe.

**3.3 `Obduktion.lean`, Docstring `zulaessig`, `protokollVollstaendig`.** Der Docstring sagt, die aus § 12 übernommenen Pflichten stünden in
`mitteilungen` und `protokollVollstaendig`. Die Pflicht aus § 12 Abs 8 Satz 2, das Protokoll „dem Magistrat zu übergeben“, steht in keiner
der beiden Funktionen und nicht unter „Nicht modelliert“ (ebenso § 12 Abs 5, der nur im Kopf als nicht modelliert steht).

## Klasse 4: kleinere Unschärfen

**4.1** `lebensgefaehrte_unterschied` (ausgewiesen) und `unterbrechen_gdw_mitteilung` (Entfaltung, nicht ausgewiesen) stehen als Schlüsselsätze in
der Modultabelle; `lebzeiten_genuegt`, `seuche_feuerpflicht`, `verfuegung_geht_vor`, `anzeigegruppe_erste` stehen weiter in den Befunden.

**4.2** `enterdigungsweg` mit `heute` vor `tod` liefert `bewilligung` bzw. `none` ohne Hinweis auf die unmögliche Eingabe.

**4.3** `unterbringungBis` kennt die Ausnahmen des § 10 Abs 1 Satz 3 nicht; Docstring sollte „ohne Ausnahme“ sagen.

**4.4** `Einordnung.lebendgeboren` unter 500 g mit nur einem Zeichen: Nach der wörtlichen Lesart ist belegt nur „weder Tot- noch Fehlgeburt“.

**4.5** Befund „Seuchenleichen: Wien trägt die Kosten ohne Abzug“: § 30 Abs 3 nennt nur Einäscherung und Bestattung der Asche.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 5

Außerhalb der Semantik: `python3 tools/module_erzeugen.py --pruefen` scheitert (Module fehlen in `AustrianLawLean.lean` und `site/module.md`),
und `stand/` hat keinen Eintrag zur Gesetzesnummer 20000276.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 2.1 | `enterdigungsweg`: bei aufgelassener Anlage am Tag der sechs Monate `none`; Satz, Docstring und Befund nachgezogen. |
| 3.1 | `magistratMussVeranlassen` hat die Eingabe `seuche` (§ 30 Abs 3 Satz 1), Satz `seuche_magistrat_sofort`. |
| 3.2 | § 25 Abs 4 im Docstring von `verwendungZulaessig` und in der Antwort von `frage_asche_verstreuen` genannt. |
| 3.3 | Docstring von `zulaessig` und „Nicht modelliert“ nennen die Übergabe des Protokolls (§ 12 Abs 8) als nicht modelliert. |
| 4.1 | `unterbrechen_gdw_mitteilung` als ausgewiesen gekennzeichnet; beide Sätze aus den Modultabellen genommen. Die Befunde führen ausgewiesene Sätze als Beleg der Regel weiter. |
| 4.2 | Liegt `heute` vor dem Todestag, ist das Ergebnis `none`. |
| 4.3 | Docstring von `unterbringungBis` nennt die fehlenden Ausnahmen. |
| 4.4 | Docstring von `Einordnung.lebendgeboren` sagt „weder Tot- noch Fehlgeburt“. |
| 4.5 | Befund auf Einäscherung und Bestattung der Asche beschränkt. |
| Außerhalb der Semantik | Module, Tabelle, Befund und `stand/` in der Integration. |
