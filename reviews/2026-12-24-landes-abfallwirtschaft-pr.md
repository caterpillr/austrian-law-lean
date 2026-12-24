# Gegenprüfung: Landes-Abfallwirtschaft (Oö, Steiermark, Tirol)

24. 12. 2026. Geprüft: `AustrianLawLean/{OoeAWG,StmkAWG,TirAWG}/`, `Fragen/LandesAbfall.lean`, die Einträge in `site/` und `stand/`, gegen den Gesetzestext aller drei Gesetze (RIS, Fassung vom 23. 12. 2026). Nicht gebaut, nichts neu abgefragt. Die Ergebnisse unten sind aus den Definitionen abgelesen, nicht ausgeführt.

## Blinde Antworten (vor dem Blick in den Code)

1. Biotonne alle drei Wochen ohne Verlangsamung: nicht erlaubt (höchstens zwei Wochen, § 5 Abs 3; außerhalb des dicht besiedelten Gebiets sinngemäß, Abs 4).
2. Anzeige vom 3. 3. 2026, Beginn am 18. 3.: ja, Fristende 17. 3. Vorbehalte: ein am 17. 3. versandter, noch nicht zugegangener Untersagungsbescheid wahrt die Frist (§ 23 Abs 4); Geltungsbereich (§ 3).
3. 20 000 Euro wegen fehlenden Abfallkonzepts: nicht gedeckt (höchstens 18 000, § 25 Abs 3a).
4. Steiermark, 40 000 Euro: unzulässig (höchstens 30 000).
5. Gerichtlich strafbar: keine Verwaltungsübertretung (§ 18 Abs 1).
6. Tirol, Einlangen 3. 3., Abänderung 29. 4.: nach § 3 Abs 3 zu spät (Ende 28. 4.), außer bei Parteiengehör; § 68 AVG bleibt; gilt für Bescheide nach Abs 2.
7. Versuch strafbar (§ 20 Abs 3), Rahmen bis 36 000 Euro.

Zahlen und Grenztage (14/28/42 Tage; 3 500, 8 500, 18 000, 36 000; 30 000; 3 600) stimmen mit dem Modell überein. Die Zitate der sechs Module stehen wörtlich im Text.

## Klasse 1: falsches Ergebnis

### 1.1 Beginn auch nach Erlöschen der Anzeige erlaubt
`OoeAWG/Anzeige.lean`, `beginnDarf`. § 23 Abs 3: „Die Wirksamkeit der Anzeige erlischt fünf Jahre nach Ablauf der vierzehntägigen Frist.“ `beginnDarf ⟨2026,3,3⟩ ⟨2040,1,1⟩ false false false` ergibt `.ja`, ebenso mit `mitgeteilt = true`.
**Fix:** Ohne Auflagenbescheid und bei `heute` nach `wirksamkeitEnde einlangen` `.nein` liefern (bei freiem Tag am 14. Tag im Zwischenraum `.offen`). Grenzsatz für den 17. und 18. 3. 2031.

### 1.2 Heutige 14-Tage-Frist auf alte Anzeigen; § 28 Abs 7 falsch wiedergegeben
`OoeAWG/Anzeige.lean`, `beginnDarf`, `wirksamkeitEnde`, `untersagungRechtzeitig`, Abschnitt „Geltungsbeginn“. Der Kopf sagt, § 28 sei „für § 23 ohne Wirkung“. § 28 Abs 7 sagt: „Bewilligungen gemäß § 33 Oö. AWG 1997 gelten als Kenntnisnahmen gemäß § 23 Abs. 3 […] wobei die vierwöchige Frist gemäß § 23 Abs. 3 mit Inkrafttreten dieses Landesgesetzes zu laufen beginnt.“ Die Frist war also ursprünglich vier Wochen. `beginnDarf ⟨2015,3,3⟩ ⟨2015,3,18⟩ false false false` ergibt trotzdem `.ja`.
**Fix:** Die nach außen verwendeten Funktionen an `fassungGilt einlangen` binden (davor `none`), Fragen und Sätze nachziehen. Den Satz zu § 28 ersetzen: Abs 7 betrifft § 23 (alte Bewilligungen und offene Anträge), nicht modelliert.

## Klasse 2: Widerspruch zum Text oder entschiedene offene Lesart

