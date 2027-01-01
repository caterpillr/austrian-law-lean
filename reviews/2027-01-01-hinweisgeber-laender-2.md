# Semantische Prüfung: Hinweisgeberschutz Niederösterreich und Vorarlberg (1. 1. 2027)

Gelesen: beide Gesetzestexte (RIS, Fassung 1. 1. 2027), `NOeHSchG/Hinweisgeber.lean` (N), `VbgHSchG/Hinweisgeber.lean` (V), `Fragen/HinweisgeberLaender2.lean`; ohne Build, ohne RIS-Abfrage.
Klassen: 1 falsches Ergebnis, 2 stärker als der Text, 3 fehlende Ausnahme/Eingabe, 4 Zitat/Verweis, 5 Prosa. Nach Gewicht geordnet.

| Nr | Datei, Deklaration | Kl. | Text | Lean | Vorschlag |
|---|---|---|---|---|---|
| 1 | V `unwirksamkeitEnde` (Docstring); Befund „Frist des Schadenersatzes“ | 1 | § 18 Abs 1: Unwirksamkeit „alternativ anstelle des Anspruchs auf Ersatz des Vermögensschadens“; unberührt bleibt nur die Entschädigung | „Der Schadenersatz bleibt davon unberührt“ (Gegenteil); Befund: Frist läuft „daneben“ | „anstelle des Vermögensschadenersatzes; die Entschädigung bleibt“ |
| 2 | N `offenlegungNachFrist`, `noe_offenlegung_nach_frist` | 3 | § 8 Einleitung: Schutz nur „unter der Voraussetzung ihrer Schutzwürdigkeit“ | keine Eingabe; `.ja` auch für nicht Schutzwürdige (Docstring: „darf offengelegt werden“) | Wertung `schutzwuerdig` per `und`; „ist geschützt“ statt „darf“ |
| 3 | N `identitaetOffenlegbar`, `noe_identitaet_offenlegbar` | 3 | § 6 Abs 1: Offenlegung mit ausdrücklicher Zustimmung zulässig; Abs 2 ist nur die Abweichung davon | `.nein`, wenn nicht notwendig, auch bei Zustimmung; Docstring „darf nur offengelegt werden, wenn“ | Eingabe `zustimmung` oder Name/Docstring ausdrücklich „ohne Zustimmung“ |
| 4 | V `anspruchEnde`, `unwirksamkeitEnde`, `fristEnde` | 1 | §§ 17, 18: materiellrechtliche Fristen mit Handlung; nach `Grundlagen/Fristende` (Art 5 EuFrÜb, § 903 ABGB, OGH) rückt ein Sonntagsende fest auf den Werktag | § 33 Abs 2 AVG mit „beide Enden“: Kenntnis 6. 3. 2026, Ende So 6. 9.; Mo 7. 9. ist `.offen` statt `.ja`. Kopf: „Das Gesetz sagt nicht …“ | für §§ 17, 18 die zivilrechtliche Regel (`Regel.art5`) verwenden oder die Abweichung begründen |
| 5 | N `offenlegungNachFrist`, Theorem-Docstring | 2 | § 8 Z 2 und Z 3 schützen ohne Fristablauf | `.nein` heißt nur „nicht nach Z 1“; Text: „am 5. Juni noch nicht“ | „nach Z 1 noch nicht; Z 2 und Z 3 bleiben“ |
| 6 | N `offenlegungNachFrist` (`folgemassnahmen`) | 3 | § 8 Z 1: nur „geeignete“ Folgemaßnahmen innerhalb der Frist hindern | „`ja`, wenn welche getroffen sind“: auch ungeeignete oder verspätete sperren | Eingabe als „geeignete Maßnahmen innerhalb der Frist“ beschreiben |
| 7 | N und V: alle Fristfunktionen mit `Meldung` | 3 | NÖ § 22 Abs 2 (§§ 9 bis 11), Abs 1 (3 Monate zur Einrichtung); Vlbg § 22 (2. Abschnitt) | prüfen nur das Inkrafttreten: private Stelle mit 100 Beschäftigten, Eingang 2. 3. 2023, bekommt eine Frist | Übergang als Eingabe/Prüfung anschließen oder als Annahme nennen |
| 8 | V `benachteiligungUntersagt` | 3 | § 16 Abs 1: Verbot nur für Organe von Land, Gemeinden, Gemeindeverbänden, sonstigen landesgesetzlichen Rechtsträgern, und nur „als Reaktion“ | beides fehlt (privater Dienstgeber ohne Landesbezug ergäbe `.ja`); Docstring nennt nur Land und Gemeinden, nur Melderecht; kein Satz dazu | zwei Eingaben, Docstring ergänzen, Beispielsatz |
| 9 | V `unwirksamkeitEnde` | 3 | § 18 Abs 1: nur Dienstverhältnisse, deren Regelung Landessache ist | keine Eingabe; Docstring „Dienstnehmer können“ | Bedingung als Eingabe oder Annahme nennen |
| 10 | N `externeBestaetigungEnde`, V `interneBestaetigungEnde` | 2 | NÖ § 13 Abs 2 Z 2, Vlbg § 7 Abs 7: bei Gefahr für die Identität keine Bestätigung | Pflicht `.offen` liefert ein gewöhnliches Ende; danach ist `rechtzeitig = .nein`, obwohl die Pflicht offen ist | `.offen` durchreichen oder im Docstring „falls zu bestätigen“ |
| 11 | N `externeBestaetigungPflicht`/`…Ende` | 3 | § 13 Abs 2 Z 2: „unverzüglich, spätestens binnen sieben Tagen“ | „unverzüglich“ fehlt; Tag 7 gilt stets als rechtzeitig | im Docstring nennen: nur die Höchstfrist |
| 12 | V Docstring `vbg_intern_rueckmeldung_wochenende` | 2 | § 8 Abs 2 regelt keine Verschiebung (Lesart) | „Die Frist endet am nächsten Werktag, Montag, 8. Juni“, im Modell ist der 8. 6. `.offen` | „endet zwischen 6. und 8. Juni“ |
| 13 | N `hoechststrafeCent` | 2 | § 17 sagt nichts zur Wiederholung | „Eine Wiederholung ändert den Betrag nicht“ | Satz streichen |
| 14 | V Docstring `externeRueckmeldungEnde` | 5 | § 8 Abs 2: intern zählt ebenfalls der Eingang | „Anders als intern und in Niederösterreich zählt hier der Eingang“ (falsch) | „Wie intern, anders als in Niederösterreich“ |
| 15 | V Befund „Externe Bestätigung“, Docstring `externeBestaetigungPflicht` | 4 | § 12 Abs 1: „unter sinngemäßer Anwendung“ | „sinngemäße Anwendung“ steht nicht im Text | wörtlich „sinngemäßer Anwendung“ |
| 16 | V Kopf, Tags zu p22; N Kopf, Tags zu p21 | 4 | Vlbg § 22 ist modelliert (`abschnitt2Zeitlich`) | `@key p22` und `@nicht-modelliert p22` zugleich; p21 in N doppelt | `@nicht-modelliert …/p22` und eine p21-Zeile streichen |
| 17 | N Docstring `noe_intern_bestaetigung` | 5 | § 10 Abs 1 Z 2: Frist ab Eingang | „Bestätigung am Montag, 2. März“: der 2. März ist der Eingang | „Eingang am …“ |
| 18 | N Docstring `noe_externe_bestaetigung` | 5 | entfällt | „Bestätigung am 3. März“: im Satz ist `bestaetigt = none` | Halbsatz streichen |
| 19 | N Docstring `schutzberechtigt` | 5 | § 5 Abs 1: „im Zeitpunkt der Meldung oder Offenlegung“ | nur „zum Zeitpunkt der Meldung“ | „oder Offenlegung“ ergänzen |
| 20 | N Befund, „Nicht modelliert“; V Docstring § 16 Abs 1 | 5 | entfällt | „Kein Anspruch nach Frist“ liest sich als Gegenteil; „§ 13 Abs 1 bis 3 und 4 bis 8 außer Z 2 und Z 4“ unklar; „(`nicht benachteiligen`)“ verstümmelt | umformulieren („Keine Anspruchsfrist in NÖ“) |

