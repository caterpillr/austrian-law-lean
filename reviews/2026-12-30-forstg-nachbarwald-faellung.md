# Review: ForstG §§ 14, 15, 15a, 17a, 80, 81, 85, 86, 91, 92 (Nachbarwald, Teilung, kleine Rodung, Fällung)

Stand: 30. Dezember 2026. Geprüft: `ForstG/{Deckungsschutz,Faellung,Rodungsanmeldung,Teilung}.lean`, `Fragen/Forstnachbarn.lean`
gegen den Gesetzestext (auch §§ 25, 95 bis 97, 179, 184) und stichprobenweise gegen die gespeicherten Rechtssätze. Nicht gebaut,
keine Lean-Läufe; alle Funde stammen aus dem Lesen des Codes.

Klassen: 1 falsches Ergebnis, 2 fehlende Voraussetzung oder irreführend, 3 kleiner, 4 Prosa.

## Klasse 1

1. **`Faellung.ausnahme81`, lit c mit Förderprojekt (§ 81 Abs 7).** Der Zweig `.missverhaeltnis v` gibt bei `foerderprojekt = true`
   immer `.nichtErforderlich`, auch bei `v = .nein` oder `.offen`. Abs 7 befreit nur „für Fälle gemäß Abs. 1 lit. c“, also wenn das
   Missverhältnis besteht. Gegenbeispiel: `ausnahme81 ⟨2026,12,30⟩ false true (.missverhaeltnis .nein)`. Richtig: erst `v` prüfen
   (`.nein` → `.nicht`, `.offen` → `.offen`, `.ja` → `.nichtErforderlich`).
   Dazu: `verbotenNach80` kennt Abs 7 nicht. Im befreiten Fall liefert es „verboten“, wenn der Aufrufer nicht fälschlich
   `ausnahmeBewilligt := true` setzt.
2. **`Fragen.Forstnachbarn.frage_anmeldung_ein_jahr`.** Gefragt ist „ich komme erst nächstes Jahr dazu“, die Antwort lautet „Nein“.
   Bei Einlangen am 2. März 2026 ist eine Rodung im Jänner 2027 „nächstes Jahr“ und noch gedeckt (§ 17a Abs 3: ein Jahr ab
   Einlangen). Der Satz prüft nur den 3. März 2027. Frage umstellen („erst in mehr als einem Jahr“) oder mit „Offen“/„Kommt darauf
   an“ beantworten.
3. **`Faellung.bewilligungspflichtig`, Sonderregeln fehlen.** Für Fällungen ohne Freigrund unter den Schwellen und für Freigründe
   kommt sicher `some false`. Eine Bewilligung kann aber nötig sein durch: Schutzwald-Verordnung (§ 22 Abs 4 lit a: „freie
   Fällungen einer Bewilligung bedürfen“), Bescheid in der Kampfzone (§ 25 Abs 1), Bannlegungsbescheid (§ 28 Abs 3 lit a),
   Landesrecht in Tirol und Vorarlberg (§ 96 Abs 1 lit a und b) und Salzburg (§ 97 lit a und b). § 86 Abs 4 lässt die Beschränkungen
   ausdrücklich unberührt. Es gibt dafür weder Eingabe noch Vorbehalt in „Nicht modelliert“. `halbes_hektar` und
   `frei_ohne_bewilligung` („brauchen nie eine Bewilligung“) sind entsprechend zu weit.
4. **`Faellung.bewilligungGilt`, § 95 Abs 1 lit c fehlt.** Die Landesgesetzgebung darf die Geltungsdauer „bis auf ein Jahr“
   herabsetzen. Das Modell sagt für jedes Land sicher `some true` bis zum fünften Jahrestag; „Nicht modelliert“ nennt nur § 95
   Abs 1 lit a. Eingabe `landesdauer` ergänzen (oder Ergebnis nach einem Jahr offen) und die Antwort zu
   `frage_forstnachbarn_verkauf` („solange die fünf Jahre noch laufen“) anpassen.
5. **`Deckungsschutz.faellungUnterlassen`, ausgedehnte Zone (§ 14 Abs 4).** Die Ausdehnung wirkt nur auf den Abstand des Fällorts;
   für die Entfernung des Nachbarwaldes bleibt `d < 40` fest. Gegenbeispiel: Bescheid `.ausgedehnt 80` zugunsten eines Waldes, der
   50 m hinter der Grenze beginnt, Fällung 10 m von der Grenze, Windgefahr `.ja`: Ergebnis `some .nein`. Abs 4 dehnt „den
   Deckungsschutz über eine Entfernung von mehr als 40 Metern … aus“; dass ein solcher Wald dennoch nie geschützt ist, sagt der
   Text nicht. Mindestens `.offen` für `40 ≤ d < m`.

## Klasse 2