### 2.1 Beginn innerhalb der Frist ist „offen“ statt „nein“
`OoeAWG/Anzeige.lean`, `beginnDarf` samt Docstring, `beginn_vor_und_nach_frist`. § 23 Abs 6 erlaubt den Beginn, wenn sich die Behörde „innerhalb der im Abs. 3 genannten Frist“ nicht äußert, „Gleiches gilt“ bei schriftlicher Mitteilung vor Fristende. Ohne Mitteilung gibt es vor Ablauf keine Erlaubnis. Das Modell gibt am 10. 3. (sogar vor dem Einlangen) `.offen`.
**Fix:** Zuordnung `.ja => .nein`, `.nein => .ja`, `.offen => .offen`; Satz und Docstring anpassen.

### 2.2 Tirol: Versand am letzten Tag gilt als rechtzeitig
`TirAWG/Feststellung.lean`, `abaenderungRechtzeitig`, Annahme (5). § 3 Abs 3: „innerhalb von acht Wochen nach Einlangen abgeändert oder aufgehoben werden“. Eine Versandregel steht dort nicht. Die Annahme übernimmt sie aus Oö § 23 Abs 4 (anderes Land, ausdrückliche Sonderregel für die Untersagung). Versand am 28. 4. mit Zustellung am 30. 4. ergibt `.ja`. Ob die Abänderung erst mit Zustellung erlassen ist, ist mindestens eine offene Lesart.
**Fix:** Zusätzliche Eingabe `zustellung`: `.ja`, wenn die Zustellung rechtzeitig ist; `.offen`, wenn nur der Versand rechtzeitig ist; sonst `.nein`. Annahme (5) neu fassen.

## Klasse 3: überzogen oder unvollständig

### 3.1 Geltungsbereich weder modelliert noch genannt
Alle sechs Module. Oö § 3 Abs 2: „Dieses Landesgesetz gilt nicht für Abfälle, - die gefährliche Abfälle […] sind, - auf die sonstige Vorschriften des AWG 2002 anzuwenden sind oder - die gemäß § 3 AWG 2002 […] ausgeschlossen sind.“ Stmk § 3: „gilt nicht für gefährliche Abfälle. Es ist nicht anzuwenden, soweit bundesgesetzliche Bestimmungen entgegenstehen.“ Tirol § 1 Abs 1: „mit Ausnahme der gefährlichen Abfälle“. Für solche Abfälle sind Anzeigepflicht, Abstände und Strafrahmen nicht einschlägig.
**Fix:** In jedem „Nicht modelliert“ nennen (oder als Eingabe führen).

### 3.2 Tirol: § 3 Abs 3 betrifft nur Bescheide nach Abs 2
`TirAWG/Feststellung.lean`, Kopf und Docstrings. Satz 1: „Die Behörde hat den Bescheid nach Abs. 2 […] an die Landesregierung zu übermitteln.“ Das Modell spricht allgemein vom Feststellungsbescheid; ein Bescheid nach Abs 1 (Abfallart) wird so mit beurteilt.
**Fix:** „Feststellungsbescheid nach § 3 Abs 2“ in Kopf, Docstring und Frage; Abs 1 ausdrücklich ausnehmen.

### 3.3 Frage Tirol: „Nein“ ohne Vorbehalte
`Fragen/LandesAbfall.lean`, `frage_tirol_feststellung`. Der Text beginnt „Unbeschadet des § 68 […] AVG“; bewiesen ist nur, dass die Frist des § 3 Abs 3 ohne Parteiengehör abgelaufen ist.
**Fix:** „Nicht mehr nach § 3 Abs 3, wenn kein Parteiengehör die Frist verlängert hat; § 68 AVG bleibt unberührt.“

### 3.4 Frage Versuch: Strafbarkeit wird nicht bewiesen
`frage_tirol_versuch`, `versuchHoechstbetrag`. Die Antwort „Ja“ zur Strafbarkeit hat keinen Lean-Gehalt; der Satz entfaltet nur die Definition des Rahmens.
**Fix:** Im Docstring ausweisen („Strafbarkeit folgt aus dem Zitat § 20 Abs 3, der Satz zeigt nur den im Modell angesetzten Betrag“).

