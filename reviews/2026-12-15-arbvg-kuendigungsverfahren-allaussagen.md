# Review: ArbVG Kündigungsverfahren, Sätze für alle Tage und Kalender (2026-12-15)

Gemini nicht verfügbar (Quota); Review durch Subagent.

Geprüft: `AustrianLawLean/ArbVG/KuendigungsverfahrenAllaussagen.lean`, `AustrianLawLean/Fragen/Kuendigungsverfahren.lean`, gegen `AustrianLawLean/ArbVG/Kuendigungsverfahren.lean` und `AustrianLawLean/AVG/Fristen.lean`. Keine RIS-Abfrage, keine Neuübersetzung der Beweise (sie kompilieren); geprüft wurden Aussage gegen Beweis, Beispiele, Wochentage (mit Python nachgerechnet) und Fragen.

## Ergebnis in Kürze

Klasse 1 (Fehler im Modell oder Satz): **keine Funde.** Alle Ungleichungsrichtungen, die Grenzen 7/8/9, 14/15/16, 7/21 und 14/28 sowie die Drei-Arbeitstage-Werte (3/4/5) stimmen mit den Definitionen überein und mit den Sätzen. Alle Antworten der drei Fragen (Nein / Nein / Ja) stimmen mit Satz und Wortlaut überein. Die Beispiele und Wochentage stimmen. Es bleiben kleinere Unschärfen (Klassen 2 bis 4).

## Nachgerechnet

* Wochentage: 1. 3. 2026 Sonntag, 2. 3. Montag, 9. 3. Montag, 16. 3. Montag, 23. 3. Montag, 24. 3. Dienstag; 4. 12. 2026 Freitag, 5. 12. Samstag, 7. 12. Montag, 8. 12. Dienstag (Feiertag), 14. 12. Montag, 18. 12. Freitag, 19. 12. Samstag, 21. 12. Montag, 22. 12. Dienstag, 23. 12. Mittwoch; 1. 1. 2027 Freitag, 2. 1. Samstag, 4. 1. Montag, 5. 1. Dienstag, 6. 1. Mittwoch, 7. 1. Donnerstag. Alles wie in Docstrings, Beispielen und Fragen behauptet.
* `kalender2026` enthält 8. 12. 2026, 1. 1. 2027 und 6. 1. 2027 in `freieTage`; die Beispiele (z. B. 18. 12. bis 4. 1. 2027, 23. 12. bis 7. 1. 2027) sind damit richtig.
* Samstag 5. 12. + 7 = Samstag 12. 12. -> Montag 14. 12. (9 Tage ohne Feiertage); Montag 7. 12. + 7 = Montag 14. 12. (7 Tage). Sonntag: 8 Tage. Zwei Wochen: 14, 15 (Sonntag), 16 (Samstag). Die Hilfssätze `verschiebe_ohne_feiertage` (mit `wtNr` 5 = Samstag, 6 = Sonntag) und die `if`-Ketten sind richtig herum.
* Drei Arbeitstage Montag bis Freitag nach dem Wochentag der Verständigung: Mo 3, Di 3, Mi 5, Do 5, Fr 5, Sa 4, So 3; das ist genau die `if`-Kette in `dritterArbeitstag_montagBisFreitag` (`wtNr` 5 -> 4; 0, 1, 6 -> 3; sonst 5). Fuel 364 + 2 = 366 entspricht dem Fuel in `dritterArbeitstag`.
* `kuendigung_ohne_feiertage_scharf` ist eine echte Äquivalenz (`false`-Stellungnahme, Kündigung wirksam genau dann, wenn Tag > Fristende). Beidseitig durch das Beispiel 14. und 15. 12. belegt.

## Klasse 1: Fehler im Modell oder Satz

Keine.

## Klasse 2: Aussage größer als Beweis