## Geprüft und richtig

* Verpflichtete: NÖ § 9 Abs 1 (Gemeinde: beide Schwellen) und Vlbg § 4 Abs 1 (Befreiung bei einer der Schwellen, Organe von Landtag und LVwG) samt Grenzwerten.
* Fristbeginn: NÖ ab Bestätigung (ohne sie `none`), Vlbg intern und extern ab Eingang; 3 bzw. 6 Monate, 7 Tage; Vlbg §§ 17, 18: 6 Monate und 1 Monat ab Kenntnis.
* Anonyme Meldungen (NÖ § 5 Abs 2, Vlbg § 1 Abs 7), Strafen 5 000 und 10 000 Euro, Versuch (§ 21 Abs 2), 18. 12. 2023, Vermutungen (§ 16 Abs 1 bzw. Abs 4).
* Wochentage und Grenztage aller Beispiele (2. und 6. 3., 2., 5. bis 9. 6., 2. und 3. 9. 2026; 2. 4. ist Donnerstag, 3. 4. Karfreitag): Ergebnisse passen zur genannten Lesart.
* Alle fünf Fragen-Antworten stimmen mit dem Modell; Ja/Nein-Fragen beginnen mit „Nein“, „Bis wann“-Fragen mit dem Datum.
* Übrige „…“-Zitate stehen wörtlich im Text („Nur dann … wenn“ nur mit anderer Großschreibung). Keine Privatperson genannt.

