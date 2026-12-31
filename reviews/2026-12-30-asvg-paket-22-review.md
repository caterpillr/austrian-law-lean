# Review ASVG Paket 22 (§§ 594 bis 653), Commits 26b3a2c23 und 9c9ac890d

Inoffiziell, keine Rechtsauskunft. **K1: 2, K2: 2, K3: 2, K4: 3.** Die Jahrgangstabelle des § 617 Abs 13 stimmt Zeile für Zeile.

## K1 (falsches Rechtsergebnis)

**1. Auslandsausschluss: Pension von einer internationalen Organisation** (`ASVG/Fortwirkend617.lean`, `auslandsausschluss645`)
§ 645 Abs 4: „Der Ausschluss nach § 123 Abs. 10 aufgrund eines Pensionsbezuges gilt nicht für Personen, die am 31. Juli 2009 als Angehörige anspruchsberechtigt sind, solange sich der maßgebliche Sachverhalt nicht ändert.“
§ 123 Abs 10 umfasst auch „den Bezug einer Pension auf Grund dieser Beschäftigung“ bei einer internationalen Organisation. Das Modell streicht nur `pensionAusland`; die Eingabe `organisation` deckt Beschäftigung und Pension zugleich. Daher `auslandsausschluss645 true true nein nein ja = ja`, auch wenn nur eine Pension bezogen wird (ein Satz hält das fest).
Vorschlag: `organisation` in Beschäftigung und Pensionsbezug teilen; bei Bestandsschutz nur die Beschäftigung weitergeben. Satz und Beispiel anpassen.

**2. Frage 1 nennt den falschen Monat** (`Fragen/Langzeitpension.lean`, `frage_mann_62`)
„im März 1965 geboren … Ja, ab März 2027“ gilt nur für den am 1. März Geborenen. Wer am 2. bis 31. März geboren ist, vollendet 62 erst im März 2027; Stichtag ist der folgende Monatserste, also 1. April 2027. Die Annahme steht nur im Modulkopf, nicht in Frage oder Antwort. Die Altersgrenzen-Zeile sagt richtig „Monatserster danach“.
Vorschlag: „in der Regel ab April 2027 (wenn Sie am 1. März geboren sind: ab März)“.

## K2 (unehrlicher Typ, Widerspruch)

**3. Schwerarbeit schließt § 617 Abs 13 aus** (`ASVG/Langzeitversicherte617.lean`, `voraussetzungen`, `beitragsmonate`, `anspruch`)
§ 617 Abs 13 gilt für alle Männer nach 1953 und Frauen nach 1958, auch für Schwerarbeiter. Das Modell prüft bei Abs 14 nur dessen Weg und zählt nach Abs 12 (ohne Teilversicherungszeiten). Mit 500 Monaten Erwerb, 40 Monaten `dienstTeil` oder `kinderTeil` und Alter über 62 kommt `nein`, obwohl Abs 13 die 540 Monate erreicht. Der Satz `schwerarbeit14_nie_strenger` vergleicht nur Alter und Schwelle, nicht die Zählung. Praktisch heute ohne Fall.
Vorschlag: beide Wege mit „oder“ verbinden, oder die Grenze im Kopf nennen.

**4. `neuberechnung632` kennt die Pensionsart nicht** (`ASVG/Verlustdeckel607.lean`)
§ 632 Abs 5: „auch auf Alterspensionen (Knappschaftsalterspensionen) mit Stichtag nach dem 31. Dezember 2003 und vor dem 1. Juli 2007“. Die Funktion nimmt keine Art an und antwortet auch für eine vorzeitige Alterspension oder Invaliditätspension mit `ja`.
Vorschlag: Eingabe `alterspension : Bool`, sonst `none`. Außerdem im Docstring sagen, dass `erfuelltBis2003` den Fall des Abs 7 Satz 2 einschließt.

## K3 (fehlende Prüfung)