1. **`anfechtung_zugang_mono` (Docstring und Befund „Ein späterer Zugang gibt nie ein früheres Fristende“).** Der Satz gilt nur für `.betriebsratBesteht`, Anfechtender `.arbeitnehmer`, `.keineStellungnahme` und `verlangt = false`. Der Docstring sagt „Arbeitnehmer, Betriebsrat ohne Widerspruch“, der Befund nennt keine Einschränkung. Nicht erfasst sind `BrStellung.zustimmung` und `.keinBetriebsratAberZuErrichten`, obwohl dort dieselbe Rechnung gilt (`fristEndeWochen k zugang.toTag 2`). Vorschlag: entweder den Satz auf `br ≠ .widerspruch` und beide `lage`-Werte verallgemeinern (wie `anfechtung_zwei_wochen`) oder die Einschränkung im Docstring und im Befund nennen.
2. **Befund „Eine abgegebene Stellungnahme genügt immer (`stellungnahme_genuegt`)“.** Der Satz setzt `Verstaendigung.am v` und `.betriebsratBesteht` voraus; ohne Verständigung gilt `ohne_verstaendigung_unwirksam`, auch bei `true`. Der folgende Halbsatz relativiert zwar, aber „immer“ ist ohne „bei Verständigung am Tag v“ zu weit. Ebenso nennt „ohne Verständigung ist die Kündigung (Lesart) immer unwirksam“ nicht, dass das nur bei bestehendem Betriebsrat gilt und dass `Verstaendigung.zweifelhaft` den Ausgang `offen` hat (Befund, Spiegelstrich „Vorverfahren für alle Tage“).
3. **Docstring von `kuendigung_bis_sieben_tage`: Zuschreibung an RS0051587.** Dort steht „eine Verständigung, die erst nach der Kündigung kommt, ist nach OGH RS0051587 keine Verständigung von der beabsichtigten Kündigung“. Der Rechtssatz (Wortlaut im Kopf von `Kuendigungsverfahren`) betrifft nur die am selben Tag mit der Kündigung übergebene Gleichschrift, nicht eine spätere Verständigung. Das Weitergehende ist eine Auslegung oder Analogie und sollte so heißen (oder: „wie bei RS0051587 (Gleichschrift am selben Tag) wäre auch das keine Verständigung von der beabsichtigten Kündigung (Analogie)“). Die vorsichtige Einordnung als „Grenze der Eingabe, nicht des Satzes“ ist sonst gut; im Befund selbst fehlt die RS-Nummer, dort ist es ausreichend vorsichtig.
4. **Frage `frage_klage_nach_jahreswechsel` / `anfechtung_zugang_mono`.** Die Antwort sagt „(Satz `anfechtung_zugang_mono`: ein späterer Zugang gibt nie ein früheres, aber nicht immer ein späteres Ende)“. Der Satz beweist nur das „nie früher“; das „nicht immer später“ und „dasselbe Fristende am 19. und 21. 12.“ belegt das Beispiel in `KuendigungsverfahrenAllaussagen` (Beispiel nach `anfechtung_zugang_mono`), nicht der Satz, und die Frage-Aussage `decide` beweist nur den 18. 12. Formulierung genauer fassen (Satz für „nie früher“, Beispiel für „nicht streng“) oder die zwei weiteren Tage in den Frage-Satz aufnehmen.

## Klasse 3: Beispiele und Fragen