6. **`Faellung.fiktionNach91`, verspätete Entscheidung.** Bei `entschieden = some e` nach Fristablauf kommt für jeden Tag `ja`,
   auch nach `e`. Beispiel: Antrag 2. März 2026, Abweisung am 20. April, Tag 1. Juni: `ja`. § 91 sagt nur, dass ohne Entscheidung in
   der Frist gefällt werden darf, nicht was eine spätere Abweisung oder Auflage bewirkt. Für `tag ≥ e` wäre `.offen` richtig
   (als Lesart ausweisen). Derzeit steht dazu keine Lesart.
7. **`Faellung.bewilligungspflichtig`, § 85 Abs 1 lit c gegen Freigründe.** Lit c erfasst „Fällungen in Wäldern“ unter besonderer
   Überwachung, ohne Größe und Art. Das Modell sagt für Räumung, höhere Gewalt und Bringungsrecht auch bei `ueberwacht = true`
   sicher `false`. Lesart 1 nennt nur den Fall „ab einem halben Hektar“, nicht die Überwachung. Ergebnis offen lassen oder die
   Lesart ausdrücklich nennen und mit einem Beispiel zeigen.
8. **`fiktionNach91` und `Rodungsanmeldung.anmeldung`, `verlaengertBis`.** Ein Datum vor dem Ablauf der sechs Wochen verkürzt die
   Frist (`getD`). Beispiel: `verlaengertBis := some ⟨2026,3,9⟩` erlaubt Fällung bzw. Rodung ab 10. März. § 91 Abs 2 erlaubt nur
   eine Verlängerung. Solche Eingaben abfangen (späteres der beiden Enden oder `none`/offen).
9. **`Fragen.frage_deckungsschutz`.** „etwa eine behördlich angeordnete Fällung“ ist zu weit: Abs 5 lit b gilt nur für Anordnungen
   im Zusammenhang mit Maßnahmen nach § 44 Abs 2 (Forstschädlinge).
10. **`Rodungsanmeldung`, Kampfzone (§ 25 Abs 2).** Eine dauernde Verringerung des Bewuchses in der Kampfzone braucht eine eigene
    Bewilligung (Verfahren nach §§ 18 bis 20). `.ohneBewilligung` und die Antwort zu `frage_kleine_rodung` nennen das nicht, auch
    „Nicht modelliert“ nicht.

## Klasse 3

11. **Altbescheide Windmantel (§ 184 Z 2).** Bescheide nach § 5 Forstgesetz 1852 wurden nur auf Antrag überprüft. Fortgeltende
    Vorschreibungen kann `faellungUnterlassen` nicht abbilden; das steht nicht unter „Nicht modelliert“.
12. **`Deckungsschutz.ausnahmeLitA` / `Faellvorhaben.angezeigt`.** „nachweislich“ und „dem Eigentümer des nachbarlichen Waldes“ sind
    keine Eingaben, obwohl der Docstring „nachweislich“ nennt. Ein bloßes Datum hebt den Deckungsschutz auf.
13. **`Faellung.ueberPfleglich` mit Landesgrenze.** § 80 Abs 2 lit a verweist auf die Hälfte des „in den Abs. 3 und 4 angegebenen
    Alters“. Das Modell nimmt still die Landesgrenze nach § 95 (bei 80: Hälfte 40 statt 30). Als Lesart nennen oder offen lassen.
14. **`Teilung.antragRechtzeitig`, 2020.** Jedes `nein` mit Fristende im Frühjahr 2020 wird `offen`, auch ein Antrag Jahre später
    (im Satz `antrag_drei_jahre`: 1. Juni 2020; ebenso etwa 2025). Die Offenheit auf einen Zeitraum nach dem Ende begrenzen.
15. **`antragRechtzeitig`, `bescheidAusserKraft`.** Ein Antrag vor der Eintragung bzw. vor der Rechtskraft gilt als rechtzeitig (`ja`).
16. **`Fragen.frage_teilung`.** Die Antwort setzt stillschweigend voraus, dass Waldflächen von der Teilung betroffen sind und der
    kleine Teil Wald hat (bei 0 m² sagt das Modell selbst „offen“).
17. **`fiktionNach91` ohne Ende.** Nach Schweigen kommt auch Jahre später `ja`. Ob § 92 (Dauer, Eigentümerwechsel) sinngemäß gilt,
    sagt der Text nicht; als Grenze nennen.

## Klasse 4

18. `Teilung`, Kopf „Geltungsbeginn“: „Die Funktionen nehmen einen `stichtag` …“ stimmt für `grundbuchHindertNicht` nicht.
19. `Faellung`, Kopf „Geltungsbeginn“: „Die Funktionen geben … vor dem 1. Juni 2002 `none`“ gilt nicht für `uebertretungBeachtlich`
    (§ 85 Abs 3), `meldepflichtig`, `meldungRechtzeitig`, `fiktionNach91`.