**5. Abschlag und Wegfall fehlen in allen Laientexten** (Frage 1 und 3, `site/beitraege/altersgrenzen/ASVG-22.md`, `befunde/ASVG-22.md`)
Ab 1955 Geborene haben nach § 1 APG das APG-Ausmaß; § 16 Abs 3 APG holt das ASVG nur für die Voraussetzungen. § 5 Abs 2 APG: vor dem Regelpensionsalter „im Fall der Korridorpension (§ 4 Abs. 2) um 0,425 %, sonst um 0,35% für jeden Monat“. Bei einem Mann mit 62 sind das 36 Monate, also 12,6 % weniger. „Über die Höhe sagt das nichts“ genügt nicht; der Befund „ein Jahr vor der Korridorpension“ wirkt sonst wie ein reiner Vorteil. Der Modulkopf nennt nur den Verweis auf § 15 Abs 4 Z 1 APG („nicht gelesen“) und nicht § 5 Abs 2.
Ebenso fehlt: Die Pension fällt weg, solange Sie vor dem Regelpensionsalter eine Arbeit über der Geringfügigkeit ausüben (§ 253b Abs 2, Fassung 2003; im Kopf unter „nicht modelliert“).
Vorschlag: in Antwort 1 und der Zeile „mit Abschlag, bei 62 statt 65 rund 12,6 %; nicht über der Geringfügigkeit dazuverdienen; vorher Versicherungszeiten im Pensionskonto prüfen“. Zur Anwendung von § 5 Abs 2 APG eine Bestätigung am Text bzw. bei der PVA einplanen; `APG.Pensionskonto` kann sie vermutlich rechnen.

**6. stand/: falsches Außerkrafttreten von § 253b** (`stand/ASVG-10008147.json`, `NOR40024481`)
`ausser_kraft: 2003-12-31`, das RIS-Dokument nennt Geltung 01.01.2002 bis 30.06.2004, aufgehoben durch BGBl. I Nr. 71/2003 (auch § 607 Abs 2 Z 2: „mit Ablauf des 30. Juni 2004“). Der 31. Dezember 2003 ist nur der in § 607 Abs 12 genannte Stichtag der Fassung. Der Eintrag hat außerdem keinen Hash.
Vorschlag: `2004-06-30`, Notiz belassen, Hash wie bei den übrigen Einträgen (mit dem Werkzeug prüfen).
§ 15 APG (`NOR40151004`): Nummer und Format unauffällig, Hash nicht nachgerechnet.

## K4 (Text)

**7. Altersgrenzen-Zeile missverständlich.** „höchstens 60 aus Kindererziehung, Wochengeld, Präsenz- und Zivildienst“ liest sich als gemeinsamer Deckel von 60; gedeckelt ist nur die Kindererziehung. „540 Beitragsmonate aus Arbeit, höchstens …“ sagt nicht, dass die anderen Zeiten dazuzählen. „für früher geborene Frauen früher“ nützt nach dem eigenen Kopf nichts (gleich dem Regelpensionsalter). „Keine Erwerbstätigkeit über der Geringfügigkeit“ fehlt.
Vorschlag: „540 Beitragsmonate; mitgezählt werden Arbeit, Wochengeld, Präsenz-/Zivildienst und höchstens 60 Monate Kindererziehung“.

**8. Modulkopf falsch eingegrenzt** (`Langzeitversicherte617.lean`): „wirkt 2026 und 2027 noch für Männer ab Jahrgang 1964“. Auch die Jahrgänge 1962 und 1963 (und 2026: 1961) sind noch unter 65 und können die Pension ab 62 nehmen. Richtig: ab Jahrgang 1961/1962.

**9. Fragen 2 und 3.** Frage 3 nennt weder den Versicherungsmonat vor 2005 noch „keine Arbeit über der Geringfügigkeit“, und kein Datum, obwohl „Ab wann“ gefragt ist (Geburt 1. März 1966: März 2028). Frage 2 sollte den nächsten Schritt nennen (Korridorpension prüfen, dort zählen andere Versicherungsmonate; Versicherungsdatenauszug). Der Satz zu Frage 2 beweist nur die Zählung 535, nicht das „Nein“ (`anspruch … = nein` wäre der passende Satz).