1. Es gibt kein Beispiel für die Fälle Sonntag (8 Tage, Wochenfrist) und Sonntag/Samstag bei zwei Wochen (15 und 16 Tage) ohne Feiertage; `zweiWochenEnde_ohne_feiertage` hat überhaupt kein Beispiel. Die Sätze sind bewiesen, aber das Nicht-Leerheits-Beispiel nach SKILL (Randwert beidseitig) fehlt. Vorschlag: ein `example` mit Samstag, 5. 12. 2026, `{}`: 14. 12. (Wochenfrist 9 Tage) ist da; ergänzen Sonntag, 6. 12. (8 Tage) und zwei Wochen ab Samstag, 5. 12. (16 Tage) und ab Sonntag, 6. 12. (15 Tage) mit `{}`-Kalender.
2. Keine Beispiele für `ohne_verstaendigung_unwirksam`, `ohne_betriebsrat_kein_vorverfahren` und `kuendigung_am_gdw`/`kuendigung_unwirksam_gdw` (letztere sind Hilfssätze, vertretbar; die beiden ersten sind `rfl`-Sätze, daher unkritisch).
3. Beispiel zu `wochenfrist_grenzen` und `wochenfristEnde_ohne_feiertage` (Docstring): „mit dem Kalender 2026 (der 8. 12. ist Feiertag) fällt das Ende bei Beginn am Montag, 7. 12. auf den 14. 12.“ Der 8. 12. liegt in der Frist, nicht am Ende; er ändert das Ende nicht. Der Halbsatz suggeriert eine Rolle, die der Feiertag hier nicht spielt (Klasse 4, Prosa). Das Beispiel ist rechnerisch richtig.
4. Fragen: Q1 (Nein, 14. 12.), Q2 (Nein), Q3 (Ja, 4. 1. 2027) stimmen mit Wortlaut (§ 105 Abs 2 Satz 2, Abs 4, § 107, §§ 32, 33 AVG) und den `decide`-Sätzen. Q1: „Woche endet am Samstag, 12. Dezember“ stimmt; Q3: „Freitag, 1. Jänner 2027 (Feiertag), danach Samstag und Sonntag“ stimmt. In Q2 sagt der Satz nur, dass der Betriebsrat bei `.keineStellungnahme` und `.zustimmung` kein Anfechtungsrecht hat; die Frage („weder zugestimmt noch widersprochen“) deckt nur den ersten Fall, der zweite ist eine Zugabe, unschädlich.

## Klasse 4: Prosa

1. **Satzangaben bei der Anfechtung.** `anfechtung_zwei_wochen` zitiert „§ 105 Abs 4 Satz 4 und 6“; `betriebsrat_nur_nach_widerspruch_und_verlangen` „Satz 1 und 2“; `arbeitnehmer_nach_widerspruch` „Satz 2 und 3“. Im Kopf von `Kuendigungsverfahren` und in dessen Docstrings gilt: Satz 1 = Verständigung vom Ausspruch (Pflicht), Satz 2 = Anfechtung durch den Betriebsrat, Satz 3 = Arbeitnehmer nach Ablauf der Betriebsratsfrist, Satz 4 = Klagsrücknahme. „Satz 4 und 6“ und „Satz 1“ als Quelle der Betriebsratsanfechtung sind damit nicht gedeckt. Ohne RIS-Abfrage nicht entscheidbar; zu vereinheitlichen mit dem Kopf von `Kuendigungsverfahren` (der selbst „Satz 3“ einmal für den Vergleich sozialer Gesichtspunkte nennt, Zeile 89, und für den Arbeitnehmer nach Widerspruch, Zeile 70; das ist ein Altbestand, der bei Gelegenheit zu klären ist).
2. **Obergrenzen 21 und 28.** Als Modellgrenze (`maxVerschiebung = 14`) gekennzeichnet in `wochenfrist_grenzen`, `zweiWochenEnde_grenzen`, `kuendigung_nach_einundzwanzig_tagen`, `anfechtung_zwei_wochen` (Docstring „höchstens 28 Tagen Abstand“ dort ohne den Zusatz), `arbeitnehmer_nach_widerspruch` („Modellgrenze für die 28“). Im Befund und in `site/befunde.md` ist es klar benannt. Kleiner Hinweis: Die Überschrift „sieben bis 21 Tage lang“ liest sich, als werde 21 vorkommen; tatsächlich sind mehr als wenige zusammenhängende freie Tage in Österreich nicht üblich, es wird aber nur „höchstens“ bewiesen. Der Text sagt das richtig („Obergrenze“), kein Fehler. Zusätzlich: Der Docstring von `AVG.Fristen.maxVerschiebung` sagt „mehr als eine Woche aufeinanderfolgender freier Tage gibt es nicht“, das neue Modul „mehr als 14 freie Tage in Folge sieht das Modell nicht vor“; beides stimmt, nur die Begründung ist verschieden. Einheitlich formulieren.
3. **Kündigungstag vor der Verständigung.** Befund und Docstring sind vorsichtig: Die Grenze liegt bei der Eingabe (`Verstaendigung.am v` setzt Verständigung vor der Kündigung voraus), das Modell liefert `unwirksamVorAblaufDerFrist` statt `unwirksamOhneVerstaendigung`; das Beispiel (1. 3. vor 2. 3.) zeigt es. Der Satz `kuendigung_bis_sieben_tage` ist für `tag ≤ v + 7` formuliert, also auch für Tage vor `v`; gut sichtbar. Beide Ausgänge sind „unwirksam“, die praktische Antwort ändert sich nicht. Kein Fund außer Klasse 2, Nr. 3.
4. **§ 106 Abs 1 und RS0111403.** Die Einordnung als Analogie ist vorsichtig genug: Befund („Ob ‚Arbeitstag‘ in § 106 Abs 1 wie in der Rechtsprechung zu § 105 Abs 1 (RS0111403) zu lesen ist, ist eine **Analogie**; der Kalender ist ein Beispiel“) und Docstring von `dritterArbeitstag_montagBisFreitag` entsprechen dem Kopf von `Kuendigungsverfahren` (dort „Lesart“, „Rechtssatz zu § 106 wurde nicht gelesen“). Anmerkung zur Genauigkeit: RS0111403 definiert den Arbeitstag nach dem Betriebsgeschehen („ohne Rücksicht darauf, ob es sich um einen Werktag, Samstag, Sonntag oder Feiertag handelt“); der Betriebskalender Montag bis Freitag ist daher ein Beispiel unter vielen, was das Modul auch sagt. Kein Fund.
5. Der Modulkopf erklärt „Fuel 366“ und die Nicht-Behandlung beliebiger Betriebskalender korrekt in `## Nicht modelliert`; der Hinweis, dass der Tag der Verständigung nicht mitzählt, steht in `dritterArbeitstag` und wird nicht im neuen Modul wiederholt (ausreichend).