## Erledigung

Jeder Fund ist gegen Text und Code geprüft. Die Prüfung gilt für die Fassung des Commits, der diese Zeilen enthält.

| Nr | Erledigung |
|---|---|
| 1 | Behoben: Docstring von `unwirksamkeitEnde` (Vlbg § 18 Abs 1) sagt jetzt, dass die Unwirksamkeit anstelle des Schadenersatzes tritt und nur die Entschädigung unberührt bleibt. Neue Eingabe `landessache` (Dienstverhältnis in Landessache, Tatsache). Befund korrigiert. |
| 2 | Behoben: `offenlegungNachFrist` nimmt die Schutzwürdigkeit (§ 8 Einleitung) als Eingabe `schutzwuerdig`; ohne sie kein `ja`. Theorem um den Fall erweitert. |
| 3 | Behoben: `identitaetOffenlegbar` nimmt die ausdrückliche Zustimmung (§ 6 Abs 1) als Eingabe `zustimmung`; mit Zustimmung `ja`, ohne sie die Bedingungen des § 6 Abs 2. Theorem um den Fall erweitert. |
| 4 | Nicht geändert: Das Haus-Regelwerk verlangt, dass die Verschiebungsregel ein Parameter bleibt und ohne Anordnung des Textes beide Enden gerechnet werden, dazwischen `offen`. Dass Montag nach einem Sonntagsende `offen` ist, folgt daraus: Montag ist nur dann rechtzeitig, wenn überhaupt eine Verschiebungsregel gilt. Der Kopf nennt die Lesart bereits. Keine Fest-Verdrahtung von Art 5 EuFrÜb. |
| 5 | Behoben: Theorem-Docstring sagt jetzt „nach Z 1 noch nicht“; Z 2 und Z 3 bleiben offen. |
| 6 | Behoben: Docstring nennt die Folgemaßnahme als „geeignet und innerhalb der Frist“ (`folgemassnahmen: ja`, wenn es solche gibt). |
| 7 | Behoben durch Annahme im Docstring (keine neue Eingabe): Die Funktionen setzen die Pflicht nach § 9 und das Nichtentgegenstehen des § 22 Abs 2 voraus (`internePflicht`, `uebergangPrivat`). |
| 8 | Behoben: `benachteiligungUntersagt` nimmt Organ, Landesangelegenheit und „als Reaktion“ als Eingaben; Docstring nennt alle Rechtsträger. |
| 9 | Behoben: `landessache` als Eingabe in `unwirksamkeitEnde`; ohne Landessache `none`. |
| 10 | Behoben: Docstring sagt, dass ein `offen` nur ein vorläufiges Ende liefert. |
| 11 | Behoben: Docstring nennt die Bestätigung als Höchstfrist; „unverzüglich“ prüft das Modell nicht. |
| 12 | Behoben: Docstring „zwischen Samstag, 6. Juni und Montag, 8. Juni“ statt „Montag“. |
| 13 | Behoben: Satz zur Wiederholung gestrichen (§ 17 nennt keine Wiederholung). |
| 14 | Behoben: „Wie intern, anders als in Niederösterreich“. |
| 15 | Behoben: Zitat wörtlich „unter sinngemäßer Anwendung“. |
| 16 | Behoben: doppelte Tags entfernt (Vlbg `p22`, NÖ `p21`). |
| 17 | Behoben: „Eingang am …“. |
| 18 | Behoben: Halbsatz zur Bestätigung gestrichen. |
| 19 | Behoben: „zum Zeitpunkt der Meldung oder Offenlegung“. |
| 20 | Behoben: „Keine Anspruchsfrist in NÖ“; Aufzählung des § 13 präzisiert; verstümmelte Klammer im Docstring von § 16 Abs 1 ersetzt. |

Nach den Änderungen: `lake build` der drei Module ist grün.
