# Review: Landes-Vergaberechtsschutz (Kärnten, Salzburg, Vorarlberg, Burgenland, Steiermark), Nachprüfungsfristen

Geprüft gegen die RIS-Volltexte (Fassung 23. 12. 2026). Keine Rechtsauskunft. Klasse 1 = falsches Ergebnis, 2 = irreführende Aussage, 3 = fehlender Punkt.

## Befunde

1. **Klasse 1, `KtnVergRSG/Nachpruefung.lean`: `gehemmteTageMax`, `fristendeMitHemmung`, `hemmung_gedeckelt`.** § 15 Abs 4: „Der Tag des Einlangens eines Antrages … ist nicht in die Fristen … einzurechnen.“ Die Stellungnahmefrist läuft zwei Wochen *ab* dem Einlangen (§ 4 Abs 2). Es ruhen also der Einlangenstag und bis zu 14 weitere Tage, bei Fristende am Wochenende oder Feiertag (§ 33 Abs 2 AVG) noch mehr. Das Modell deckelt bei 14 und kennt den Einlangenstag nicht. Beispiel: Zustellung 2. 3., Antrag bei der Ombudsstelle 9. 3., keine frühere Empfehlung: es zählen 3. bis 8. 3. (6 Tage), 9. bis 23. 3. ruhen, dann 24. bis 27. 3.; Ende 27. 3. Das Modell endet am 26. 3.
2. **Klasse 1, `LandesVergabe`: `innerhalbMonate`, `innerhalbTage` (auch `innerhalbStmk`, `entscheidungsfristInnerhalb`).** Alle fünf Gesetze wenden das AVG sinngemäß an (K § 5, S § 5, Vbg § 24a, Bgld § 20a, Stmk § 27); § 33 Abs 2 AVG verschiebt ein Fristende am Samstag, Sonntag oder Feiertag. Das Modell verschiebt nie und sagt das nicht. Das Beispiel in `StmkVergRSG` („3. Mai 2026 nicht mehr innerhalb“) ist falsch: der 2. 5. 2026 ist ein Samstag, das Ende ist Montag, 4. 5. Gleiches gilt für K und Vbg (Oberschwelle). Der Docstring von `burgenland_sechs_wochen` nennt ebenso den 2. 5. als Ende. Mindestens wäre das Ergebnis dort offen.
3. **Klasse 1, `LandesVergabe.ausschreibungsFristTage` und `ausschreibungsEnde`.** K § 15 Abs 3, S § 13 Abs 3, Bgld § 4 Abs 3, Stmk § 6 Abs 2: „mit Ausnahme der Bekanntmachung bei einer Direktvergabe mit vorheriger Bekanntmachung“. Die Ausnahme ist weder Eingabe noch ausgewiesene Annahme. Für diese Bekanntmachung liefert das Modell die verlängerte Frist (z. B. 16 statt 10 Tage).
4. **Klasse 2, `LandesVergabe.direktvergabeFristTage`.** Der Docstring verlangt „ohne dass die Entscheidung übermittelt, bereitgestellt oder bekannt gemacht wurde“ und nennt Stmk § 6 Abs 1 Z 4. K § 15 Abs 2 und S § 13 Abs 2 haben diese Bedingung nicht (zehn Tage ab Kenntnis bei jeder Direktvergabe). Stmk Z 4 hat mit Direktvergabe nichts zu tun. Die Konstante wird von keiner Fristfunktion verwendet; `antragsfristFuer` kennt keine Direktvergabe und gäbe bei Postzustellung 15.
5. **Klasse 2, `VbgVergNG.antragsfristFuer`.** § 7 Abs 1 lit a: Telefax zehn Tage, persönliche Mitteilung 15. Die Funktion übernimmt den Typ `Zustellweg` („Postweg oder anderer geeigneter Weg“ = 15). Ein Telefax lässt sich dort als „anderer Weg“ eingeben und ergibt 15 statt 10.
6. **Klasse 2, Kopf von `LandesVergabe` („Das Gesetz sagt nicht, nach welcher Regel ein Fristende …“).** Alle fünf Gesetze verweisen auf das AVG (Stellen wie in Befund 2). Ob daneben Art 5 EuFrÜb gilt, ist eine eigene Lesart und so zu benennen; der Docstring von `ausschreibungsEnde` beruft sich selbst auf den AVG-Verweis (§ 5).
7. **Klasse 2, nicht vorhandene Sätze.** `kenntnis_beginn_lesart` (`BgldVergRSG`, Befunde und Modultabelle) und `veroeffentlichung_zwei_lesarten` (`VbgVergNG`, Befunde und Modultabelle) gibt es nicht; unter der zweiten Stelle steht nur ein `example`.
8. **Klasse 2, `VbgVergNG.persoenlichEnde` und Kopf von `LandesVergabe`.** Der Kopf sagt, die Lesart „Beginntag zählt mit“ sei beim Wortlaut „an dem Tag, an dem die Mitteilung übermittelt … wird“ möglich, deshalb stehe dort eine Spanne. Dieser Wortlaut ist lit a; `persoenlichEnde` ist fest auf eine Lesart gelegt, die Spanne gibt es nur für lit b. Für die elektronische Mitteilung gibt es keine Endfunktion.
9. **Klasse 2, `VbgVergNG` Modultabelle „§ 7 Abs 1 lit a bis c“.** Lit c (ohne Bekanntmachung: bis Zuschlagserteilung bzw. zehn Tage nach Veröffentlichung) ist zitiert, aber nicht modelliert und fehlt unter „Nicht modelliert“.
10. **Klasse 2, Geltungsbeginn/Übergang.** `VbgVergNG`: „Die Übergangsbestimmung von 2002 (§ 25 Abs 3) betrifft nur das Vergabegesetz 1998“ verschweigt § 25 Abs 7 und Abs 11 (vor LGBl 41/2018 eingeleitete Vergabeverfahren: alte Rechtslage). `BgldVergRSG` und Kopf von `LandesVergabe` nennen nur § 25 Abs 1 (VNPG), nicht Abs 3 und 4 (Novellen 2010 und 2018: alte Rechtslage). Der Parameter `inkraft` ist nirgends als Inkrafttreten dieser Novelle erklärt; `antragsfristFuer` ist mit dem Inkrafttreten des Stammgesetzes falsch bedienbar.
11. **Klasse 2, falsche Fundstellen unter „Nicht modelliert“.** `SbgVergKG`: „§ 13 Abs 2 (Ausscheiden und Zuschlag zusammen)“ ist § 12 Abs 2. `KtnVergRSG`: die Zehntagesfrist der einstweiligen Verfügung steht in § 24 Abs 2, nicht § 22. `BgldVergRSG`: die 30 Tage stehen nicht in § 13 (dort nur sechs Monate).
12. **Klasse 3, `StmkVergRSG` § 6 Abs 1 Z 4.** Der Kenntnisbeginn steht im Kopf als Lesart, hat aber keine Definition (anders als `kenntnisFristende` im Burgenland). Dort wählt zudem der Aufrufer 10 oder 15 über einen Zustellweg, den es in diesem Fall nicht gibt; offen wäre richtiger.
13. **Klasse 3, `VbgVergNG.ausschreibungLesartB`.** Als Untergrenze gilt immer zehn Tage, auch wo lit a 15 Tage gibt (persönliche Mitteilung).