20. `frage_fichte`: Gefragt ist „hiebsunreif?“, bewiesen ist „nicht nach § 80 verboten“; besser `hiebsunreif` mit
    `altersgrenzeJahre`. „sofern das Landesrecht keine andere festlegt“ verschweigt, dass das Modell bei Fichte mit Landesgrenze
    nichts sagt.
21. `frage_ueberhang`: Entschädigt werden nur „vermögensrechtliche Nachteile“.

Ohne Befund: Die Gesetzeszitate in den vier Modulköpfen stehen wörtlich im Text (maschinell verglichen). Alle Fragen beginnen mit
Ja oder Nein.

## Blindrechnung

Einschränkung: Der Diff wurde zusammen mit dem Gesetzestext geladen, bevor die eigenen Antworten niedergeschrieben waren. Die
Rechnung ist deshalb **nicht wirklich blind** und zählt nur als eigene Nachrechnung.

| Frist / Schwelle | letzter Tag bzw. Wert drinnen / erster draußen | Modell |
|---|---|---|
| § 91, sechs Wochen ab 2. 3. 2026 | Entscheidung bis 13. 4. (Mo) / Fällen ab 14. 4. | gleich |
| § 92, fünf Jahre ab 2. 3. 2026 | 2. 3. 2031 (So, keine Verschiebung) / 3. 3. | gleich; Landesrecht fehlt (Fund 4) |
| § 17a, ein Jahr | 2. 3. 2027 / 3. 3. | gleich |
| § 17a, sechs Wochen | Mitteilung bis 13. 4. / Rodung ab 14. 4. | gleich |
| § 17a, zehn Jahre | Rodung vom 2. 3. 2016 zählt / 1. 3. 2016 nicht | gleich |
| § 17a, Fläche | 1 000 m² / 1 001 m² | gleich |
| § 86 Abs 2, Beginn 15. 3. 2026 | 6. 3. sicher, 7. und 8. 3. offen / 9. 3. | gleich |
| § 14 Abs 5 lit a, Fällung 4. 1. 2027 | 3. 7. 2026 sicher, 4. 7. (Sa) offen / 5. 7. | gleich |
| § 14 Abstände | 39 m / 40 m | gleich (ausgedehnte Zone: Fund 5) |
| § 15a, drei Jahre ab 2. 3. 2026 | 2. 3. 2029 (Fr) / 3. 3. | gleich |
| § 85, Fläche | 5 000 m² / 4 999 m² | gleich (Sonderregeln: Fund 3) |

Fragen: Abweichung bei der Frage „nächstes Jahr“ (Fund 2); die übrigen Ja/Nein decken sich mit den oben genannten Vorbehalten.

## Erledigung (30. Dezember 2026)

1. Behoben: Abs 7 befreit nur, wenn das Missverhältnis feststeht (`ausnahme81`); `verbotenNach80` nennt die Befreiung beim
   Parameter der Ausnahme.
2. Behoben: Frage lautet jetzt „erst mehr als ein Jahr nach ihrem Einlangen“.
3. Behoben: neue Eingabe `sonderregel` in `bewilligungspflichtig` (§§ 22, 25, 28, 96, 97), Ergebnis dreiwertig.
4. Behoben: `bewilligungGilt` nimmt die Dauer im Land (1 bis 5 Jahre, § 95 Abs 1 lit c) als Eingabe; Frage angepasst.
5. Behoben: `nachbarGeschuetzt`: in der ausgedehnten Zone ist ein weiter entfernter Wald bis zum ausgedehnten Abstand offen
   (Lesart 1).
6. Behoben: ab einer verspäteten Entscheidung offen (Lesart 2).
7. Behoben: freie Fällung in einem überwachten Wald ist offen.
8. Behoben: ein früherer Tag in `verlaengertBis` verkürzt die sechs Wochen nicht (§ 91 und § 17a).
9. Behoben: Antworttext nennt die Forstschädlinge.
10. Behoben: § 25 Abs 2 bei `Status.ohneBewilligung`, unter „Nicht modelliert“ und als Bedingung in der Frage.
11. Ergänzt unter „Nicht modelliert“ (§ 184 Z 2).
12. Annahme beim Feld `angezeigt` ausgeschrieben.
13. Als Lesart 5 mit Gegenlesart ausgewiesen.
14. Behoben: offen nur für Anträge bis 2. Mai 2023.
15. Behoben: Antrag vor Eintragung bzw. Rechtskraft ist offen.
16. Behoben: Frage nennt das Waldstück.
17. Als Grenze unter „Nicht modelliert“ genannt.
18., 19. Kopftexte „Geltungsbeginn“ berichtigt.
20. Frage beweist jetzt `altersgrenzeJahre` und `hiebsunreif`.
21. Behoben: „vermögensrechtliche Nachteile“.

Die Korrekturen hat kein zweiter Durchgang geprüft.
