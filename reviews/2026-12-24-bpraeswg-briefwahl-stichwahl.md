# Review BPräsWG Briefwahl (§§ 5a, 10 Abs 3 und 5, 28)

Geprüft gegen die RIS-Texte §§ 5a, 10, 28 (zuerst blind), danach gegen Diff und Prüfblatt; nachgelesen §§ 10a, 11, 14a, 20 BPräsWG und § 60 NRWO; Judikaturabfrage zu § 10 wiederholt (nur WI6/2016). `AustrianLawLean.Fragen.Bundespraesidentenwahl` baut mit `--wfail`, `tools/zitate.py` und `tools/hinweise.py --nur-fehler` ohne Fehler; keine Mutation, nicht das ganze Gate.

**Urteil: nach kleinem Fix.** Grenztage (17:00/17:01, Tag danach, Tag 8/9, Tag -6/-5 und -9/-8, 1. 1. 2024) und die Lesarten zu EWR/Schweiz, § 5a Abs 17 und § 5a Abs 16 Satz 2 stimmen mit der blinden Lösung überein.

## Befunde

1. **Klasse 2 – `frage_frueh_hinterlegt`, Fragen/Bundespraesidentenwahl.lean.** Die Frage sagt, die Karte sei am fünften Tag bei der Gemeinde ausgefüllt und hinterlegt worden. Dann ist die Verwendung vor dem neunten Tag offenkundig (§ 5a Abs 16: die Gemeinde erfasst die Karte im ZeWaeR), Z 6 zweite Alternative ist erfüllt. Die Antwort lautet trotzdem „Offen“, und der Satz setzt `offenkundigVorher := .nein`, also das Gegenteil des Sachverhalts. Offen ist nur, ob die Hinterlegung auch ein ‚Einlangen‘ ist; darauf kommt es hier nicht an. Richtig: Antwort „Ja, nichtig“ mit `.ja`; der `.offen`-Fall bleibt beim Satz `hinterlegt_vor_dem_neunten_tag`.
2. **Klasse 3 – `Eingang.gemeinde`, `z6`, Briefwahl.lean.** „nach § 60 Abs 4 NRWO weitergeleitet“ sind Karten, die zuvor bei der Bezirkswahlbehörde eingelangt sind (vgl. § 10 Abs 6 Satz 3 BPräsWG: am zweiten Tag vor dem Wahltag an die Gemeinden). Der Konstruktor kennt nur den Gemeindetag. Eine am fünften Tag nach dem ersten Wahlgang per Post beim Bezirk eingelangte und später weitergeleitete Karte ergibt als `.gemeinde (w - 2) 1020` mit `.nein` das Ergebnis `.nein`, obwohl sie vor dem neunten Tag ‚eingelangt‘ ist (nichtig). Richtig: solche Karten als `.bezirk` mit dem ersten Eingang führen und das im Doc-Kommentar sagen.
3. **Gate – `AustrianLawLean.lean` und `site/module.md`.** Beide sind nicht neu erzeugt: `python3 tools/module_erzeugen.py --pruefen` meldet zwei FEHLER (Import und Tabellenzeile `BPraesWG/Briefwahl` fehlen).
4. **Klasse 4 – Beispiel nach `bezirk_verspaetet`.** Docstring „Sonntag, 24. April 2028“; die Werte und der Sonntag sind der 23. April (der 24. ist Montag).
5. **Klasse 4 – Grenzen nicht beidseitig belegt.** Für den Geltungsbeginn gibt es 2022 und den 1. 1. 2024, nicht den 31. 12. 2023. Die erste Alternative des Satzes 7 (`gewaehrleistet = .ja`, `inKenntnisGesetzt = false` ergibt `.zulaessig`) hat weder Satz noch Beispiel.
6. **Klasse 4 – `frage_wahlkarte_nach_wahltag`.** „bis zum zweiten Tag vor der Wahl bei der Gemeinde hinterlegt“ lässt „17.00 Uhr“ weg; danach gibt das Modell `.offen`.
7. **Klasse 4 – `bezirk_rechtzeitig_haengt_an_wertung`.** „Nach dem neunten Tag“, die Hypothese ist `erster + 9 ≤ tag`, also „ab dem neunten Tag“.

## Prüfblatt

§§ 10a, 11 und 14a nachgelesen: „no effect“ trifft zu (§ 14a Abs 1 prüft gerade Z 1 bis 6; § 11 Abs 3 druckt nur den frühesten Zeitpunkt auf den Stimmzettel). Die Tabelle führt §§ 15, 16, 21 bis 23 und 25 bis 27 nicht auf. „§ 5a modelled Abs 16 S 2“ ist nur eine Aussage in ‚Spannungen‘ mit Verweis auf `Ergebnis.briefwahl_nach_anordnung`, keine Definition dieses Moduls.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 `frage_frueh_hinterlegt` | Antwort „Ja“ mit genannter Annahme (Offenkundigkeit, Lesart); der offene Fall steht daneben im Satz. |
| 2 `Eingang.gemeinde` | Nach § 60 Abs 4 NRWO bzw. § 10 Abs 6 übermittelte Karten werden als `bezirk` mit ihrem Eingangstag eingegeben; `gemeinde` heißt nur noch die bei der Gemeinde hinterlegte Karte. |
| 3 erzeugte Dateien | Mit dem Integrationsschritt neu erzeugt. |
| 4 Datum | 23. April 2028. |
| 5 Beispiele | 31. 12. 2023 für beide Funktionen und `gewaehrleistet = .ja` ergänzt. |
| 6 Uhrzeit | „um 17.00 Uhr“ ergänzt. |
| 7 Docstring | „Ab dem neunten Tag“. |