## Schritt 1 gegen Schritt 2

| Frage | Eigene Antwort | Modell |
|---|---|---|
| K, S, Bgld, Stmk: elektronisch / Post | 10 / 15 Tage | gleich |
| Vbg: elektronisch, Fax / persönlich / Veröffentlichung | 10 / 15 / 10 | Zahlen gleich (Befund 5) |
| Ausschreibung K, S, Bgld, Stmk | 7 Tage vor Ablauf, wenn > 17 (> 22); Ausnahme Direktvergabe-Bekanntmachung | Schwellen gleich, Ausnahme fehlt (3) |
| Ausschreibung Vbg | 7. Tag vor Ablauf, keine Schwelle | zwei Lesarten |
| Entscheidung K / S / Vbg / Bgld / Stmk | 2 Mon. / 6 Wo. / 2 bzw. 1 Mon. / 6 Wo. / 2 Mon., dringlich mit eV 6 Wo. | gleich, ohne § 33 AVG (2) |
| Hemmung | nur K; Einlangenstag zählt nicht | Deckel 14 (1) |
| 2. 3. + 10 / 15 / 14 | 12. 3. / 17. 3. / 16. 3. | 12. 3. / 17. 3.; 14 Tage nur als Deckel |
| 5. 3. + 10 | 16. 3. | 16. 3. |
| 6 Wochen ab 2. 3. / 2 Monate ab 31. 1. | 13. 4. / 31. 3. | gleich |
| Angebotsfrist endet So 22. 3. | rechnerisch 15. 3. (So); Vorverlegung offen | offen 13. bis 15. 3. |
| Stmk vor 10. 7. 2018 / Vbg vor 1. 1. 2003 | altes Recht (§ 36 / § 25 Abs 3) | `none`; Vbg-Datum ist Eingabe (10) |