## Zusammenfassung der empfohlenen Änderungen (alle klein)

* `anfechtung_zugang_mono` verallgemeinern oder die Einschränkung nennen (Klasse 2, Nr. 1).
* „immer“ in `stellungnahme_genuegt` und `ohne_verstaendigung_unwirksam` im Befund mit der Voraussetzung (Verständigung am Tag v; bestehender Betriebsrat) versehen (Klasse 2, Nr. 2).
* RS0051587 im Docstring von `kuendigung_bis_sieben_tage` als Analogie kennzeichnen (Klasse 2, Nr. 3).
* Formulierung der Antwort in `frage_klage_nach_jahreswechsel` genauer an Satz und Beispiel binden (Klasse 2, Nr. 4).
* Randwert-Beispiele für Sonntag (8 Tage) und zwei Wochen (15 und 16 Tage) ohne Feiertage (Klasse 3, Nr. 1).
* Satzangaben bei § 105 Abs 4 im Modul vereinheitlichen (Klasse 4, Nr. 1).

## Erledigung

| Fund | Erledigt |
|---|---|
| Kl. 2 Nr. 1 `anfechtung_zugang_mono` | Einschränkung in Docstring und Befund genannt (Arbeitnehmer, Betriebsrat besteht, keine Stellungnahme); nicht verallgemeinert. |
| Kl. 2 Nr. 2 „immer“ | Befund mit Voraussetzungen (Verständigung, bestehender Betriebsrat, zweifelhaft = offen) formuliert. |
| Kl. 2 Nr. 3 RS0051587 | Auf die Gleichschrift am selben Tag beschränkt, Übertragung als Analogie gekennzeichnet. |
| Kl. 2 Nr. 4 Frage | Antwort trennt Satz („nie früher“) und Beispiel; Frage-Satz enthält jetzt auch den 19. und 21. 12. |
| Kl. 3 Nr. 1 Beispiele | Beispiel für Sonntag (8 Tage) und zwei Wochen ab Samstag (16), Sonntag (15), Montag (14) ohne Feiertage ergänzt. |
| Kl. 3 Nr. 3 Prosa 8. 12. | Umformuliert. |
| Kl. 4 Nr. 1 Satznummern | Satznummern in den neuen Docstrings entfernt (Altbestand im Kopf von `Kuendigungsverfahren` unberührt, siehe PR-Text). |
| Kl. 4 Nr. 2 „28“ | In `anfechtung_zwei_wochen` als Modellgrenze gekennzeichnet; Begründung in `AVG.Fristen` unberührt. |
