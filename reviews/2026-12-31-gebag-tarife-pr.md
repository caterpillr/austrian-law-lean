# Review vor dem PR: GebAG-Tarife (§§ 43 bis 49, 51)

Geprüft am Gesetzestext samt RIS-Anmerkungen (VO BGBl. II Nr. 430/2023). Kein Netzzugriff, kein eigener Build. Rechtssätze lagen nicht im
Zwischenspeicher und sind nicht nachgeprüft.

## Ergebnis

Alle Beträge ab 2024 der §§ 43 bis 48 und 51, die Wertstufen, Bestandsstufen, Multiplikatoren und Grenzoperatoren stimmen mit dem Text
überein; die Grundbeträge stimmen, wo sie stichprobenweise bzw. durch `mitZuschlag`-Sätze verglichen wurden. Keine Funde der Klassen 1 und 2.
Die im Prüfblatt als wirkungslos geführten §§ 24, 52, 65, 67 bis 70 sind es auch nach dieser Lektüre.

## Funde

1. **Klasse 3** · `GebAG/TarifAerzte.lean`, `## Befunde` und Zeile `-- Modultabelle:`: Der Satz `zeit_gegen_tarif` existiert nicht (beim
   Umstellen auf `Gebuehr` entfallen). Der Befund ist unbewiesen, und die Namensprüfung der Webseite (`verify/check_links.sh`, laut PR-Text
   nicht gelaufen) würde den Namen nicht auflösen. Behebung: nach `nachZeit_monoton` wieder einfügen:
   `theorem zeit_gegen_tarif (m : Nat) : (Arzt.koerperE.cent < (m + 59) / 60 * 12100 ↔ 121 ≤ m) ∧ (Arzt.koerperD.cent < (m + 59) / 60 * 12100 ↔ 61 ≤ m) := by show (28330 < _ ↔ _) ∧ (16850 < _ ↔ _); omega`
2. **Klasse 4** · `GebAG/TarifUntersuchung.lean`, `bemessung`: Bei wissenschaftlicher Leistung sagt § 49 Abs 2 „in der vollen Höhe“; der
   Abschlag von 20 vH (§ 34 Abs 2 Satz 2, `mitAbschlag`) passt dann nach dem Wortlaut nicht. Das Ergebnis `freieBemessung` sagt dazu nichts.
   Behebung: einen Satz im Docstring („volle Höhe, ohne den Abschlag“).
3. **Klasse 4** · `GebAG/TarifUntersuchung.lean`, `bemessung`: Der Parameter `schaetzung` meint nur § 51; auch § 48 Z 3 ist eine Schätzung,
   für die § 49 Abs 2 gilt. Behebung: in `schaetzungNach51` umbenennen oder im Docstring ausdrücklich sagen.
4. **Klasse 4** · `GebAG/TarifAerzte.lean`, `ab2024_verordnung`: Der Docstring nennt auch Abs 1a, der Satz beweist nur lit d und e.
   Behebung: Konjunkt `11000 * 110 / 100 = 12100` ergänzen.
5. **Klasse 4** · `GebAG/TarifAerzte.lean`, `untersuchungsraum`: Wortlaut und Rechtssatz (RL0000221) gehen auseinander, ein Abschnitt
   `## Spannungen` fehlt. Behebung: Eintrag (Art Gerichte oder Einschränkung) mit dem Wortlaut der lit e und `untersuchungsraum_universitaet`.
6. **Klasse 4** · `GebAG/TarifAerzte.lean`, `blutentnahme`: Lit a nennt „über drei Jahren“, lit b „unter drei Jahren“; genau drei Jahre
   ist nicht geregelt (wie beim einjährigen Rind). Behebung: unter `## Nicht modelliert` oder `## Befunde` nennen.
7. **Klasse 4** · Köpfe von `TarifAerzte`, `TarifTier`, `TarifKfz`, `TarifSchaetzung`: überzählige Klammer nach „seit …“ in der
   Fassungszeile.

## Vor dem Push

`AustrianLawLean.lean` und `site/module.md` enthalten die fünf neuen Tarifmodule im geprüften Arbeitsstand noch nicht:
`python3 tools/module_erzeugen.py`, dann Build und Gate (sonst baut die Bibliothek die Module nicht).

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (`zeit_gegen_tarif` fehlt) | Satz wieder ergänzt, mit Beispiel |
| 2, 3 (`bemessung`) | Doc-Kommentar ergänzt, Parameter `schaetzungNach51` |
| 4 (`ab2024_verordnung`) | Betrag nach Abs 1a im Satz |
| 5 (Spannung) | Abschnitt `## Spannungen` in `TarifAerzte` |
| 6 (genau drei Jahre) | unter „Nicht modelliert“ genannt |
| 7 (Klammer) | berichtigt |