## Nicht geprüft

Kein Build, keine Gate-Skripte, keine Beweise nachgerechnet. Die VwGH- und LVwG-Angaben (Rechtssätze, Trefferzahlen, Zitate in »…«) nicht gegen das RIS geprüft. LGBl-Nummern, frühere Fassungen und Feststellungs- sowie Verfügungsverfahren nur soweit oben genannt. Die „…“-Zitate der Modulköpfe wurden maschinell gegen die Volltexte verglichen: Normzitate stimmen (nur in Vbg eine Großschreibung/ein Punkt abweichend); RIS-Normnamen der Suche stehen ebenfalls in „…“, obwohl der Hausstil das Wortlautzitaten vorbehält.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 Hemmung, Einlangenstag | Behoben: `gehemmteTageMax` = 15 (Einlangenstag plus 14 Tage), Beispiel mit 14 und 15, `hemmung_gedeckelt` angepasst (KtnVergRSG). |
| 2 Entscheidungsfristen ohne § 33 AVG | Behoben: `innerhalbMonate` und `innerhalbTage` vergleichen mit `fristendeAvg33` (Verweis über die Verfahrensvorschriften). Beispiele Stmk (2. 5. → 4. 5.) und ABGLEICH/PRUEFBLATT angepasst; Vbg-Beispiel (3. 4., Karfreitag) bleibt außerhalb der Frist, weil das Ende am 2. 4. liegt. |
| 3 Ausnahme Direktvergabe-Bekanntmachung | Teilweise: `ausschreibungsFristFuer` mit Tatsache `direktMitBek`. Offen: `ausschreibungsEnde` (Datum, rückwärts) kennt die Ausnahme nicht; dort steht es im Kopf. |
| 4 direktvergabeFristTage-Docstring | Behoben: nur K § 15 Abs 2 und S § 13 Abs 2; Stmk Z 4 entfernt. |
| 5 Telefax als „anderer Weg“ | Teilweise: Docstring von `antragsfristTage`-Vbg-Zuordnung (Telefax = elektronisch, persönlich = Post). Die Funktion `antragsfristFuer` nimmt den Zustellweg weiter als Eingabe. |
| 6 Kopf: „sagt nicht“ zum Fristende | Behoben: Kopf nennt den Verweis aller fünf Gesetze auf das AVG und § 33 Abs 2 AVG als Regel; Art 5 als Gegenregel. |
| 7 nicht vorhandene Satznamen | Behoben: Bgld-Befund und Modultabelle nennen `kenntnisFristende`; Vbg-Beispiel ist jetzt `veroeffentlichung_zwei_lesarten`. |
| 8 Vbg `persoenlichEnde` / Gegenlesart | Teilweise: Docstring sagt, die Gegenlesart für lit a ist nicht gerechnet. Offen. |
| 9 Vbg lit c nicht genannt | Behoben: unter „Nicht modelliert“. |
| 10 Übergangsbestimmungen | Vbg: § 25 Abs 7 (vor LGBl. 17/2010) und Abs 9 (bis 31. 3. 2014) im Kopf, nach dem Text geprüft. Bgld: Abs 2 bis 5 der Übergangsnorm und die Novellen nicht gelesen; offen. `inkraft` als Eingabe der Novelle erklärt. |
| 11 falsche Fundstellen | Behoben: Sbg § 12 Abs 2; K „§§ 22 bis 24“; Bgld ohne „30 Tage“. |
| 12 Stmk Z 4 ohne Definition | Behoben: `kenntnisEnden` als Spanne (10 und 15 Tage). |
| 13 Vbg Lesart B Untergrenze zehn Tage | Nicht geändert: Der Docstring nennt die zehn Tage; die Frage, ob die Untergrenze lit a (15 Tage) sein müsste, bleibt offen (PR). |

Die Befunde 3, 5, 8 und 10 (Bgld) sind nur teilweise behoben und stehen im PR unter den offenen Punkten.