### 3.5 Befund in `site/befunde.md` sagt nichts und stimmt nicht
„Fristen, Stichtage und Strafrahmen …“: Abholabstände gibt es nur für Oö, eine Behördenfrist für die Steiermark nicht, und „vor der jeweiligen Fassung sagt das Modell nichts“ gilt nicht für `beginnDarf`, `wirksamkeitEnde`, `untersagungRechtzeitig`, `abaenderungRechtzeitig`, `imRahmen`, `versuchHoechstbetrag`.
**Fix:** Eintrag streichen oder durch einen belegten Befund ersetzen, etwa: Oö verlängert den Hausabfall-Abstand auch bei Eigenkompostierung auf sechs Wochen (§ 5 Abs 2), den für haushaltsähnliche Gewerbeabfälle nur bei Biotonnenabholung (Abs 5; dann mit „nicht modelliert“).

### 3.6 Konstantenvergleiche als Befund
`TirAWG.Strafen.hoechstbetrag_verhaeltnis` („zehnmal so hoch“) und `OoeAWG.Strafen.hoechstbetrag_ordnung` vergleichen nur eingetragene Zahlen.
**Fix:** Aus den Befunden nehmen oder als „ausgewiesen“ kennzeichnen.

## Klasse 4: Text

* `OoeAWG/Anzeige.lean`, „Geltungsbeginn“: Die Anmerkung LGBl. Nr. 86/2021 steht bei Abs 3 und 4, im gelesenen Text nicht bei Abs 5. **Fix:** „Abs 3 und 4“.
* Ebenda, „Nicht modelliert“: „außer dem Satz, dass die Wirksamkeit nach fünf Jahren erlischt; die Wirksamkeit nach Abs 5 Satz 2 […] ist nicht modelliert“ widerspricht sich. **Fix:** Klammer ersetzen durch „die Wirksamkeit des Bescheids nach Abs 5 (ab Rechtskraft)“.
* `OoeAWG/Strafen.lean`, „Nicht modelliert“: „siehe die Hinweise im Gesetz über Verwaltungsübertretungen“ ist unverständlich. **Fix:** „die Verjährung (§ 31 VStG, nicht geprüft)“.
* `StmkAWG/Strafen.lean`, Zeile „Modultabelle“ (und `site/module.md`): `ergebnis` gibt es nicht. **Fix:** `ergebnisAm`, dann `module_erzeugen.py`.
* `TirAWG/Feststellung.lean`: Der Befund zum freien Tag hat keinen Satz. **Fix:** Einlangen 6. 2. 2026, Ende Karfreitag 3. 4.: am 3. 4. `.ja`, am 7. 4. `.offen`, am 8. 4. `.nein`.

## Alle Paragraphen durchgesehen

Außer 1.2 (§ 28 Abs 7), 3.1 (Geltungsbereich) und 3.2 (§ 3 Abs 2 Tirol) wurde kein weiterer Paragraph gefunden, der ein modelliertes Ergebnis ändert und ungenannt bleibt. § 4a Abs 3 und 4 Oö (Ausnahmen der Veranstalterpflichten) und § 6 Abs 3 Stmk (Entbindung von der Andienungspflicht) wirken auf den Tatbestand, der als Tatfrage ausgewiesen ist.

Nebenbei, außerhalb dieses Beitrags (mögliche Verweisfehler, Fassungsgeschichte nicht geprüft): Stmk § 4 Abs 3 Satz 2 verweist auf „§ 1 Abs. 3“, die öffentlichen Interessen stehen in Abs 4; Oö § 18 Abs 2 Z 6 nennt für die Behandlungsanlagen „(§ 9)“, geregelt sind sie in § 10.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1.1, 1.2, 2.1 | `beginnDarf` neu: `none` vor dem 18. August 2021, vor Fristende `nein`, nach fünf Jahren `nein`; Satz `beginn_erlischt`, `wirksamkeitEndeAm` |
| 2.2 | `abaenderungRechtzeitig` führt Versand und Zustellung als zwei Lesarten |
| 3.1 bis 3.4 | Geltungsbereich und Abs 2 genannt, Frageantworten eingeschränkt |
| 3.5, 3.6 | Befundeintrag neu gefasst, Konstantenvergleiche als ausgewiesen gekennzeichnet |
| 4 | Texte berichtigt, Beispiel zum freien Tag (`ende_am_freien_tag`) |
