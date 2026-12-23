# Semantische Prüfung der Satzaussagen: GebAG, K-SVFG, VolksAG, NSchG, TGVG, TRDG, WrVG

Geprüft wurden nur die Aussagen (Sätze, Doc-Kommentare, `-- Modultabelle`, `## Befunde`, `site/befunde.md`, Fragen), offline,
ohne Build und ohne RIS; Beweise nur, soweit nötig. Klassen: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch,
3 überzogene Behauptung oder fehlender Teil, 4 kleinere Unschärfe. Unerfüllbare oder leere Voraussetzungen wurden nicht gefunden.

## Klasse 1

Keine Funde.

## Klasse 2

**2.1 TRDG: eine Wertung, die es nicht gibt.** `site/befunde.md`, Eintrag „Rettungsdienst in Tirol“, und `AustrianLawLean/TRDG/Einsatz.lean`,
`-- Modultabelle` („Gefahr als Wertung“). Befund: „Ist sie offen, ist auch die Einordnung als Notfallrettung oder Krankentransport offen.“
`Person.gefahrOhneVersorgung` ist aber `Bool` (Doc-Kommentar: Tatfrage), und `Leistung` hat keinen Offen-Ausgang. Vorschlag: beide
Texte auf „Tatfrage, Eingabe“ ändern, oder das Feld als `Wertung` mit Offen-Ausgang führen.

**2.2 TGVG: Schwägerschaft bei § 5 lit c.** `site/befunde.md`, Eintrag „Tiroler Grundverkehr“: „Die Schwägerschaft zählt beim Kreis des
§ 10, nicht bei § 5 lit c.“ § 5 lit c umfasst Verschwägerte in gerader Linie; `schwager_unterschied_5c_10b` zeigt den Unterschied nur
für die Seitenlinie. Vorschlag: „Verschwägerte in der Seitenlinie zählen …“.

**2.3 TGVG: Fristende am Sonntag.** Derselbe Eintrag: „Fällt das Ende einer Frist auf einen Sonntag, lässt das Modell die Verschiebung
offen.“ Das gilt für die Bebauungsfrist (`bebauungsfrist_sonntag_offen`), nicht für die Anzeigefrist: `TGVG/Fristen.lean`,
`anzeige_grenze`, entscheidet (Ende rechnerisch Sonntag, 26. 4. 2026; Montag `ja`, Dienstag `nein`). Vorschlag: „der Bebauungsfrist“.

## Klasse 3

**3.1** `Fragen/Kuenstler*.lean`, `frage_nebentaetigkeit_halbjahr`: Die Antwort lautet „Offen“, der Satz beweist `= true` (erste
Lesart). Die Gegenlesart steht nur in `KSVFG/Anspruch.lean`, `deckel_andere_lesart`. Vorschlag: beide Lesarten in den Satz der Frage.

**3.2** `TGVG/Fristen.lean`, `## Befunde` und `gewerbe_offen`: „rechtzeitig jedenfalls innerhalb von zehn und zu spät jedenfalls nach
20 Jahren“ ist eine Allaussage; der Satz prüft drei Daten. Vorschlag: allgemeiner Satz oder „am Beispiel“.

**3.3** `TGVG/Pflichten.lean`, `ausnahme_nichtgeprueft_offen`: Der Doc-Kommentar sagt „macht jede andere `offen`“, die Aussage betrifft
nur `pflicht4`, nicht die Pflichten nach §§ 9, 12, 14a. Vorschlag: „die Genehmigungspflicht nach § 4“.

**3.4** `site/befunde.md`, „Tiroler Grundverkehr“: „Wer in Tirol ein unbebautes Baugrundstück erwirbt, braucht die Bebauungserklärung
unabhängig von der Staatsangehörigkeit.“ Die Ausnahmen des § 10 fehlen. Vorschlag: „außer in den Fällen des § 10“.

**3.5** `site/befunde.md`, „Veranstaltungen in Wien“: „wird ab 300 Personen … anmeldepflichtig“ und „ist darunter anzuzeigen“ ohne die
Ausnahmen und Befreiungen, die das Modell kennt. Vorschlag: „soweit keine Ausnahme oder Befreiung greift“.

**3.6** `VolksAG/Kommissionen.lean`, `wortlaut_und_rechtssatz`: „Die beiden Lesarten unterscheiden sich nur ohne Grund“ ist eine
Allaussage über alle Gründe; bewiesen sind Beispiele. Vorschlag: allgemeiner Satz oder „zum Beispiel“.

## Klasse 4