## Zu den Schwerpunkten ohne Fund
- Alter und Monate Frauen (57/58/59/60/60,5/61/61,5/62; 504/516/528/540) und Männer (62, 540): stimmen.
- Zählung Abs 13: Erwerb, Wochengeld, Präsenz-/Zivildienst, Kindererziehung zusammen höchstens 60; Kranken-, Arbeitslosengeld, freiwillige und nachgekaufte Zeiten nicht: stimmt.
- Korridor (`APG.Pension`): Alter und „ein Jahr vor der Korridorpension ab April 1965“ stimmen mit § 38 Abs 2 APG.
- § 607 Abs 14 und § 4 Abs 3 APG nicht verwechselt; „für neue Anträge praktisch ausgelaufen“ ist wahr (alle Jahrgänge über dem damaligen Regelpensionsalter).
- § 607 Abs 23: Sätze 5 % bis 10 %, Wahrung; Abs 15a/17a; § 625 Abs 5; § 617 Abs 6, 10, 11; § 628 Abs 2, 3a, 3b: Bedingungen stimmen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| altjahrgang, schwerarbeit14 | § 607 Abs 12, 14 | stimmt |
| alter13, monate13 | § 617 Abs 13 Z 1 bis 3 | stimmt |
| beitragsmonate12, 13 | Abs 12, Abs 13 Z 4 und Schlussteil | stimmt (Teilversicherung in Abs 12: offen gelegte Lesart) |
| anspruch | § 253b Abs 1 Z 4, Abs 5; § 16 Abs 3 APG | Fund 3 |
| altesRecht7 | § 607 Abs 7 | stimmt (reicht die Eingabe durch) |
| neuberechnung632 | § 632 Abs 5 | Fund 4 |
| hoechstverlust, verlustGewahrt, gebuehrend | § 607 Abs 23 | stimmt |
| punkte15a, punkte17a | § 607 Abs 15a, 17a | stimmt |
| bleibtKrankenversichert | § 600 Abs 5 | stimmt |
| nachkaufErstattung | § 625 Abs 5 Satz 2 | stimmt |
| alteFassung70, wartezeitMonate, anfallsalterFrau | § 617 Abs 6, 10, 11 | stimmt |
| berufskrankheitBeginn, bleibtAngehoerig | § 628 Abs 2, 3a, 3b | stimmt |
| auslandsausschluss645 | § 645 Abs 4 | Fund 1 |
| vertragErlischt | § 652 Abs 6 Z 3 | stimmt |

## Nicht modelliert (Stichprobe 22 Stellen)
§ 597 Abs 3, 4; § 600 Abs 8, 9; § 607 Abs 8a, 9a, 10a, 14a, 15b, 18, 20, 22; § 617 Abs 3, 8; § 628 Abs 3; § 634 Abs 8a; § 644 Abs 4; § 652 Abs 3, 5; § 653 Abs 3, 4. Überwiegend tragfähig. Ungenau: § 617 Abs 3 und 8, § 653 Abs 3 betreffen vor 1955 Geborene, die auch heute noch erstmals eine Pension beantragen können; „über dem Regelpensionsalter“ allein trägt nicht. § 628 Abs 3 wirkt für fortgeführte alte Firmen noch („Fassung nicht gelesen“ ist ehrlich, aber offen).

## Werkzeuge
stellen: 0 Fehler; stellen --streng (drei Module): 269/269 Absätze, 603/603 Sätze, 0 Warnungen; hinweise: 0; zitate offline: OK (3 Dokumente ohne Text nicht geprüft); kernlogik: 0 harte Verstöße; vorpruefung: 1 Hinweis (`gebuehrend` ohne Übersichtsseite, Begründung tragfähig).

## Nicht geprüft
Wortlaut der zitierten Rechtssätze und Entscheidungen (nur Bestand und Normkette von RS0130111 über die Suche); VwGH, VfGH; Hashes in stand/; künftige Fassungen ab 2027 nicht eigens abgerufen; § 607 Abs 4, 6, 15, 17 (nur `@key`) nur stichweise; Bau, Mutation, Gate.
