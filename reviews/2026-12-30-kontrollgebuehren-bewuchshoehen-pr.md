# Semantische Prüfung (PR-Review): Kontrollgebühren (LMSVG-KoGeV) und Bewuchshöhen (§ 4 Abs 1a ForstG), 30. 12. 2026

## Umfang und Vorgehen

`AustrianLawLean/LMSVG/Kontrollgebuehren.lean`, `AustrianLawLean/ForstG/Bewuchshoehe.lean`, `AustrianLawLean/Fragen/Kontrollgebuehren.lean`. Gegen die zwischengespeicherten RIS-Texte (KoGeV §§ 1 bis 5 samt
früheren Fassungen und § 7; Bewuchshöhen-Verordnung beide Fassungen; ForstG § 4) nachgerechnet, ohne RIS-Abfragen und ohne Lean-Bau. Danach das Review `2026-12-30-kontrollgebuehren-bewuchshoehen.md` verglichen:
Seine Funde sind eingearbeitet.

## Ergebnis

**Keine Funde der Klasse 1.** Nachgerechnet und richtig: Viertelstunden (5/6/20/21 Minuten = 0/1/1/2), Zuschläge 50 % und 100 % (nur auf Zeitgebühr und Trichinen-Personalaufwand), alle Ausgangsbeträge der §§ 2 bis 4,
Absage 48,35 Euro, die Beispielrechnungen, die Stichtage 1. 7. 2010, 1. 7. 2017, 26. 10. 2022, 25. 1. 2003 und 3. 3. 2026, die Höhentabelle beider Fassungen. Die valorisierten Beträge sind in allen
Gebührenfunktionen Eingabe.

## Klasse 2 (fehlende Bedingung, überzogene Behauptung)

**1. `zuschlag_samstag_nacht`: Der Docstring nennt neun Beträge, der Satz beweist sieben.** Er nennt „Nacht und Sonntag 33,00“, „weiterer 10,50, 15,75 und 21,00“ und „Hygiene § 31: 13,50, 20,25, 27,00“.
Bewiesen sind weder Erstuntersucher am Sonntag noch weiterer Untersucher werktags tagsüber noch Hygiene werktags tagsüber.
Behebung: drei Konjunkte ergänzen (`.erstuntersucher … .sonnOderFeiertag 1 = some 3300`, `(.weiterer false) … .werktagTag 1 = some 1050`, `.hygiene31 … .werktagTag 1 = some 1350`). Der Satz `frage_samstagszuschlag`
verwendet `.1` und `.2.1` und bleibt gültig, wenn die neuen Konjunkte am Ende stehen.

**2. `birke_und_zirbe`: „bei 49 % Überschirmung nichts davon“ ist nur für die Zirbe bewiesen.**
Behebung: Docstring „bei 49 % Überschirmung auch die Zirbe nicht“.

**3. `goetterbaum_stichtag`: „vor dem 25. Jänner 2003 rechnet es für keine Art“ ist nur für die Birke am 24. 1. 2003 bewiesen.**
Behebung: eigenen Satz `∀ art d, Datum.lt d ⟨2003, 1, 25⟩ = true → bewuchshoeheCm art d = none` (`simp [bewuchshoeheCm, h]`) oder Docstring auf die Birke einschränken.

**4. Mindestzeit der Fleischuntersuchung fehlt.** `erfassteMinuten`, Annahme 8, „Nicht modelliert“. § 5 Abs 2: „Sie darf den gemäß Anhang I der FlUVO vom Landeshauptmann je nach Tierart festgelegten Zeitaufwand für den
jeweiligen Schlachthof nicht unterschreiten.“ Das ist eine Verrechnungsregel. „Beginn und Ende der Untersuchungen“ nennt sie nicht, und wer die tatsächlichen Minuten eingibt, erhält eine zu niedrige Gebühr.
Behebung: in Annahme 8 ergänzen: „die Minuten sind mindestens der Zeitaufwand nach Anhang I der FlUVO (§ 5 Abs 2); das Modell prüft das nicht“. Ebenso im Docstring von `erfassteMinuten`.

## Klasse 3 und 4 (kleiner)

5. `frage_schlachtung_abgesagt` und `frage_samstagszuschlag` rechnen für den 30. 12. 2026 mit `verordnungssaetze`, also nicht mit den valorisierten Beträgen. Die Antworttexte nennen keinen Betrag, aber auch den Vorbehalt
   nicht. Behebung: in beiden Docstrings ein Satz „Gerechnet ist mit den Ausgangsbeträgen der Verordnung; vorgeschrieben werden angepasste Beträge.“
6. `rueckstand_beispiele`, `trichinen_beispiele`, `probe_beispiele`, `paragraph4_beispiele`: Die Docstrings nennen Eurobeträge zu heutigen Jahren ohne „Ausgangsbeträge“. Behebung: das Wort ergänzen.
7. `frage_schlachtung_abgesagt`: „zehn Minuten Rüstzeit je Untersuchungsplatz als angefangene Viertelstunde“ klingt nach einer Viertelstunde je Platz; `viertelstunden (erfassteMinuten 0 0 2)` ergibt für ein Organ eine.
   Behebung: „bei einem Untersuchungsplatz zehn Minuten Rüstzeit, verrechnet als angefangene Viertelstunde“.
8. Kopf der Kontrollgebühren: Zur Valorisierung nennen die §§ 2 bis 4 „§ 61 Abs. 4 und § 64 Abs. 6 LMSVG“, der Kopf nur § 64 Abs 6. Behebung: § 61 Abs 4 mitnennen.
9. `hygiene31Erfasst` rechnet ab 1. 7. 2010 mit dem heutigen Wortlaut; § 1 wurde mit BGBl. II Nr. 394/2022 geändert (§ 7 Abs 4), und die frühere Fassung von § 1 steht nicht unter den gelesenen. Behebung: als nicht verglichen
   ausweisen.

## Erledigung

| Nr. | Behandlung |
|---|---|
| 1 | Behoben: die drei fehlenden Beträge stehen als Konjunkte am Ende. |
| 2 | Behoben (Docstring eingeschränkt). |
| 3 | Behoben: neuer allgemeiner Satz `vor_verordnung_keine_hoehe`. |
| 4 | Behoben: als nicht geprüft in Annahme 8 und im Docstring von `erfassteMinuten`. |
| 5 | Behoben in beiden Antworten. |
| 6 | Behoben. |
| 7 | Behoben. |
| 8 | Behoben. |
| 9 | Behoben (im Docstring von `hygiene31Erfasst` ausgewiesen). |