**4.1 Entfaltungen der Definition ohne „ausgewiesen“, als Befund oder in der Modultabelle geführt:**
* `GebAG/Zeuge.lean`: `anspruch_schweigen_offen`, `fahrtkosten_spanne` (Tabelle), `anspruch_privatankl_nein`, `nachtzeit_unvermeidlich` (Befunde).
* `KSVFG/Anspruch.lean`: `untergrenze_obergrenze`; `KSVFG/Zuschuss.lean`: `rueckzahlung_obergrenze_le`, `pv_vorrang` (im Doc-Kommentar ausgewiesen, im Befund nicht).
* `VolksAG/Kommissionen.lean`: `beirat_mindestens_acht` (auch `site/befunde.md`; `v` geht in die Folgerung nicht ein), `stichentscheid_regel`, `mindestzahl_unabhaengig_von_kommissionen` (Name widerspricht zudem der Aussage `6 ≤ k ∧ 42 ≤ m`).
* `NSchG/Begriffe.lean`: `kuehlraumZ3_nein_gdw`, `feuerwehr_feststehend_nein`.
* `TGVG/Erwerber.lean`: `eu_verband_beteiligung_egal` (selbst ausgewiesen, steht in der Tabelle); `TGVG/Pflichten.lean`: `schwager_unterschied_5c_10b`, `bestand_grenzen`, `scheidung_nur_bei_baugrundstuecken`, `pflichten_unabhaengig` (Befund ohne das Wort).
* `TRDG/Einsatz.lean`: `notfall_vorrang`, `krankentransport_nie_notfall`, `intensiv_ausnahme`; `TRDG/Strafen.lean`: `strafbar_nur_bei_ja`, `versuch_wie_vollendung` (`rfl`); `TRDG/Kosten.lean`: `beitrag_ohne_naechtigung`.
* `WrVG/Anmeldung.lean`: `nicht_oeffentlich_nie_anmeldepflichtig`; `WrVG/Verfahren.lean`: `gross_offen`, `durchfuehrung_nie_ja`; `WrVG/Zuverlaessigkeit.lean`: `verbrechen_keine_nachsicht`, `strafenGrund_feststehend`; `WrVG/Betrieb.lean`: `sperrzeit_ohne_sonderfall`, `freitagnacht_offen`; `WrVG/Spielapparate.lean`: `drei_immer_zulaessig`, `volksbelustigungsort_ohne_grenze`, `tickets_nie` (im Befund ohne das Wort).

**4.2** `WrVG/Spielapparate.lean`, `site/befunde.md`: „hält die Wertgrenze nie ein“ zitiert `tickets_statt_ware` (nur Einsatz bis 1 Euro,
Wert bis 5 Euro); die Allaussage beweist `tickets_nie`. Der Doc-Kommentar von `Gewinn` nennt vier Arten, es sind fünf.

**4.3** `site/befunde.md`, „Zeugengebühr“: „erhält … die Pauschale für vier Stunden“ ohne die Voraussetzungen (bescheinigter
Vermögensnachteil, nicht öffentlich bedienstet).

**4.4** `site/befunde.md`, „Künstler-Zuschuss“: „genügt sie“ ohne die Bedingung, dass die Nebentätigkeit die Hälfte des Jahresbetrags erreicht.

**4.5** `site/befunde.md`, „Nachtschwerarbeit“: „hängt monoton an … Einkommen“; die Richtung ist gegenläufig (mehr Einkommen schadet).

**4.6** `TRDG`, `site/befunde.md`: „mit Zahlenvergleich zur anderen Lesart“; der Vergleich steht nur in Prosa, kein Lean-Satz.
`TRDG/Strafen.lean`, `Tat.merkmal`: Das Feld wird von `Tat.ergebnis` nie gelesen; im Doc-Kommentar sagen, dass es nur den Buchstaben benennt.

**4.7** `GebAG/Zeuge.lean`, `## Befunde`: Für die Spanne „zwischen Pauschbetrag und Dreifachem“ steht im Text `nachtigung_grenzen`
(Beispiele); der allgemeine Satz ist `nachtigung_zwischen`.

**4.8** `WrVG/Anmeldung.lean`, `anmeldepflicht_monoton`: Das Beispiel wendet den Satz nur auf zwei gleiche Sachverhalte an.
`NSchG/Sonderruhegeld.lean`, `anspruch_monoton`: Schlüsselsatz ohne `example` an verschiedenen Daten.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 2.1 bis 2.3 | Befunde und Modultabelle berichtigt. |
| 3.1 bis 3.5 | Behoben (beide Lesarten im Satz; „an drei Daten“; „§ 4“; Ausnahmen genannt). |
| 3.6 | Docstring spricht von Beispielen. |
| 4.1 | In Befundtexten mit Klammerverweis als „ausgewiesen“ gekennzeichnet; Sätze in der Modultabelle und ohne Klammerverweis bleiben. |
| 4.2 bis 4.5 | Befundtexte berichtigt. |
| 4.6 bis 4.8 | 4.6 Zahlenvergleich gestrichen; übrige Unschärfen nicht geändert. |
